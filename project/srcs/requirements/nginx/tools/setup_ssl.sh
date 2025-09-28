#!/usr/bin/env bash
set -euo pipefail

SSL_DIR="/etc/nginx/ssl"
CRT="$SSL_DIR/nginx.crt"
KEY="$SSL_DIR/nginx.key"

mkdir -p "$SSL_DIR"

if [ ! -f "$CRT" ] || [ ! -f "$KEY" ]; then
  echo "[nginx-setup] Generating self-signed RSA cert (2048)..."
  openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout "$KEY" -out "$CRT" \
    -subj "/C=JP/ST=Tokyo/L=Tokyo/O=42School/OU=Student/CN=localhost"
  chmod 600 "$KEY"
  chmod 644 "$CRT"
fi

exec nginx -g "daemon off;"
