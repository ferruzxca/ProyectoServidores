# Jellyfin: TV en vivo (enfoque práctico)

Opciones comunes para “TV en vivo” sin meterse en cosas raras:

1) IPTV por lista **M3U** + guía **XMLTV**
- Agregas la fuente en Jellyfin: Live TV -> TV sources
- Necesitas URL/archivo M3U y una guía XMLTV compatible

2) xTeVe (proxy/organizador IPTV)
- xTeVe genera un M3U “limpio” + XMLTV
- Jellyfin consume eso

3) Antenas y capturadoras (HDHomeRun / similares)
- Jellyfin detecta algunos dispositivos por red

Checklist mínimo:
- Ver que Jellyfin puede resolver DNS y salir a la red
- Asegurar que el contenedor/host ve el mismo segmento de red
- Validar que el M3U es accesible desde el host/contenerdor:
```bash
curl -I "<URL_M3U>"
```
