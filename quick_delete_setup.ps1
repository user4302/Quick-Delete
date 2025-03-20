# quick_delete_setup.ps1

# Ensure script is running as Administrator
If (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Warning "You must run this script as Administrator!"
    Read-Host -Prompt "Press Enter to exit"
    Exit
}

# Define source folder (current directory where the script is running)
$sourcePath = Split-Path -Parent $MyInvocation.MyCommand.Definition
$quickDeletePs1 = Join-Path $sourcePath "quick_delete.ps1"
$iconPath = Join-Path $sourcePath "icon.ico"  # Path to the icon file

# Check if quick_delete.ps1 exists before trying to copy
if (-Not (Test-Path $quickDeletePs1)) {
    Write-Warning "Cannot find quick_delete.ps1 in the current directory: $sourcePath"
    Read-Host -Prompt "Press Enter to exit"
    Exit
}

# (Optional) Copy quick_delete.ps1 to C:\Windows � still included here, but you can comment it out if not needed
$destinationPath = "C:\Windows\quick_delete.ps1"
Copy-Item -Path $quickDeletePs1 -Destination $destinationPath -Force

# Add the script's directory to the user's PATH environment variable
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not ($currentPath -split ";" | Where-Object { $_ -eq $sourcePath })) {
    [Environment]::SetEnvironmentVariable("Path", "$currentPath;$sourcePath", "User")
    Write-Host "Added $sourcePath to PATH."
} else {
    Write-Host "$sourcePath is already in PATH."
}

# Create registry keys for right-click context menu
$regPath = "Registry::HKEY_CLASSES_ROOT\Directory\shell\QuickDelete"
$commandPath = "$regPath\command"

# Create Quick Delete key if it doesn't exist
If (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}
Set-ItemProperty -Path $regPath -Name '(default)' -Value "Quick Delete"

# Set the icon for the context menu item
Set-ItemProperty -Path $regPath -Name 'Icon' -Value $iconPath

# Create command key and set the default value to run the PowerShell script from %PATH%
If (-not (Test-Path $commandPath)) {
    New-Item -Path $commandPath -Force | Out-Null
}
Set-ItemProperty -Path $commandPath -Name '(default)' -Value 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "D:\Projects\quick-delete\quick_delete.ps1" -folderPath "%V"'

Write-Host "Quick Delete context menu entry created successfully."
Pause