# Requisitos y prechecks

## Windows Server Core
- PowerShell funcionando
- Red con IP estática o DHCP (según lab)
- Rol IIS instalado si aplica

Precheck:
```powershell
ipconfig /all
Get-ComputerInfo | Select-Object WindowsProductName,OsVersion,OsBuildNumber
```

## Linux / Docker
Precheck:
```bash
docker version
docker compose version
df -h
id
```

## FRR (Debian 12)
Precheck:
```bash
systemctl status frr
vtysh -c "show version"
vtysh -c "show ip route"
```
