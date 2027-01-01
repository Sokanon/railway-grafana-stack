# Copy Loki binary from official image (which is distroless / has no shell)
FROM grafana/loki:3.7.11 AS loki-bin

FROM alpine:3.24.4

# Install su-exec for privilege dropping
RUN apk add --no-cache su-exec ca-certificates

# Copy Loki binary from official image
COPY --from=loki-bin /usr/bin/loki /usr/bin/loki

# Paths are relative to packages/loki, the service's root directory on Railway
COPY loki-config.yaml /etc/loki/loki-config.template.yaml
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# Create loki user
RUN addgroup -g 10001 loki && adduser -D -u 10001 -G loki loki

# Railway requires apps to listen on PORT; default to 3100 for Loki.
ENV PORT=3100
# 0s keeps logs forever
ENV LOKI_RETENTION_PERIOD=0s

ENTRYPOINT ["/entrypoint.sh"]
