FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Instala Apache, PHP 8.3 nativo, jq (leitor JSON) e cliente MariaDB
RUN apt-get update && apt-get install -y \
    curl wget jq mariadb-client \
    apache2 libapache2-mod-php \
    php php-apcu php-cli php-common php-curl php-gd php-imap \
    php-ldap php-mysql php-xml php-mbstring \
    php-bcmath php-intl php-zip php-bz2 \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# 2. Busca a última versão na API do GitHub com jq (jeito profissional!) e baixa o GLPI
RUN DOM="github.com" \
    && API_URL="https://api.${DOM}/repos/glpi-project/glpi/releases/latest" \
    && DL_URL="https://${DOM}/glpi-project/glpi/releases/download" \
    && GLPI_VERSION=$(curl -fsSL -H "User-Agent: GLPI-Docker" "$API_URL" | jq -r '.tag_name') \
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
