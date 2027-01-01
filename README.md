# Grafana, Prometheus and Loki

One-click deploy of [Grafana](https://grafana.com/) 13.4, [Prometheus](https://prometheus.io/) 3.17 and [Loki](https://grafana.com/oss/loki/) 3.7 on Railway.

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/grafana-stack)

## What the Template Sets Up

| Service | Root directory | Volume | Network |
|---------|----------------|--------|---------|
| `grafana` | `packages/grafana` | `/var/lib/grafana` | Public domain, port 3000 |
| `prometheus` | `packages/prometheus` | `/prometheus` | Private only, port 9090 |
| `loki` | `packages/loki` | `/loki` | Private only, port 3100 |

Grafana starts with Prometheus and Loki added as data sources. Prometheus scrapes itself and Grafana. Loki receives only the logs that you send to it.

## Variables

### Grafana

| Variable | Description | Default |
|----------|-------------|---------|
| `GF_SECURITY_ADMIN_USER` | Admin username | `admin` |
| `GF_SECURITY_ADMIN_PASSWORD` | Admin password, read on the first start only | Generated |
| `GF_SERVER_ROOT_URL` | Public URL used in links | The public domain |
| `PROMETHEUS_HOST` | Prometheus private domain | `${{prometheus.RAILWAY_PRIVATE_DOMAIN}}` |
| `LOKI_HOST` | Loki private domain | `${{loki.RAILWAY_PRIVATE_DOMAIN}}` |
| `PORT` | HTTP port | `3000` |

### Prometheus

| Variable | Description | Default |
|----------|-------------|---------|
| `GRAFANA_HOST` | Grafana private domain to scrape | `${{grafana.RAILWAY_PRIVATE_DOMAIN}}` |
| `PORT` | HTTP port | `9090` |

Prometheus keeps 15 days of metrics.

### Loki

| Variable | Description | Default |
|----------|-------------|---------|
| `LOKI_RETENTION_PERIOD` | How long logs are kept, at least `24h`, or `0s` to keep them forever | `744h` (`0s` if unset) |
| `PORT` | HTTP port | `3100` |

## After Deploying

1. Open the public domain of `grafana`.
2. Log in as `admin` with the value of `GF_SECURITY_ADMIN_PASSWORD`.
3. Open **Explore** and select Prometheus or Loki.

## Adding Scrape Targets

Fork this repo, point the `prometheus` service at your fork and add a job to `packages/prometheus/prometheus.yml`:

```yaml
scrape_configs:
  - job_name: "my-app"
    static_configs:
      - targets: ["my-app.railway.internal:8080"]
```

The app must serve metrics in Prometheus format at `/metrics` and listen on IPv6 (`::`).

## Sending Logs to Loki

From a service in the same project, use [Grafana Alloy](https://grafana.com/docs/alloy/) or a Loki client library, or post to the push API:

```
http://${{loki.RAILWAY_PRIVATE_DOMAIN}}:3100/loki/api/v1/push
```

Loki has no public domain because it has no authentication.
