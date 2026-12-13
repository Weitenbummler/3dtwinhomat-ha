#!/bin/sh
# 3DTwinHOMat · © 2026 Oliver Tesch · T3SCH.digital
# Start im Container. Alle Daten liegen unter /data (in Home Assistant Teil der Backups).
#  - Als App in Home Assistant (SUPERVISOR_TOKEN gesetzt): Anmeldung über Ingress, Verbindung über den Supervisor.
#  - Mit docker compose: Port 8090, Verbindung über DREIDTWINHOMAT_HA_ADRESSE und das Token in DREIDTWINHOMAT_HA_TOKEN.
set -eu
DATEN=/data
PROGRAMM=/opt/3dtwinhomat
mkdir -p "$DATEN/profile"

if [ -n "${SUPERVISOR_TOKEN:-}" ]; then
  export DREIDTWINHOMAT_INGRESS=ja
  ROLLE=$(sed -n 's/.*"andere_benutzer" *: *"\([a-z]*\)".*/\1/p' "$DATEN/options.json" 2>/dev/null || true)
  export DREIDTWINHOMAT_INGRESS_ROLLE="${ROLLE:-bediener}"
  export DREIDTWINHOMAT_PORT=8099
  HA_ADRESSE="${DREIDTWINHOMAT_HA_ADRESSE:-http://supervisor/core}"
  # Profile lesen Tokens nur aus DREIDTWINHOMAT_-Variablen.
  export DREIDTWINHOMAT_HA_TOKEN="$SUPERVISOR_TOKEN"
else
  export DREIDTWINHOMAT_PORT="${DREIDTWINHOMAT_PORT:-8090}"
  HA_ADRESSE="${DREIDTWINHOMAT_HA_ADRESSE:-}"
fi
export DREIDTWINHOMAT_WEB="$PROGRAMM/web"
export DREIDTWINHOMAT_ADRESSE="${DREIDTWINHOMAT_ADRESSE:-0.0.0.0}"
export DREIDTWINHOMAT_PROFILE="$DATEN/profile"
export DREIDTWINHOMAT_DATENBANK="$DATEN/3dtwinhomat.db"
export DREIDTWINHOMAT_EINSTELLUNGEN="$DATEN/einstellungen.yaml"

# Beim ersten Start: das Musterhaus, dazu die Verbindung zu Home Assistant als zweite Quelle.
if [ -z "$(ls -A "$DATEN/profile")" ]; then
  cp -R "$PROGRAMM/beispiele/musterhaus" "$DATEN/profile/musterhaus"
  if [ -n "$HA_ADRESSE" ]; then
    sed -i "s|^  - {kennung: vorfuehrung, art: demo}\$|&\n  - {kennung: ha, art: homeassistant, adresse: \"$HA_ADRESSE\", token_aus: DREIDTWINHOMAT_HA_TOKEN}|" \
      "$DATEN/profile/musterhaus/installation.yaml"
  fi
  echo "Erster Start: Musterhaus unter $DATEN/profile angelegt."
fi

exec "$PROGRAMM/bin/3dtwinhomat"
