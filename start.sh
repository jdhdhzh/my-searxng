#!/bin/sh
export GRANIAN_HOST="127.0.0.1"
export GRANIAN_PORT="8080"

cp /etc/searxng/settings.yml /tmp/settings.yml

if [ -n "$OUTGOING_PROXY" ]; then
  echo "" >> /tmp/settings.yml
  cat << EOF >> /tmp/settings.yml
  proxies:
    all://:
      - ${OUTGOING_PROXY}
EOF
fi

export SEARXNG_SETTINGS_PATH="/tmp/settings.yml"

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
