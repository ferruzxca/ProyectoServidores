# Contexto y objetivos

Objetivo: levantar un entorno de servidores y red de laboratorio que permita:

- Servidor web accesible por IP (ejemplos: `4.0.0.10` y `10.0.0.10`)
- Servicios Docker (Nextcloud) con almacenamiento montado y permisos correctos
- Enrutamiento completo usando FRR 8.4.4 con RIP v2 y EIGRP con redistribución
- Acceso desde Android (misma subred o ruteo válido) y validación con pings/traceroute

Resultado esperado:
- Pings end-to-end correctos desde routers/PCs hacia los webservers.
- Nextcloud con volumen escribible desde el contenedor.
- IIS funcionando sin errores de “section locked”.
