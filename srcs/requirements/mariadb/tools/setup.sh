#!/bin/bash
set -e

# 1. Preparing socket
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# 2. Check for database existing
if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then
    echo "Initializing database..."

    mysql_install_db --user=mysql --datadir=/var/lib/mysql

    # Start temproraty MariaDB
    mysqld --user=mysql --skip-networking &
    
    # Waiting for starting
    until mysqladmin ping --silent; do
        sleep 1
    done

    # Read secrets
    DB_PASSWORD=$(cat /run/secrets/db_password | tr -d '\r\n')
    DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password | tr -d '\r\n')

    echo "Creating DB and user..."

    mysql -u root <<EOF
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
-- Setting root
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

    # Stop MariaDB
    mysqladmin -u root -p${DB_ROOT_PASSWORD} shutdown

    echo "Initialization done."
fi

# 3. Finall start
exec mysqld