# Nextcloud (Docker): volumen, permisos y test de escritura

## 1) Estructura sugerida en host
Ejemplo:
- `/mnt/disco1/nextcloud`
- `/mnt/disco1/nextcloud/db`
- `/mnt/disco1/nextcloud/app`
- `/mnt/disco1/nextcloud/data`

## 2) Compose de ejemplo
Archivo:
- `configs/docker/docker-compose.nextcloud.sample.yml`

Copia a tu ruta de trabajo y edita variables/paths.

Levantar:
```bash
docker compose -f configs/docker/docker-compose.nextcloud.sample.yml up -d
```

## 3) Test de escritura dentro del contenedor
Usa el script:
- `scripts/linux/nextcloud-write-test.sh`

## 4) Si falla por permisos
Asegura ownership en el host (ejemplo típico):
```bash
sudo chown -R 1000:1000 /mnt/disco1/nextcloud
sudo chmod -R 775 /mnt/disco1/nextcloud
```
Ajusta UID/GID si tu contenedor usa otros.
