#!/bin/sh
set -eu

LOG=/var/log/zammad/privileged-service.log
PLUGIN_DIR=/opt/zammad-vuln/app/plugins
LOADED_DIR=/opt/zammad-vuln/app/plugins/loaded

mkdir -p "$LOADED_DIR"

while :; do
    for plugin in "$PLUGIN_DIR"/*.rb; do
        [ -f "$plugin" ] || continue
        [ -x "$plugin" ] || continue

        name="$(basename "$plugin")"

        echo "$(date -Is) loading privileged plugin: $name" \
            >> "$LOG"

        if "$plugin" >>"$LOG" 2>&1; then
            mv -- "$plugin" "$LOADED_DIR/$name"

            echo "$(date -Is) privileged plugin consumed: $name" \
                >> "$LOG"
        else
            echo "$(date -Is) privileged plugin failed: $name" \
                >> "$LOG"
        fi
    done

    sleep 2
done
