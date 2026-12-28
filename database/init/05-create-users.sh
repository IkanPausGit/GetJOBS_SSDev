#!/bin/bash
(
set -eu
[[ "$DB_PASSWORD" =~ ^[a-fA-F0-9]{64}$ ]] || { echo "Invalid lab password"; exit 1; }
MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql --protocol=socket --user=root <<SQL
CREATE USER IF NOT EXISTS 'getjobs_app'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT SELECT, INSERT, UPDATE ON getjobs_db.jobs TO 'getjobs_app'@'%';
SQL
)
