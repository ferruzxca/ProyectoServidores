# FRR 8.4.4 (RIP v2 / EIGRP / redistribución) + pruebas

## 1) Verificar servicio y archivos
```bash
sudo systemctl status frr
ls -lah /etc/frr/
sudo cat /etc/frr/daemons
```

## 2) Guardado correcto
Dentro de `vtysh`:
```text
write memory
```
Eso escribe a `/etc/frr/frr.conf`.

Luego:
```bash
sudo cat /etc/frr/frr.conf | head
sudo systemctl restart frr
vtysh -c "show running-config" | head
```

## 3) Plantillas rápidas (ejemplos del camino R7/R8)

- R7: `configs/frr/R7.vtysh`
- R8: `configs/frr/R8.vtysh`
- R9: `configs/frr/R9.vtysh`
- R10: `configs/frr/R10.vtysh`

Pegar:
```bash
vtysh
```
y luego pega el contenido del archivo, termina con:
```text
write memory
exit
```

## 4) Pruebas mínimas
Desde cada router:
```bash
vtysh -c "show ip route"
ping -c2 4.0.0.10
ping -c2 10.0.0.10
traceroute 4.0.0.10
traceroute 10.0.0.10
```

Si `traceroute` se corta siempre en el mismo salto (por ejemplo `192.168.0.22`):
- revisa que exista ruta de regreso (return path)
- revisa redistribución entre dominios RIP/EIGRP
- revisa máscaras /30 y el `network` correcto en cada protocolo
