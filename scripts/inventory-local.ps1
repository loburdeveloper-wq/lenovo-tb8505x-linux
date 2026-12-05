# Read-only inventory for the TB-8505X local workspace.
# Run in PowerShell on the PC that stores the project.
$base = Join-Path $env:USERPROFILE 'Downloads\Lenovo_M8_Linux_Install'
$mtk = Join-Path $env:USERPROFILE 'Downloads\MTKClient_Standalone\mtkclient-main\mtk.py'
Write-Host '=== WORKSPACE ==='
Write-Host $base
if (Test-Path -LiteralPath $base) {
    Get-ChildItem -LiteralPath $base -Recurse -File |
        Select-Object FullName,Length,LastWriteTime |
        Format-Table -AutoSize
} else { Write-Warning 'Workspace not found' }
Write-Host '=== MTKCLIENT ==='
Test-Path -LiteralPath $mtk
Write-Host '=== WSL DISTRIBUTIONS ==='
wsl --list --quiet
Write-Host '=== BUILD TREE (NAMES ONLY) ==='
$build='\\wsl$\Ubuntu\home\Windows-is-shit\m8-build'
if (Test-Path -LiteralPath $build) {
    Get-ChildItem -LiteralPath $build -Force | Select-Object Name,Mode
} else { Write-Warning 'Build tree not available at prior location' }
# Read-only: no formatting, flashing, copying of personal partitions, or uploads.
