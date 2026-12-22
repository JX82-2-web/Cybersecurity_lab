#!/bin/sh
set -eu
mkdir -p /var/lib/report-worker/jobs
while :; do
  for job in /var/lib/report-worker/jobs/*.json; do
    [ -f "$job" ] || continue
    python3 /opt/report-worker/worker.py "$job" >> /var/log/report-worker/worker.log 2>&1 || true
    rm -f -- "$job"
  done
  sleep 3
done
