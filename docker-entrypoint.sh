#!/bin/sh
set -e
: "${PORT:=8080}"
API_BASE_URL="${VITE_API_BASE_URL:-${API_BASE_URL:-}}"

cat > /usr/share/nginx/html/config.js <<EOF
window.__ORKIO_CONFIG__ = { API_BASE_URL: "${API_BASE_URL}" };
EOF

envsubst '\$PORT' < /etc/nginx/conf.d/default.conf > /tmp/default.conf
mv /tmp/default.conf /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
