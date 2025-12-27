# Android: conexión al lab y validación

## 1) Conectividad
- Conéctate al Wi‑Fi/AP del lab (si existe).
- Verifica IP, gateway y DNS.

En Android:
- Ajustes -> Wi‑Fi -> Detalles -> IP

## 2) Validar acceso por IP a webservers
Desde el navegador:
- `http://4.0.0.10`
- `http://10.0.0.10`

Si no abre:
- prueba ping desde un PC de la misma red
- revisa rutas en FRR
- revisa firewall del servidor web

## 3) Validar rutas desde routers
Desde un router (Debian/FRR):
```bash
ping -c2 4.0.0.10
traceroute 4.0.0.10
ping -c2 10.0.0.10
traceroute 10.0.0.10
```
