# Base de datos lemp_g05

`lemp_g05.sql` contiene el volcado de phpMyAdmin del 03/12/2026. Contiene 13 bebidas, 5 categorías, dos tablas InnoDB, claves primarias, AUTO_INCREMENT y la clave foránea fk_bebida_categoria con ON UPDATE CASCADE. `schema.sql` y `datos.sql` se derivan de ese mismo volcado; los INSERT se conservan y se ordenan con categorías primero para respetar la relación.

## Restauración (solo instancia de prueba vacía y autorizada)

Elegir una sola alternativa, no ambas:

```bash
sudo mariadb < db-g05/sql/lemp_g05.sql
```

O bien:

```bash
sudo mariadb < db-g05/sql/schema.sql
sudo mariadb < db-g05/sql/datos.sql
```

No ejecutar sobre la base existente: los scripts no eliminan tablas y pueden fallar si ya existen.

`usuarios.sql` es una plantilla comentada de privilegios, no un volcado de cuentas. Sustituir contraseñas solo localmente y comprobar los permisos efectivos.
