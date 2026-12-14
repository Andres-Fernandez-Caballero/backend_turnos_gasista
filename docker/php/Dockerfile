
FROM php:8.3-fpm-bookworm

# Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Node.js y npm
COPY --from=node:22-bookworm-slim /usr/local/ /usr/local/

# Dependencias del sistema y extensiones PHP
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    unzip \
    zip \
    libicu-dev \
    libzip-dev \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    libonig-dev \
    libxml2-dev \
    libcurl4-openssl-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        pdo_mysql \
        bcmath \
        intl \
        opcache \
        pcntl \
        exif \
        gd \
        zip \
        mbstring \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Usuario de desarrollo
RUN groupadd --gid 1000 dev \
    && useradd --uid 1000 --gid dev \
       --create-home --shell /bin/bash dev

# Configuración PHP
COPY docker/php/php.ini /usr/local/etc/php/conf.d/99-custom.ini

# PHP-FPM ejecuta los procesos con el usuario dev
RUN sed -i 's/^user = www-data/user = dev/' /usr/local/etc/php-fpm.d/www.conf \
    && sed -i 's/^group = www-data/group = dev/' /usr/local/etc/php-fpm.d/www.conf

WORKDIR /var/www/html

EXPOSE 9000

CMD ["php-fpm", "-F"]
