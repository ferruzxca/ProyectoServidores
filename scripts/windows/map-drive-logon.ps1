\
$logDir = "C:\ProgramData\ACME"
$log = Join-Path $logDir "logon_mapproy.log"
New-Item -ItemType Directory -Path $logDir -Force | Out-Null
if (-not (Test-Path $log)) { New-Item -ItemType File -Path $log -Force | Out-Null }

$share = "\\SRV-IIS.acme.com\ProyectosGerentes"
$drive = "G:"

try { Remove-SmbMapping -LocalPath $drive -Force -ErrorAction SilentlyContinue } catch {}
try { New-SmbMapping -LocalPath $drive -RemotePath $share -Persistent $true -ErrorAction Stop | Out-Null } catch {}

"$(Get-Date -Format o) mapped $drive to $share" | Out-File -FilePath $log -Append -Encoding utf8
