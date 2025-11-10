FROM php:8.3-fpm-alpine

# Install essential system packages (git, curl, zip) and PHP extensions
# The 'pdo_pgsql' extension is necessary to connect to PostgreSQL
RUN apk add --no-cache \
    postgresql-dev \
    git \
    curl \
    libxml2-dev \
    libzip-dev \
    && docker-php-ext-install pdo pdo_pgsql zip

# Install Composer globally inside the container
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set the working directory to the project root inside the container
WORKDIR /var/www/html

EXPOSE 80

# New CMD: This makes the container's primary job to run the Laravel development server
CMD php artisan serve --host=0.0.0.0 --port=80