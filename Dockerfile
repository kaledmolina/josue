FROM php:8.2-fpm-alpine AS base

# Instalar dependencias del sistema
RUN apk add --no-cache \
    git \
    curl \
    \
# Instalar extensiones PHP necesarias para Laravel
    && docker-php-ext-install pdo_mysql bcmath \
    && pecl install redis \
    && docker-php-ext-enable redis

# Configurar directorio de trabajo
WORKDIR /var/www

# Copiar composer y dependencias
COPY composer.json composer-lock.lock ./
RUN composer install --no-interaction --optimize-autoloader --no-dev

# Copiar el código de la aplicación
COPY . .

# Configurar permisos
RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache

EXPOSE 9000
CMD ["php-fpm"]
