FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Instala Apache, PHP, extensões e cliente MariaDB
RUN apt-get update && apt-get install -y \
    curl wget software-properties-common mariadb-client \
    && add-apt-repository ppa:ondrej/php -y \
    && apt-get update && apt-get install -y \
    apache2 libapache2-mod-php php-soap php-cas php \
    php-apcu php-cli php-common php-curl php-gd php-imap \
    php-ldap php-mysql php-xmlrpc php-xml php-mbstring \
    php-bcmath php-intl php-zip php-bz2 \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# 2. Busca a última versão na API do GitHub e baixa o GLPI
RUN DOM="github.com" \
    && API_URL="https://api.${DOM}/repos/glpi-project/glpi/releases/latest" \
    && DL_URL="https://${DOM}/glpi-project/glpi/releases/download" \
    && GLPI_VERSION=$(curl -s "$API_URL" | grep -Po '"tag_name": "\K.*?(?=")') \
    && echo "Baixando GLPI versao: $GLPI_VERSION" \
    && wget -qO- "${DL_URL}/${GLPI_VERSION}/glpi-${GLPI_VERSION}.tgz" | tar -xz -C /var/www/html/ \
    && chown -R www-data:www-data /var/www/html/glpi \
    && find /var/www/html/glpi -type d -exec chmod 775 {} \; \
    && find /var/www/html/glpi -type f -exec chmod 644 {} \;

# 3. Configura o Apache para apontar para /public
RUN sed -i 's|/var/www/html|/var/www/html/glpi/public|g' /etc/apache2/sites-available/000-default.conf \
    && a2enmod rewrite

# 4. Copia o script e remove quebras de linha do Windows (CRLF -> LF)
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh && chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
