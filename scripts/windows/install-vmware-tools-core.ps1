\
$drv = (Get-WmiObject Win32_CDROMDrive | Select-Object -First 1).Drive
if (-not $drv) { exit 1 }
$setup = Join-Path $drv "setup64.exe"
if (-not (Test-Path $setup)) { $setup = Join-Path $drv "setup.exe" }
if (-not (Test-Path $setup)) { exit 2 }
Start-Process -FilePath $setup -ArgumentList "/S /v /qn REBOOT=R" -Wait
