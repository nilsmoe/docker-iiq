#!/bin/bash

# Function to check if MySQL is ready
#function wait_for_mysql() {
#    until mysql -u root -prootpassword -e "SELECT 1" &> /dev/null; do
#        echo "Waiting for MySQL to be ready..."
#        sleep 5  # Increase the sleep time to wait longer
#    done
#}

# Wait for MySQL to be ready
# wait_for_mysql

# Create a temporary directory with appropriate permissions
mkdir -p /tmp/test_db

# Unpack the test_db.tar.gz file into the temporary directory
tar -xzvf /docker-entrypoint-initdb.d/test_db.tar.gz -C /tmp/

# List files for debugging
echo "Contents of /tmp/test_db:"
ls /tmp/test_db

# Change to the test-db directory
cd /tmp/test_db

# Run the employees.sql script
cd /tmp/test_db
mysql -u root -proot < employees.sql

# Create a new user and grant privileges
mysql -u root -proot -e "CREATE USER 'hradmin'@'%' IDENTIFIED BY 'Password1234';"
mysql -u root -proot -e "GRANT ALL PRIVILEGES ON employees.* TO 'hradmin'@'%';"
mysql -u root -proot -e "FLUSH PRIVILEGES;"

# Clean up the temporary directory
# rm -rf /tmp/test_db
