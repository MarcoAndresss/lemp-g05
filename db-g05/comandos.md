# Guía de instalación y verificación — db-g05

Comandos de referencia para documentar o reproducir el entorno; no ejecutar todos sobre el servidor existente.

## Instalación inicial

```bash
sudo apt update
sudo apt install mariadb-server mariadb-client ufw -y
sudo systemctl enable --now mariadb
sudo hostnamectl set-hostname db-g05
```

## Recuperación del acceso SSH

Desde Windows, comprobar `ipconfig` y `powershell -Command "Test-NetConnection 172.17.138.144 -Port 22"`. Si no hay acceso, solicitar al docente la consola de la VM. Desde la consola comprobar:

```bash
ip -br address
sudo systemctl status ssh
sudo ufw status numbered
sudo ss -tlnp | grep ':22'
```

Si el origen autorizado cambió, agregar únicamente la IP o red aprobada por el docente. Probar una segunda sesión antes de cerrar la consola. No desactivar todo UFW ni reinstalar MariaDB.

## Configuración MariaDB

Revisar /etc/mysql/mariadb.conf.d/50-server.cnf, ajustar bind-address a 172.17.138.144 si corresponde y reiniciar MariaDB solo si se modifica. Verificar:

```bash
sudo ss -tlnp | grep 3306
systemctl is-active mariadb
systemctl is-enabled mariadb
```

## Seguridad interna

Ejecutar `sudo mariadb-secure-installation` cuando se recupere el acceso. Conservar el método de autenticación local de root si ya está protegido. Eliminar usuarios anónimos, impedir root remoto, eliminar base de pruebas y recargar privilegios. No se ha comprobado la corrección de las respuestas negativas iniciales.

```bash
sudo mariadb -e "SELECT User, Host FROM mysql.user;"
sudo mariadb -e "SHOW DATABASES;"
```

## SSH y UFW

```bash
sudo sshd -T | grep permitrootlogin
sudo ufw status verbose
systemctl is-enabled ufw
```

Reglas históricas de configuración (no reaplicar sin validar la red de administración):

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow from 172.17.138.0/24 to any port 22 proto tcp
sudo ufw allow from 172.17.36.108 to any port 22 proto tcp
sudo ufw allow from 172.17.138.139 to any port 3306 proto tcp
```

## Pruebas SQL

```sql
USE lemp_g05;
SHOW TABLES;
SELECT COUNT(*) FROM bebidas;
SELECT COUNT(*) FROM categorias;
SHOW CREATE TABLE bebidas;
SHOW GRANTS FOR 'app_g05'@'172.17.138.139';
SHOW GRANTS FOR 'admin_g05'@'172.17.138.139';
```

Ejecutar en sudo mariadb. Revisar que app tenga solo SELECT y admin privilegios limitados a lemp_g05. Ocultar hashes o credenciales de las capturas. Coordinar rotación de credenciales expuestas con el responsable web.

## Pruebas finales

Desde web-g05 comprobar conexión MariaDB, aplicación y acceso de administración. Coordinar reinicio con el compañero y el docente solo tras recuperar acceso SSH. Verificar servicios, reglas y conexión después del reinicio. Consultar sql/README.md para restauración de prueba.
