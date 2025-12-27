# Checklist de entrega

## Windows Server Core
- [ ] VMware Tools instalado (drivers de red y mouse/tiempo ok)
- [ ] IIS levanta y sirve página por IP
- [ ] No hay error de “section locked” al aplicar cambios
- [ ] Script de mapeo de unidad (GPO) crea log y no falla

## Linux / Docker (Nextcloud)
- [ ] Contenedor up
- [ ] Volúmenes montados correctamente
- [ ] Test de escritura dentro del contenedor pasa

## FRR
- [ ] `show ip route` tiene rutas esperadas
- [ ] Pings a `4.0.0.10` y `10.0.0.10` desde routers clave
- [ ] Traceroute completo (sin cortes a mitad)

## Evidencias
- [ ] Capturas / salidas de comandos guardadas en `evidencias/`
