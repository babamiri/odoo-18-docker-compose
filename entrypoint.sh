#!/bin/bash

# Set admin password from environment variable
if [ ! -z "$ODOO_ADMIN_PASSWORD" ]; then
    echo "Setting admin password from environment variable"
    sed -i "s/admin_passwd = .*/admin_passwd = $ODOO_ADMIN_PASSWORD/" /etc/odoo/odoo.conf
fi

# Set database connection from environment variables
if [ ! -z "$DB_HOST" ]; then
    echo "Setting database host: $DB_HOST"
    sed -i "s/db_host = .*/db_host = $DB_HOST/" /etc/odoo/odoo.conf
fi

if [ ! -z "$DB_USER" ]; then
    echo "Setting database user: $DB_USER"
    sed -i "s/db_user = .*/db_user = $DB_USER/" /etc/odoo/odoo.conf
fi

if [ ! -z "$DB_PASSWORD" ]; then
    echo "Setting database password"
    sed -i "s/db_password = .*/db_password = $DB_PASSWORD/" /etc/odoo/odoo.conf
fi

if [ ! -z "$DB_PORT" ]; then
    echo "Setting database port: $DB_PORT"
    sed -i "s/db_port = .*/db_port = $DB_PORT/" /etc/odoo/odoo.conf
fi

# Wait for database to be ready
echo "Waiting for database to be ready..."
sleep 10
echo "Database should be ready now!"

# Start Odoo
exec odoo "$@"
