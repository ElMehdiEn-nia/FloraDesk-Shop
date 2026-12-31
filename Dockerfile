
FROM php:8.2-apache

# Installer l'extension PDO MySQL
RUN docker-php-ext-install pdo pdo_mysql

# Activer mod_rewrite
RUN a2enmod rewrite

# Dossier du projet
WORKDIR /var/www/html

# Copier les fichiers du projet
COPY . /var/www/html

EXPOSE 80
