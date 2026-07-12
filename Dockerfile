FROM wordpress:php7.1-apache

RUN apt-get update && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/* \
    && curl -L -o /tmp/wp-force-login.zip \
      https://downloads.wordpress.org/plugin/wp-force-login.zip \
    && unzip /tmp/wp-force-login.zip -d /var/www/html/wp-content/plugins/ \
    && rm /tmp/wp-force-login.zip

COPY . /var/www/html