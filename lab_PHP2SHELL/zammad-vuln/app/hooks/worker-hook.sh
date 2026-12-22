#!/bin/sh
set -eu

echo "$(date -Is) privileged worker hook executed as UID=$(id -u)" \
    >> /var/log/zammad/service.log
