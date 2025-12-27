# Windows Server Core: VMware Tools + IIS + errores típicos

## 1) Instalar VMware Tools (Server Core)
Usa el script:
- `scripts/windows/install-vmware-tools-core.ps1`

## 2) IIS: error “section locked / overrideModeDefault=Denied”
Solución: desbloquear secciones (global) y/o en el sitio.

Script:
- `scripts/windows/unlock-iis-sections.ps1`

Verificación:
```powershell
Import-Module WebAdministration
Get-WebConfiguration -PSPath 'MACHINE/WEBROOT/APPHOST' -Filter "system.webServer/handlers"
```

## 3) Script de inicio de sesión (GPO) y log inexistente
Si te marca:
`No se encuentra la ruta de acceso 'C:\ProgramData\ACME\logon_mapproy.log'`

Usa:
- `scripts/windows/map-drive-logon.ps1`

Ese script crea:
- `C:\ProgramData\ACME\`
- `logon_mapproy.log`

y luego hace el mapeo.

## 4) Checks rápidos
```powershell
Get-Service W3SVC
iisreset /status
Get-SmbMapping
```
