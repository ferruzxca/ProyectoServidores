# ProyectoServidores

Repositorio de trabajo para laboratorios de **Windows Server Core + IIS + AD DS** y servicios en Linux (Docker con **Nextcloud** y notas para **Jellyfin**) + laboratorio de enrutamiento (**FRR 8.4.4**: RIP v2 / EIGRP / redistribución).

## 1) Qué contiene este repo

- `docs/` Guías paso a paso (sin humo).
- `scripts/` Scripts listos para ejecutar (sin comentarios dentro del código).
- `configs/` Plantillas de configuración (FRR, Docker).
- `checklist/` Listas de verificación para entrega.

## 2) Requisitos

### Windows Server Core (VM)
- VMware Fusion/Workstation o VirtualBox (según tu lab).
- Acceso a PowerShell.
- (Si aplica) ISO de VMware Tools o “Install VMware Tools” desde la app.

### Linux (VM o bare metal)
- Docker + Docker Compose v2
- Acceso SSH
- Permisos para montar discos (si usas `/mnt/disco1` o similar)

### FRR (Debian 12)
- `frr` instalado y habilitado
- `vtysh` funcionando

## 3) Orden recomendado para hacer el trabajo

1. **Lee** `docs/00-indice.md`
2. Windows: `docs/05-windows-server-core.md`
3. Linux/Docker: `docs/06-nextcloud-docker.md`
4. FRR: `docs/04-red-lab-frr.md`
5. Checklist final: `checklist/entrega.md`

## 4) Cómo usar los scripts

### Windows (PowerShell)
Ejecuta desde una consola elevada:

- Instalar VMware Tools (Server Core): `scripts/windows/install-vmware-tools-core.ps1`
- Desbloquear secciones IIS: `scripts/windows/unlock-iis-sections.ps1`
- Script de mapeo de unidad + log: `scripts/windows/map-drive-logon.ps1`

### Linux (bash)
- Test de escritura Nextcloud dentro del contenedor: `scripts/linux/nextcloud-write-test.sh`
- Reinicio FRR y verificación: `scripts/linux/frr-reload.sh`

## 5) Configs incluidas

- FRR: `configs/frr/*.vtysh` (comandos listos para pegar en `vtysh`)
- Docker: `configs/docker/docker-compose.nextcloud.sample.yml` (ejemplo)
- Web demo: `configs/web/index-4.0.0.10.html`, `configs/web/index-10.0.0.10.html`

## 6) Subir a GitHub

```bash
git init
git add .
git commit -m "Initial commit: ProyectoServidores"
git branch -M main
git remote add origin <TU_REPO_GITHUB>
git push -u origin main
```

## 7) Notas rápidas

- Si te aparece error de IIS por sección bloqueada: usa `docs/05-windows-server-core.md` + script `unlock-iis-sections.ps1`.
- Si te falla el log del script de inicio (ruta inexistente): usa `map-drive-logon.ps1` (crea la carpeta y el log).
- Si FRR no carga config al reiniciar: revisa `docs/04-red-lab-frr.md` (servicio, archivos, permisos, `vtysh`).

---

Si vas a usar este repo como entrega final, edita en `docs/` lo que sea específico de tu topología (IPs exactas, nombres de interfaces y capturas).
