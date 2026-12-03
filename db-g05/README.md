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

- `sql/lemp_g05.sql`: respaldo original de phpMyAdmin proporcionado el 03/12/2026.
- `sql/schema.sql`: estructura extraída del respaldo.
- `sql/datos.sql`: registros originales, categorías antes de bebidas.
- `sql/usuarios.sql`: plantilla de usuarios y permisos, sin secretos.
- `sql/README.md`: instrucciones de restauración.
- `config/`: fragmentos de referencia y reglas UFW observadas; no son copias completas del servidor.
- `comandos.md`: instalación, seguridad, recuperación y verificación.
- `evidencias/`: transcripción de la captura real disponible y pruebas pendientes.

## Estado y seguridad

La captura del 02/12/2026 confirma hostname, bloqueo de root por SSH y UFW activo. El respaldo SQL documenta estructura y datos al momento de exportación; no demuestra por sí solo el estado actual del servicio. El acceso SSH presenta timeout y su causa no está confirmada.

Pendiente verificar bind-address, permisos efectivos, seguridad interna y pruebas tras reinicio. La restauración SQL no se ha probado en MariaDB durante la preparación de estos archivos. No se dispone de la rúbrica original para confirmar los requisitos de entrega.

Mantener el repositorio privado o revisar con el docente antes de publicar datos de infraestructura. No incluir contraseñas, tokens ni hashes.
