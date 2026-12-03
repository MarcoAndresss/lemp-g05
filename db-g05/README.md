# Servidor MariaDB — Grupo 05

Proyecto LEMP: Sabores del Ecuador.

| Parámetro | Valor |
|---|---|
| Hostname | db-g05 |
| IP DB | 172.17.138.144 |
| IP web | 172.17.138.139 |
| Puerto MariaDB | 3306 |
| Base de datos | lemp_g05 |
| Versión según respaldo | MariaDB 11.8.6 |
| Tablas | bebidas (13 registros), categorias (5 registros) |

## Modelo relacional

`categorias.id` (PK) 1 — N `bebidas.categoria_id` (FK, ON UPDATE CASCADE). Ambas tablas usan InnoDB y utf8mb4_unicode_ci. Las claves primarias son AUTO_INCREMENT.

## Archivos

- `sql/lemp_g05.sql`: respaldo de phpMyAdmin del 03/12/2026.
- `sql/schema.sql`: estructura extraída del respaldo.
- `sql/datos.sql`: registros originales, categorías antes de bebidas.
- `sql/usuarios.sql`: plantilla de usuarios y permisos, sin secretos.
- `sql/README.md`: instrucciones de restauración.
- `config/`: fragmentos de configuración y reglas UFW.
- `comandos.md`: instalación, seguridad y verificación.
- `evidencias/`: resultados de las comprobaciones del 02/12/2026.

## Comprobaciones del 02/12/2026

- SSH: `PermitRootLogin no`.
- UFW activo, habilitado al arranque y puerto 3306 restringido al servidor web.
- MariaDB activo y escuchando en 172.17.138.144:3306.
- `mariadb-secure-installation`: eliminación de usuarios anónimos y base de pruebas, bloqueo de root remoto y recarga de privilegios ejecutados sin errores. La lista de usuarios confirma root local y ausencia de usuarios anónimos.
- `app_g05`: SELECT sobre lemp_g05.*; `admin_g05`: ALL PRIVILEGES sobre lemp_g05.*. Ambos restringidos al servidor web.
- 13 bebidas y 5 categorías comprobadas mediante consultas SQL.

