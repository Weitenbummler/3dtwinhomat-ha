# 3DTwinHOMat – App für Home Assistant

3DTwinHOMat zeigt dein Haus in 3D, mit den Zuständen aus Home Assistant: Leuchten, Rollläden, Fenster, Temperaturen
und Energie erscheinen live im Haus. Dieses Repository macht 3DTwinHOMat zu einer App (früher „Add-on“) für Home
Assistant OS und Supervised.

Hier stehen nur veröffentlichte Versionen. 3DTwinHOMat ist noch in der Entwicklung (Version 0.22.0); eine Website
mit Häufigen Fragen und Support folgt mit Version 1.0.

## Installieren (Home Assistant OS)

1. **Einstellungen → Apps → App-Store → ⋮ → Repositories**
2. Adresse eintragen: `https://github.com/Weitenbummler/3dtwinhomat-ha`
3. **3DTwinHOMat** öffnen, **Installieren**, **Starten**, „In Seitenleiste anzeigen“.

Home Assistant baut das Image beim Installieren auf dem Gerät (aarch64 oder amd64) und lädt dazu das Programmpaket
`3DTwinHOMat-<version>-server.tar` aus dem Release dieses Repositorys. Neue Versionen erscheinen in Home Assistant
als Update; mit „Automatisch aktualisieren“ installiert Home Assistant sie selbst (frühestens einen Tag nach dem
Erscheinen, vorher mit Sicherung). Bedienung: [DOCS.md](3dtwinhomat/DOCS.md), Änderungen:
[CHANGELOG.md](3dtwinhomat/CHANGELOG.md).

## Ohne Home Assistant OS (docker compose)

```bash
git clone https://github.com/Weitenbummler/3dtwinhomat-ha.git
cd 3dtwinhomat-ha
echo "DREIDTWINHOMAT_HA_TOKEN=<langlebiges Token>" > .env
docker compose up -d --build
```

Dann `http://localhost:8090` öffnen und den ersten Verwalter anlegen. `DREIDTWINHOMAT_HA_ADRESSE` zeigt auf Home
Assistant (Standard `http://localhost:8123`).

## Datenschutz

3DTwinHOMat läuft vollständig in deinem Home Assistant und verbindet sich nur mit ihm. Es sendet keine Daten an
T3SCH.digital oder an Dritte und enthält kein Tracking. Beim Installieren und bei Updates lädt Home Assistant das
Programmpaket von GitHub; dafür gelten die Datenschutzbestimmungen von GitHub.

## Rechte

Alle Rechte vorbehalten.
Verwendete Fremdkomponenten und ihre Lizenzen: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

Dieses Repository wird bei jedem Release automatisch erzeugt; Änderungen hier gehen beim nächsten Release verloren.

---
Ein Produkt von T3SCH.digital, Inhaber Oliver&nbsp;Tesch. © 2026 Oliver Tesch · T3SCH.digital
