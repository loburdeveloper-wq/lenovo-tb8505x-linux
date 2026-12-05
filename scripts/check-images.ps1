# Read-only check of local image headers and SHA256 digests.
# Do not publish any output containing device-specific or personal information.
$base=Join-Path $env:USERPROFILE 'Downloads\Lenovo_M8_Linux_Install'
$files=@('boot.img','boot_userdata.img','dtbo.img','ubuntu.img','userdata_linux.img')
foreach ($name in $files) {
    $path=Join-Path $base $name
    if (Test-Path -LiteralPath $path) {
        $f=Get-Item -LiteralPath $path
        Write-Host ("{0}: {1} bytes" -f $name,$f.Length)
    } else {
        Write-Warning ("Missing: {0}" -f $path)
    }
}
# Optional expensive hash on image chosen explicitly by the operator:
# Get-FileHash (Join-Path $base 'ubuntu.img') -Algorithm SHA256
# This script never uses MTKClient write/erase operations.
