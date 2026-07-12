FROM wordpress:php7.1-apache

RUN sed -i \
      -e 's|deb.debian.org/debian |archive.debian.org/debian |g' \
      -e 's|security.debian.org|archive.debian.org|g' \
      -e '/buster-updates/d' \
      /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid \
    && apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/* \
    && curl -L -o /tmp/wp-force-login.zip \
         https://downloads.wordpress.org/plugin/wp-force-login.zip \
    && unzip /tmp/wp-force-login.zip -d /var/www/html/wp-content/plugins/ \
    && rm /tmp/wp-force-login.zip

COPY . /var/www/html