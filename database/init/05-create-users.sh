#!/bin/bash
(
set -eu
[[ "$DB_PASSWORD" =~ ^[a-fA-F0-9]{64}$ ]] || { echo "Invalid lab password"; exit 1; }
[[ "$AUTH_DB_PASSWORD" =~ ^[a-fA-F0-9]{64}$ ]] || { echo "Invalid lab password"; exit 1; }
[[ "$USER_DB_PASSWORD" =~ ^[a-fA-F0-9]{64}$ ]] || { echo "Invalid lab password"; exit 1; }
[[ "$AUDIT_DB_PASSWORD" =~ ^[a-fA-F0-9]{64}$ ]] || { echo "Invalid lab password"; exit 1; }
MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql --protocol=socket --user=root <<SQL
CREATE USER IF NOT EXISTS 'getjobs_app'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT SELECT, INSERT, UPDATE ON getjobs_db.jobs TO 'getjobs_app'@'%';
GRANT SELECT, INSERT, UPDATE ON getjobs_db.applications TO 'getjobs_app'@'%';
CREATE USER IF NOT EXISTS 'getjobs_auth'@'%' IDENTIFIED BY '${AUTH_DB_PASSWORD}';
GRANT SELECT, INSERT ON getjobs_auth_db.users TO 'getjobs_auth'@'%';
GRANT UPDATE (password_hash, role) ON getjobs_auth_db.users TO 'getjobs_auth'@'%';
GRANT SELECT, INSERT, DELETE ON getjobs_auth_db.sessions TO 'getjobs_auth'@'%';
CREATE USER IF NOT EXISTS 'getjobs_user'@'%' IDENTIFIED BY '${USER_DB_PASSWORD}';
GRANT SELECT, INSERT, UPDATE ON getjobs_user_db.profiles TO 'getjobs_user'@'%';
CREATE USER IF NOT EXISTS 'getjobs_audit'@'%' IDENTIFIED BY '${AUDIT_DB_PASSWORD}';
GRANT SELECT, INSERT ON getjobs_audit_db.audit_logs TO 'getjobs_audit'@'%';
SQL
)
