#!/bin/sh
set -e

# /data und /config werden root-owned eingehängt – hier korrigieren
chown -R mini:mini /data /config 2>/dev/null || true

# HA-Optionen als Umgebungsvariablen übernehmen (leere Werte = Server-Default)
if [ -f /data/options.json ]; then
    eval "$(python -c '
import json, shlex
for k, v in json.load(open("/data/options.json")).items():
    if isinstance(v, bool):
        v = "1" if v else "0"
    if k.startswith("MINI_") and v not in (None, ""):
        print("export %s=%s" % (k, shlex.quote(str(v))))
')"
fi

# Der Server nutzt HTTPS, solange ein Zertifikat existiert: bei SSL=aus entfernen
if [ "$MINI_SSL" = "0" ]; then
    rm -f /config/minifiles/server.crt /config/minifiles/server.key
fi

# Privilegien auf "mini" zurückfallen lassen und Original-Prozess starten
if command -v su-exec >/dev/null 2>&1; then
    exec su-exec mini "$@"
elif command -v gosu >/dev/null 2>&1; then
    exec gosu mini "$@"
else
    exec setpriv --reuid=mini --regid=mini --clear-groups -- "$@"
fi
