#!/bin/sh
export GRANIAN_HOST="127.0.0.1"
export GRANIAN_PORT="8080"
export SEARXNG_SETTINGS_PATH="/etc/searxng/settings.yml"

HASH=$(caddy hash-password --plaintext "$AUTH_PASS")

cat << EOF > /etc/Caddyfile
{
    admin off
}

:${PORT:-10000} {
    basic_auth {
        ${AUTH_USER} ${HASH}
    }
    reverse_proxy 127.0.0.1:8080
}
EOF

/usr/local/searxng/entrypoint.sh &
exec caddy run --config /etc/Caddyfile --adapter caddyfile
