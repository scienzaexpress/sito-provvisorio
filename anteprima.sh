#!/bin/sh
# Apre la pagina in anteprima da un piccolo server locale (serve per leggere news.txt).
# Uso: ./anteprima.sh        poi ferma con Ctrl+C
qui="$(cd "$(dirname "$0")" && pwd)"
porta=8002
cd "$qui" || exit 1
echo "Anteprima su http://127.0.0.1:$porta/  (Ctrl+C per fermare)"
( sleep 1; chromium "http://127.0.0.1:$porta/" >/dev/null 2>&1 || xdg-open "http://127.0.0.1:$porta/" >/dev/null 2>&1 ) &
exec python3 -m http.server "$porta" --bind 127.0.0.1
