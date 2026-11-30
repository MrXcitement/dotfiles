# 90-chezmoi-status.ps1 --- Update chezmoi and show status
# Mike Barker <mike@thebarkers.com>
# Created: March 7th, 2026
# Updated: October 6th, 2026

## Description
# Update the chezmoi source/working tree from a remote git repository.
# If the source/work tree was upddated, who a message.
# Get the current status of the home/destination vs the source/work tree.
# If there are differences, display them.
# https://www.chezmoi.io/

# If chezmoi installed, update and show any changes
if (Get-Command chezmoi -ErrorAction SilentlyContinue) {
    # Update chezmoi local repo and working copy, but don't apply
    # and display a message if updated.
    $cmUpdate = (chezmoi update -a=False)
    if (-not ($cmUpdate -like "Already*")) {
        Write-Warning "Chezmoi updated."
    }
    # Get the current status of managed files.
    # and if there any changed files, show them.
    $cmStatus = (chezmoi status)
    if ($cmStatus.Length -gt 0) {
      Write-Warning "Chezmoi status:"
      Write-Output $cmStatus
    }
}
