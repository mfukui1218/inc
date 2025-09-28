#!/bin/sh    
set -euo pipefail

DOCROOT="/var/www/html"

get_secret() {
  var="$1"; file_var="${var}_FILE"
  if [ "${!file_var:-}" ] && [ -f "$(eval echo \$$file_var)" ]; then
    cat "$(eval echo \$$file_var)"
  else
    eval "printf '%s' \"\${$var:-}\""
  fi
}

DB_NAME="${WORDPRESS_DB_NAME:-wordpress}"
DB_USER="$(get_secret WORDPRESS_DB_USER)"
DB_PASS="$(get_secret WORDPRESS_DB_PASSWORD)"  
DB_HOST="${WORDPRESS_DB_HOST:-mariadb:3306}"

# 1. WordPress をダウンロード & 展開
if [ ! -f "$DOCROOT/wp-settings.php" ]; then
  echo "[wp-setup] Downloading WordPress..."
  mkdir -p "$DOCROOT"
  curl -fsSL https://wordpress.org/latest.tar.gz -o /tmp/wp.tar.gz
  tar -xzf /tmp/wp.tar.gz --strip-components=1 -C "$DOCROOT"
  rm -f /tmp/wp.tar.gz
fi

# 2. wp-config.php を生成
if [ ! -f "$DOCROOT/wp-config.php" ]; then
  cp "$DOCROOT/wp-config-sample.php" "$DOCROOT/wp-config.php"
  sed -i "s/database_name_here/$DB_NAME/" "$DOCROOT/wp-config.php"
  sed -i "s/username_here/$DB_USER/" "$DOCROOT/wp-config.php"
  sed -i "s/password_here/$DB_PASS/" "$DOCROOT/wp-config.php"
  sed -i "s/localhost/$DB_HOST/" "$DOCROOT/wp-config.php"
fi

chown -R nginx:nginx "$DOCROOT"

# 3. php-fpm をフォアグラウンドで起動
exec php-fpm82 -F
