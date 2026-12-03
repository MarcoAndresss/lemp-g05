
# Servidor web - Grupo 05

## Datos generales

- Hostname: web-g05
- IP: 172.17.138.139
- Sistema: Ubuntu Server 26.04.1 LTS
- PHP: 8.5.4
- Servidor web: Nginx
- Proyecto: Sabores del Ecuador

## Fase 1. Preparacion

Actualizar los repositorios:

    sudo apt update

Actualizar el sistema operativo:

    sudo apt upgrade -y

Configurar el nombre del servidor:

    sudo hostnamectl set-hostname web-g05

Configurar la zona horaria:

    sudo timedatectl set-timezone America/Guayaquil

## Fase 2. Conectividad

Comprobar la comunicacion con MariaDB:

    ping -c 4 172.17.138.144
    nc -vz 172.17.138.144 3306

## Fase 3. Instalacion del servidor web

Instalar Nginx:

    sudo apt install nginx -y

Habilitar el servicio:

    sudo systemctl enable --now nginx

Instalar PHP-FPM y el conector MySQL:

    sudo apt install php-fpm php-mysql -y

Verificar la version y el socket:

    php -v
    ls /run/php/

Crear los directorios del proyecto:

    sudo mkdir -p /var/www/lemp-g05/public
    sudo mkdir -p /etc/lemp-g05

Configurar el sitio:

    sudo nano /etc/nginx/sites-available/lemp-g05

Activar el sitio:

    sudo ln -s /etc/nginx/sites-available/lemp-g05 /etc/nginx/sites-enabled/lemp-g05

Desactivar el sitio predeterminado:

    sudo rm -f /etc/nginx/sites-enabled/default

Validar y recargar Nginx:

    sudo nginx -t
    sudo systemctl reload nginx

## Fase 4. Sitio dinamico

Crear los archivos de la aplicacion:

    sudo nano /var/www/lemp-g05/public/index.php
    sudo nano /var/www/lemp-g05/public/detalle.php
    sudo nano /var/www/lemp-g05/public/estilos.css

Configurar la conexion PDO:

    sudo nano /etc/lemp-g05/db.php

Proteger las credenciales:

    sudo chown root:www-data /etc/lemp-g05/db.php
    sudo chmod 640 /etc/lemp-g05/db.php

Verificar la conexion:

    sudo -u www-data php -r 'require "/etc/lemp-g05/db.php"; echo "Conexion exitosa\n";'

## Fase 5. phpMyAdmin

Instalar phpMyAdmin sin Apache:

    sudo apt install phpmyadmin --no-install-recommends -y

Instalar extensiones PHP:

    sudo apt install php-mbstring php-xml php-curl php-zip php-gd -y

Crear el enlace simbolico:

    sudo ln -s /usr/share/phpmyadmin /var/www/lemp-g05/public/phpmyadmin

Configurar la conexion remota:

    sudo nano /etc/phpmyadmin/conf.d/lemp-g05.php

Proteger la configuracion:

    sudo chown root:www-data /etc/phpmyadmin/conf.d/lemp-g05.php
    sudo chmod 640 /etc/phpmyadmin/conf.d/lemp-g05.php

Comprobar que Apache no esta instalado:

    dpkg -l apache2

Validar y recargar Nginx:

    sudo nginx -t
    sudo systemctl reload nginx

## Fase 6. Seguridad

Verificar que root no puede acceder por SSH:

    sudo sshd -T | grep permitrootlogin

Configurar las reglas del firewall:

    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw allow from 172.17.138.0/24 to any port 22 proto tcp
    sudo ufw allow 80/tcp

Verificar las reglas:

    sudo ufw show added
    sudo ufw status verbose

Nota: UFW permanece inactivo debido a que el acceso SSH
del laboratorio procede de otra subred. Activacion pendiente.

Configurar la seguridad de PHP:

    sudo nano /etc/php/8.5/fpm/conf.d/99-lemp-security.ini
    sudo nano /etc/php/8.5/cli/conf.d/99-lemp-security.ini

Reiniciar PHP-FPM:

    sudo systemctl restart php8.5-fpm

Verificar la seguridad de PHP:

    php -i | grep -E 'expose_php|display_errors'
    sudo php-fpm8.5 -i | grep -E 'expose_php|display_errors'

Comprobar el bloqueo de archivos ocultos:

    curl -sI http://172.17.138.139/.env

Verificar los permisos de las credenciales:

    ls -l /etc/lemp-g05/db.php

## Fase 7. Pruebas

Configurar el dominio interno:

    sudo nano /etc/hosts

Verificar la resolucion del dominio:

    getent hosts lemp-g05.internal

Comprobar la respuesta HTTP:

    curl -sI http://lemp-g05.internal

Verificar los servicios:

    systemctl is-active nginx php8.5-fpm
    systemctl is-enabled nginx php8.5-fpm

Se comprobo la insercion de una bebida desde phpMyAdmin
y su visualizacion automatica en la pagina web.

Pendiente: prueba de reinicio y verificacion final
desde una maquina cliente.
