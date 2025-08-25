#!/bin/bash

# Start Prometheus container with mounted config
docker run -d --name prometheus -p 9090:9090 \
  -v $(pwd)/prometheus/prometheus.yml:/etc/prometheus/prometheus.yml \
  -v $(pwd)/alerts:/etc/prometheus/alerts \
  prom/prometheus

# Start Grafana container with config/dashboards mounted
docker run -d --name grafana -p 3000:3000 \
  -v $(pwd)/grafana/provisioning:/etc/grafana/provisioning \
  grafana/grafana

echo "Prometheus and Grafana started. Access Grafana at http://localhost:3000"

