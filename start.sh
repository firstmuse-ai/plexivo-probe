#!/bin/sh
set -e

# Runtime configuration is supplied through environment variables.
: "${APP_ID:=$(cat /proc/sys/kernel/random/uuid)}"
: "${PORT:=8080}"
: "${APP_PATH:=/svc}"

mkdir -p /tmp/svc
cat > /tmp/svc/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": ${PORT},
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "${APP_ID}" } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "security": "none",
        "wsSettings": { "path": "${APP_PATH}" }
      }
    }
  ],
  "outbounds": [ { "protocol": "freedom" } ]
}
EOF

exec /opt/xray/xray run -config /tmp/svc/config.json
