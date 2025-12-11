#!/bin/sh
set -e

# Wait for DB if needed (optional)
# ./wait-for-it.sh mysql:3306 --timeout=60

# Install Composer dependencies if not present
if [ ! -f "vendor/autoload.php" ]; then
    echo "Installing Composer dependencies..."
    composer install --no-progress --no-interaction
fi

# Ensure .env file exists
if [ ! -f ".env" ]; then
    echo "Creating .env file and generating key..."
    cp .env.example .env
    php artisan key:generate
fi

# Set permissions
echo "Setting storage and bootstrap permissions..."
chown -R www-data:www-data storage bootstrap/cache
chmod -R 775 storage bootstrap/cache

# Clear caches
php artisan config:clear || true
php artisan cache:clear || true
php artisan view:clear || true

# Start Vite (non-blocking, persistent)
echo "Starting Vite dev server..."
nohup npm run dev -- --host 0.0.0.0 > /dev/null 2>&1 &

# Start PHP-FPM
echo "Starting PHP-FPM..."
exec php-fpm
