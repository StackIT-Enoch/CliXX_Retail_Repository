FROM wordpress:php7.1-apache
RUN curl -L -o /tmp/wp-force-login.zip \
      https://downloads.wordpress.org/plugin/wp-force-login.zip \
    && unzip /tmp/wp-force-login.zip -d /var/www/html/wp-content/plugins/ \
    && rm /tmp/wp-force-login.zip
COPY . /var/www/html