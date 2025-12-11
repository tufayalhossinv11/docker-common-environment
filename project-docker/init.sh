#!/bin/bash

echo "Starting Docker containers..."
docker-compose up -d --build

echo "Waiting for containers to be ready..."
sleep 10

echo "Installing Composer dependencies..."
docker-compose exec app composer install

echo "Installing NPM dependencies..."
docker-compose exec app npm install

echo "Generating application key..."
docker-compose exec app php artisan key:generate

echo "Running database migrations..."
docker-compose exec app php artisan migrate

echo "Setup complete! Application is running at http://localhost:8000"
echo "Starting Vite dev server... (Press Ctrl+C to stop)"
docker-compose exec app npm run dev
