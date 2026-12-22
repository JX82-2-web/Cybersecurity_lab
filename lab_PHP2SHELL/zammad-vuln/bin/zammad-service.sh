#!/bin/sh
set -eu

LOG=/var/log/zammad/service.log
QUEUE=/opt/zammad-vuln/queue
PLUGIN_DIR=/opt/zammad-vuln/app/plugins

while :; do
    for f in "$QUEUE"/*.json; do
        [ -f "$f" ] || continue

        action="$(sed -n 's/.*"action"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$f" | head -n1)"
        name="$(sed -n 's/.*"name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$f" | head -n1)"
        package="$(sed -n 's/.*"package"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$f" | head -n1)"

        case "$action" in
            publish)
                echo "$(date -Is) zammad received publication: $name" \
                    >> "$LOG"

                if [ -z "$package" ] || [ ! -f "$package" ]; then
                    echo "$(date -Is) publication rejected: package unavailable" \
                        >> "$LOG"
                    rm -f -- "$f"
                    continue
                fi

                tmpdir="$(mktemp -d /tmp/zammad-publication.XXXXXX)"

                if tar -xzf "$package" -C "$tmpdir" \
                    >/dev/null 2>&1; then

                    manifest="$tmpdir/manifest.json"

                    if [ -f "$manifest" ]; then
                        entrypoint="$(
                            sed -n \
                                's/.*"entrypoint"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
                                "$manifest" | head -n1
                        )"

                        if [ -n "$entrypoint" ] \
                            && [ -f "$tmpdir/$entrypoint" ]; then

                            case "$entrypoint" in
                                plugins/*.rb)
                                    plugin_name="$(basename "$entrypoint")"

                                    cp "$tmpdir/$entrypoint" \
                                        "$PLUGIN_DIR/$plugin_name"

                                    chmod 755 \
                                        "$PLUGIN_DIR/$plugin_name"

                                    echo "$(date -Is) installed publication plugin: $plugin_name" \
                                        >> "$LOG"
                                    ;;
                                *)
                                    echo "$(date -Is) publication rejected: invalid entrypoint" \
                                        >> "$LOG"
                                    ;;
                            esac
                        else
                            echo "$(date -Is) publication rejected: missing entrypoint" \
                                >> "$LOG"
                        fi
                    else
                        echo "$(date -Is) publication rejected: missing manifest" \
                            >> "$LOG"
                    fi
                else
                    echo "$(date -Is) publication rejected: invalid archive" \
                        >> "$LOG"
                fi

                rm -rf -- "$tmpdir"
                ;;

            *)
                echo "$(date -Is) zammad processed job: $name" \
                    >> "$LOG"
                ;;
        esac

        rm -f -- "$f"
    done

    sleep 2
done
