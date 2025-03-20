# quick_delete.ps1

param (
    [string]$folderPath
)

# Define the log file path
$logFilePath = "D:\Projects\quick-delete\quick_delete_log.txt"

# Check if the directory exists
if (-Not (Test-Path -Path (Split-Path -Path $logFilePath -Parent))) {
    Write-Host "Log directory does not exist. Please create it or specify a different path."
    exit
}

# Start logging
try {
    Start-Transcript -Path $logFilePath -Append
    Write-Host "Logging started successfully."
} catch {
    Write-Host "Failed to start logging: $_"
    exit
}

# Confirm deletion
$response = Read-Host "Are you sure you want to delete the folder '$folderPath'? (y/n)"
if ($response -ne 'y') {
    Write-Host "Aborted."
    Stop-Transcript
    Pause
    exit
}

# Print the folder path for debugging
Write-Host "Attempting to delete folder: $folderPath"

# Detect OS platform
$platform = $PSVersionTable.OS

if ($IsWindows -or $platform -like '*Windows*') {
    Write-Host "Running on Windows platform..."
} elseif ($platform -like '*Unix*' -or $platform -like '*Linux*' -or $platform -like '*Darwin*') {
    Write-Host "Running on Unix-like platform..."
} else {
    Write-Host "Unsupported platform detected. Exiting."
    Stop-Transcript
    Pause
    exit
}

# Change to root directory to avoid locking folder
Set-Location /

# Delete contents inside the folder
try {
    Write-Host "Deleting contents of the folder: $folderPath"
    Remove-Item -Path "$folderPath\*" -Force -Recurse -ErrorAction Stop
    # Delete the folder itself
    Write-Host "Deleting the folder itself: $folderPath"
    Remove-Item -Path $folderPath -Force -Recurse -ErrorAction Stop
    Write-Host "Deletion completed."
} catch {
    Write-Host "Error deleting files: $_"
}

# Stop logging
Stop-Transcript

Pause