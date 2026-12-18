#!/bin/sh
PORT="${PORT:-8080}"
APP_ID="${APP_ID:?}"
APP_ROUTE="${APP_ROUTE:-/api}"
cat > /tmp/config.json <<EOF
{"log":{"loglevel":"warning"},"inbounds":[{"port":$PORT,"protocol":"vless","settings":{"clients":[{"id":"$APP_ID"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"$APP_ROUTE"}}}],"outbounds":[{"protocol":"freedom"}]}
EOF
exec /usr/local/bin/svc-core run -c /tmp/config.json
