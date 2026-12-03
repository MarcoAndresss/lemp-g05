# Guía de instalación y verificación — db-g05

Comandos de instalación y comprobación.

## Instalación inicial

```bash
sudo apt update
sudo apt install mariadb-server mariadb-client ufw -y
sudo systemctl enable --now mariadb
sudo hostnamectl set-hostname db-g05
```

## Configuración MariaDB

El 02/12/2026 se verificó MariaDB activo y escuchando en 172.17.138.144:3306. Comandos de comprobación:

```bash
sudo ss -tlnp | grep 3306
systemctl is-active mariadb
systemctl is-enabled mariadb
```

## Seguridad interna

El 02/12/2026 se ejecutó `sudo mariadb-secure-installation` y se conservaron las opciones de autenticación de root ya protegido. Se respondieron afirmativamente las opciones de eliminar usuarios anónimos, impedir root remoto, eliminar base de pruebas y recargar privilegios. Las operaciones SQL finalizaron sin errores y la recarga indicó éxito.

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

Reglas UFW:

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

Resultado: SELECT para app y ALL PRIVILEGES para admin, ambos sobre lemp_g05.* y desde 172.17.138.139.

