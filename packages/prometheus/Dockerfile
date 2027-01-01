FROM prom/prometheus:v3.17.0

USER root

# Paths are relative to packages/prometheus, the service's root directory on Railway
COPY prometheus.yml /etc/prometheus/prometheus.template.yml
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# Railway requires apps to listen on PORT; default to 9090 for Prometheus.
ENV PORT=9090
ENV GRAFANA_HOST=localhost
ENV GRAFANA_PORT=3000

ENTRYPOINT ["/entrypoint.sh"]
