# quick_delete.ps1

param (
    [string]$folderPath
)

# Confirm deletion
$response = Read-Host "Are you sure you want to delete the folder '$folderPath'? (y/n)"
if ($response -ne 'y') {
    Write-Host "Aborted."
    Read-Host -Prompt "Press Enter to close..."
    exit
}

# Print the folder path for debugging
Write-Host "Attempting to delete folder: $folderPath"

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

# Prompt to close the window
Read-Host -Prompt "Press Enter to close..."