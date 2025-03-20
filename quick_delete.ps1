# Safe Cross-Platform Folder Deletion Script

# Get current directory
$folder = Get-Location

# Confirm deletion
$response = Read-Host "Are you sure you want to delete the folder '$folder'? (y/n)"
if ($response -ne 'y') {
    Write-Host "Aborted."
    Pause
    exit
}

# Detect OS platform
$platform = $PSVersionTable.OS

if ($IsWindows -or $platform -like '*Windows*') {
    Write-Host "Running on Windows platform..."
} elseif ($platform -like '*Unix*' -or $platform -like '*Linux*' -or $platform -like '*Darwin*') {
    Write-Host "Running on Unix-like platform..."
} else {
    Write-Host "Unsupported platform detected. Exiting."
    Pause
    exit
}

# Change to root directory to avoid locking folder
Set-Location /

# Delete contents inside the folder
try {
    Remove-Item -Path "$folder\*" -Force -Recurse -ErrorAction SilentlyContinue
    # Delete the folder itself
    Remove-Item -Path $folder -Force -Recurse -ErrorAction SilentlyContinue
    Write-Host "Deletion completed."
} catch {
    Write-Host "Error deleting files: $_"
}

Pause
exit