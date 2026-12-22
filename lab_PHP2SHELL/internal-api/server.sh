#!/bin/sh
set -eu
exec python3 /opt/internal-api/server.py >> /var/log/internal-api/server.log 2>&1
