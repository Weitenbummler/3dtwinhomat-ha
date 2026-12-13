# 3DTwinHOMat

Dein Haus in 3D, mit Licht, Fenstern, Toren, Temperaturen und Energie aus Home Assistant.

## Erster Start

1. App installieren und starten. In der Seitenleiste erscheint **3D-Haus**.
2. Beim ersten Start legt die App das **Musterhaus** an. Es läuft zunächst mit Vorführwerten
   und kennt schon die Verbindung `ha` zu diesem Home Assistant.
3. Unter **Verwalten** das eigene Haus zeichnen oder ein Profil hochladen und die Signale
   den Bauteilen zuordnen (Quelle `ha`).

Eine eigene Anmeldung gibt es nicht: Wer in Home Assistant angemeldet ist, ist es auch hier.

## Rollen

| Benutzer in Home Assistant | Rolle in 3DTwinHOMat |
|---|---|
| Administrator oder Eigentümer | Verwalter (Haus bearbeiten, Benutzer, Einstellungen) |
| alle anderen | wie unter „Rolle der anderen Benutzer“ eingestellt: Bediener (schalten) oder Betrachter (nur ansehen) |

Schalten ist zusätzlich nur bei Bauteilen möglich, die im Profil dafür freigegeben sind.

## Wandtablet (z. B. Fully Kiosk Browser)

Benutzer ohne Administratorrechte lässt Home Assistant nicht immer in die App („nicht erreichbar (Unauthorized)“).
Für ein Wandtablet gibt es daher einen eigenen Zugang:

1. Unter **Konfiguration → Netzwerk** beim „Direkten Zugang für Wandtablets“ den Port `8099` eintragen und die App
   neu starten (leer = aus).
2. In der App **Benutzer → Geräte** ein Gerät anlegen und die angezeigte Adresse kopieren (sie erscheint nur einmal).
3. Im Dashboard eine Karte **Webseite** mit dieser Adresse anlegen. Das Dashboard bleibt die Startseite des Tablets.

Das Tablet zeigt nur sein Haus und ändert nichts. Ohne Gerät kommt über den Port niemand herein.

## Daten und Sicherung

Profile, Einstellungen und die Datenbank liegen im Datenordner der App und sind damit Teil
der Backups von Home Assistant.

## Ohne Home Assistant OS

Wer Home Assistant als Container betreibt, startet 3DTwinHOMat mit `docker compose`
(Datei `compose.yaml` in diesem Repository, Anleitung in der README).
