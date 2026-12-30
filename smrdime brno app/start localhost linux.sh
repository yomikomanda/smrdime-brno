#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

cd "$SCRIPT_DIR/latest" || exit 1

python3 -m http.server 8000 &
SERVER_PID=$!

trap 'kill "$SERVER_PID" 2>/dev/null' EXIT

until curl -fsS http://localhost:8000/ >/dev/null 2>&1; do
    if ! kill -0 "$SERVER_PID" 2>/dev/null; then
        exit 1
    fi
    sleep 1
done

xdg-open http://localhost:8000

wait "$SERVER_PID"
