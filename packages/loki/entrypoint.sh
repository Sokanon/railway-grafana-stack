#!/bin/sh
set -e

# Railway injects PORT and uses it for healthchecks.
LISTEN_PORT="${PORT:-3100}"

# Substitute the listen port and retention into the config template
sed -e "s|\${LISTEN_PORT}|${LISTEN_PORT}|g" \
    -e "s|\${LOKI_RETENTION_PERIOD}|${LOKI_RETENTION_PERIOD:-0s}|g" \
  /etc/loki/loki-config.template.yaml > /tmp/loki-config.yaml

# Create the data directory when no volume is mounted, and fix ownership when
# one is (Railway volumes mount as root)
mkdir -p /loki
chown -R 10001:10001 /loki 2>/dev/null || true

exec su-exec loki /usr/bin/loki -config.file=/tmp/loki-config.yaml
