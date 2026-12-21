#!/usr/bin/env bash
# Sirve ClipFlotante en http://localhost:8080 y abre el navegador.
cd "$(dirname "$0")"
PORT="${1:-8080}"
URL="http://localhost:$PORT"
( sleep 1; (xdg-open "$URL" || open "$URL") >/dev/null 2>&1 ) &
echo "ClipFlotante en $URL  (Ctrl+C para parar)"
python3 -m http.server "$PORT" --bind 127.0.0.1
