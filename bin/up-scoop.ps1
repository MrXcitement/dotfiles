# upgrade-scoop.ps1 --- Upgrade scoop installed software
# Mike Barker <mike@thebarkers.com>
# January 3rd, 2023

echo "Upgrading scoop apps..."
echo "-----------------------"
scoop update -a
echo "Last exit code: $LASTEXITCODE"
