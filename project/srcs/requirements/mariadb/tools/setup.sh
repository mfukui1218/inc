#!/usr/bin/env bash
# srcs/requirements/mariadb/tools/setup.sh
set -euo pipefail

get_secret() {
  local var="$1"; local file_var="${var}_FILE"
  if [ -n "${!file_var-}" ] && [ -f "${!file_var}" ]; then cat "${!file_var}"
  else printf '%s' "${!var-}"
  fi
}

DB_NAME="${MYSQL_DATABASE:-wordpress}"
DB_USER="$(get_secret MYSQL_USER)"
DB_PASS="$(get_secret MYSQL_PASSWORD)"

# データディレクトリが初期化済みか判定
if [ ! -d /var/lib/mysql/mysql ]; then
  echo "[mariadb] initializing..."
  mysql_install_db --user=mysql --datadir=/var/lib/mysql > /dev/null

  mysqld_safe --datadir=/var/lib/mysql --user=mysql &
  pid=$!

  for i in {1..30}; do mysqladmin ping --silent && break; sleep 1; done

  mysql <<SQL
CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'%';
FLUSH PRIVILEGES;
SQL

  mysqladmin shutdown
  wait "$pid"
fi

exec mysqld_safe --datadir=/var/lib/mysql --user=mysql
