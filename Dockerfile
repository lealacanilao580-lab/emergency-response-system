
FROM php:8.2-apache

RUN docker-php-ext-install mysqli pdo pdo_mysql

RUN a2enmod rewrite

RUN sed -i 's/Listen 80/Listen 10000/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:10000>/' /etc/apache2/sites-available/000-default.conf

# Keep the existing /incident_management/ URL structure
COPY . /var/www/html/incident_management/

# Redirect the website root to the homepage
RUN printf '<?php header("Location: /incident_management/index.php"); exit; ?>' > /var/www/html/index.php

RUN chown -R www-data:www-data /var/www/html

EXPOSE 10000

CMD ["apache2-foreground"]
