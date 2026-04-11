#!/bin/bash
set -e

# --- Secrets ---
SQL_PASSWORD="$(cat /run/secrets/db_password)"
ADMIN_PASSWORD="$(cat /run/secrets/admin_password)"
USER_PASSWORD="$(cat /run/secrets/user_password)"

# --- Waiting for MariaDB ---
until mysqladmin ping -h"$SQL_HOST" -u"$MYSQL_USER" -p"$SQL_PASSWORD" --silent; do
    echo "Waiting for MariaDB..."
    sleep 2
done

cd /var/www/html

# --- Installing ---
if [ ! -f wp-config.php ]; then
    echo "Setting up WordPress..."

    if [ ! -f index.php ]; then
        wp core download --allow-root
    fi

    # Config
    wp config create --allow-root \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$SQL_PASSWORD" \
        --dbhost="$SQL_HOST"

    # Installing
    wp core install --allow-root \
        --url="$DOMAIN_NAME" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --skip-email

    # User
    wp user create --allow-root \
        "$WP_USER" "$WP_USER_EMAIL" \
        --role=author \
        --user_pass="$USER_PASSWORD"

    chown -R www-data:www-data /var/www/html

    echo "WordPress ready!"
else
    echo "WordPress already installed."
fi

exec php-fpm7.4 -F