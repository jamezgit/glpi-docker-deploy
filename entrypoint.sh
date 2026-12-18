#!/bin/bash
set -e

echo "Aguardando o banco de dados MariaDB iniciar..."
until mysqladmin ping -h"$DB_HOST" -u"$DB_USER" -p"$DB_PASSWORD" --silent; do
    sleep 2
done

if [ ! -f /var/www/html/glpi/config/config_db.php ]; then
    echo "Configurando e instalando o banco de dados do GLPI via CLI..."
    php /var/www/html/glpi/bin/console glpi:database:install \
        --db-host="$DB_HOST" \
        --db-name="$DB_NAME" \
        --db-user="$DB_USER" \
        --db-password="$DB_PASSWORD" \
        --no-interaction
    
    chown -R www-data:www-data /var/www/html/glpi/files /var/www/html/glpi/config
    echo "Instalação concluída com sucesso!"
fi

exec apache2ctl -D FOREGROUND
