# Evidencias del servidor db-g05

Comprobaciones realizadas el 02/12/2026:

| Evidencia | Resultado |
|---|---|
| 01-hostname-ip-zona.png | db-g05, 172.17.138.144, America/Guayaquil |
| 02-mariadb-bind-address.png | Servicio activo, MariaDB 11.8.6, escucha en 172.17.138.144:3306 |
| 03-seguridad-mariadb.png | Ejecución de endurecimiento con las cuatro opciones de limpieza y recarga aceptadas |
| 04-usuarios-admin.png | Root local, ausencia de anónimos, administrador limitado a lemp_g05 |
| 05-hostname-ssh-ufw.png | SSH root deshabilitado, UFW activo, acceso 3306 restringido al servidor web |
| 06-tablas-registros.png | Dos tablas, 13 bebidas y 5 categorías |
| 07-registros-usuarios.png | Cantidades y lista de usuarios |
| 08-privilegios.png | SELECT para app y ALL PRIVILEGES para admin sobre lemp_g05 |

