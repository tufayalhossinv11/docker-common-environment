FROM php:8.4-fpm

# Arguments for user and group IDs to match the host user.
ARG UID=1000
ARG GID=1000

# Install system dependencies and clean up apt cache.
RUN apt-get update && apt-get install -y \
    build-essential libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    locales zip jpegoptim optipng pngquant gifsicle vim unzip git curl \
    libonig-dev libxml2-dev nodejs npm \
    libzip-dev libicu-dev libpq-dev \
    && docker-php-ext-configure intl \
    && docker-php-ext-install zip intl \
    && rm -rf /var/lib/apt/lists/*

# 🧩 Install WeasyPrint + dependencies (Debian 13 compatible)
RUN apt-get update && apt-get install -y \
    python3 python3-pip \
    libcairo2 libpango-1.0-0 libpangocairo-1.0-0 libgdk-pixbuf-2.0-0 \
    libpangoft2-1.0-0 libharfbuzz0b shared-mime-info fonts-liberation \
    && pip3 install --no-cache-dir --break-system-packages weasyprint \
    && ln -s /usr/local/bin/weasyprint /usr/bin/weasyprint

# Install PHP extensions
RUN docker-php-ext-install pdo_mysql pdo_pgsql mbstring exif pcntl bcmath gd

# Get latest Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer
RUN git config --global --add safe.directory /var/www/html
# Set the working directory
WORKDIR /var/www/html

# Change the www-data user inside the container to match your local user's ID
RUN usermod -u ${UID} www-data && groupmod -g ${GID} www-data

# Copy application source code.
COPY . .

# Create Laravel's directories if they don't exist,
# then set the correct ownership and permissions in a single step.
# THIS IS THE FIX.
RUN mkdir -p storage/framework/sessions storage/framework/views storage/framework/cache storage/logs bootstrap/cache && \
    chown -R www-data:www-data storage bootstrap/cache && \
    chmod -R 775 storage bootstrap/cache

# Install Node.js 20 (recommended for Laravel + Vite)
RUN apt-get update && apt-get install -y curl gnupg && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# Install procps for ps command
RUN apt-get install -y procps

# Set the entrypoint to our custom script
## --- FIX STARTS HERE ---
#ENTRYPOINT ["entrypoint.sh"]
## --- FIX ENDS HERE ---

# Set the entrypoint to our custom script using its full path
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]

EXPOSE 9000 5173
CMD ["php-fpm"]
