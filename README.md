<p align="center"><img src="3dtwinhomat/logo.png" alt="3DTwinHOMat von T3SCH.digital" width="400"></p>

<p align="center"><strong>Your house in 3D – live with the states from Home Assistant.</strong><br>
<a href="#deutsch">Deutsch weiter unten</a></p>

<p align="center">
<img alt="Version" src="https://img.shields.io/badge/version-0.30.1-17191d">
<img alt="Architectures" src="https://img.shields.io/badge/arch-aarch64%20%7C%20amd64-17191d">
<img alt="Status" src="https://img.shields.io/badge/status-in%20development-8eb3ff">
<img alt="Licence" src="https://img.shields.io/badge/licence-free%20private%20use-69717d">
</p>

<p align="center">
<a href="https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FWeitenbummler%2F3dtwinhomat-ha"><img src="https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg" alt="Add this repository to your Home Assistant"></a>
</p>

![3DTwinHOMat: the sample house on a summer afternoon](bilder/en/ansicht-tag.jpg)

## About

3DTwinHOMat builds a 3D model of your house – walls, rooms, roof, windows, doors, garden and surroundings – and brings
it to life with your Home Assistant: lights glow in the right room, shutters and garage doors move, open windows
show up, temperatures colour a heat map and the energy panel shows where your power flows. Sun, seasons, night and
weather follow the real time and place.

This repository turns 3DTwinHOMat into a Home Assistant app (formerly “add-on”) for Home Assistant OS and Supervised.
It contains released versions only. 3DTwinHOMat is still in development (version 0.30.1); a website with FAQ
follows with version 1.0.

## Features

**Your house in 3D**

- Draw your house in a six-step wizard: outline, floors, roof, rooms (taken from your Home Assistant areas), windows
  and doors by tapping on the wall. A photo or floor plan can be placed underneath as a template to trace.
- Garden with trees, shrubs, conifers and hedges (they snap to lines), plus pool, whirlpool, play equipment and more.
- Surroundings with neighbouring buildings, roads and terrain, from official open data where available.
- Time of day, seasons with snow cover, night sky and weather; try any date and weather to see how it looks.

**Live with Home Assistant**

- Devices from Home Assistant with suggestions for each room: lights, light strips and fairy lights (even wrapped
  around a tree), shutters, garage doors and gates, windows and doors, temperature and humidity sensors.
- Switch released lights with one click right in the house.
- Values appear when you point at something, or permanently in the “Values” panel.
- **Levels** lifts floors and roof apart and shows every floor plan with room names.
- **Heat map** colours the rooms by temperature from your room sensors.
- **Energy** shows solar, grid, battery, house and car, taken from your Home Assistant energy settings.
- Weather from Home Assistant, rain from a rain-radar sensor.

**Made for the whole family**

- No separate login: whoever is signed in to Home Assistant is signed in here. Administrators manage the house; all
  other users may switch or only look (your choice).
- On a dashboard: a button or a “Webpage” card with only the house, with a start view of your choice.
- Wall tablets (for example Fully Kiosk Browser) get their own read-only access with a device key.
- Every change is kept in the history and can be compared and restored.
- English and German interface; light and dark.
- Everything stays in your home: no cloud, no account, no tracking.

## Screenshots

| | |
|---|---|
| ![Garden in the evening sun](bilder/en/ansicht-garten.jpg) | ![Winter day with snow](bilder/en/ansicht-winter.jpg) |
| Garden in the evening sun | Winter day with snow |
| ![Winter evening with the lights on](bilder/en/ansicht-nacht.jpg) | ![Levels with room names](bilder/en/ebenen.jpg) |
| Winter evening with the lights on | Levels with room names |
| ![Heat map of the rooms](bilder/en/waermebild.jpg) | ![Energy flow](bilder/en/energie.jpg) |
| Heat map of the rooms | Energy flow |
| ![House editor: find an object by name, room or entity](bilder/en/haus.jpg) | ![Garden plan with search](bilder/en/garten.jpg) |
| House editor with floor plan | Garden plan |

All pictures show the sample house with made-up values.

## Installation

[![Add this repository to your Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FWeitenbummler%2F3dtwinhomat-ha)

Or by hand:

1. **Settings → Apps → App store → ⋮ → Repositories**
2. Add `https://github.com/Weitenbummler/3dtwinhomat-ha`
3. Open **3DTwinHOMat**, select **Install**, then **Start** and “Show in sidebar”.

Home Assistant builds the image on your device (aarch64 or amd64) and downloads the program package
`3DTwinHOMat-<version>-server.tar` from the release of this repository. Updates appear in Home Assistant like for any
other app; with “Auto update” Home Assistant installs them itself.

**Requirements:** Home Assistant OS or Supervised on aarch64 or amd64, and a browser with WebGL (any current desktop,
tablet or phone browser).

The full guide – first steps, options, roles, dashboard, wall tablets, backup and known limitations – is in the
[documentation](3dtwinhomat/DOCS.md), also shown in the app’s **Documentation** tab. Changes:
[CHANGELOG.md](3dtwinhomat/CHANGELOG.md).

### Without Home Assistant OS (docker compose)

```bash
git clone https://github.com/Weitenbummler/3dtwinhomat-ha.git
cd 3dtwinhomat-ha
echo "DREIDTWINHOMAT_HA_TOKEN=<long-lived access token>" > .env
docker compose up -d --build
```

Then open `http://localhost:8090` and create the first administrator. `DREIDTWINHOMAT_HA_ADRESSE` points to Home
Assistant (default `http://localhost:8123`).

### Describe your house with AI

With an AI that understands images you can describe your house from photos and plans, step by step. Each pack contains
the instructions for you, the task and rules for the AI and a valid example; the app checks every result. The packs are
also in the app (Help → “Describing the house with AI”).

Simplest way: give an AI with internet access the link to the start file and write “Read this file and work through it
with me.” – it fetches the packs itself:
`https://raw.githubusercontent.com/Weitenbummler/3dtwinhomat-ha/main/ki/3dtwinhomat-ki-start-en.md`

| Step | Pack |
|---|---|
| Start (all steps in turn) | [ki/3dtwinhomat-ki-start-en.md](ki/3dtwinhomat-ki-start-en.md) |
| 0 Preparation | [ki/3dtwinhomat-ki-0-vorbereitung-en.md](ki/3dtwinhomat-ki-0-vorbereitung-en.md) |
| 1 Building shell | [ki/3dtwinhomat-ki-1-huelle-en.md](ki/3dtwinhomat-ki-1-huelle-en.md) |
| 2 Windows, doors, gates | [ki/3dtwinhomat-ki-2-oeffnungen-en.md](ki/3dtwinhomat-ki-2-oeffnungen-en.md) |
| 3 Extensions and outbuildings | [ki/3dtwinhomat-ki-3-anbauten-en.md](ki/3dtwinhomat-ki-3-anbauten-en.md) |
| 4 Rooms | [ki/3dtwinhomat-ki-4-raeume-en.md](ki/3dtwinhomat-ki-4-raeume-en.md) |
| 5 Garden | [ki/3dtwinhomat-ki-5-garten-en.md](ki/3dtwinhomat-ki-5-garten-en.md) |

## Privacy

3DTwinHOMat runs entirely inside your Home Assistant and only talks to it. It sends no data to T3SCH.digital or
anyone else and contains no tracking. When you install or update, Home Assistant downloads the program package from
GitHub; GitHub’s privacy statement applies to that download.

## Support

Found a bug or have an idea? Please open an [issue](https://github.com/Weitenbummler/3dtwinhomat-ha/issues) – in English or German. Please
include the version of 3DTwinHOMat and Home Assistant, your browser and, for errors, the app log (**Settings → Apps →
3DTwinHOMat → Log**). Please never post access tokens, device addresses with `geraet=` or other secrets.

## Licence

3DTwinHOMat is free for private use. All rights reserved: you may install and use it, but not redistribute or modify
it. Details: [LICENSE.md](LICENSE.md). Third-party components and their licences:
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

“3DTwinHOMat” and its symbol are marks of T3SCH.digital. Home Assistant is a trademark of its owner; 3DTwinHOMat is
an independent product and not affiliated with or endorsed by the Home Assistant project.

---

<a id="deutsch"></a>

# 3DTwinHOMat – Deutsch

**Dein Haus in 3D – live mit den Zuständen aus Home Assistant.**

![3DTwinHOMat: das Musterhaus an einem Sommernachmittag](bilder/de/ansicht-tag.jpg)

## Worum es geht

3DTwinHOMat baut dein Haus als 3D-Modell – Wände, Räume, Dach, Fenster, Türen, Garten und Umgebung – und erweckt es
mit deinem Home Assistant zum Leben: Leuchten brennen im richtigen Raum, Rollläden und Garagentore fahren, offene
Fenster sind zu sehen, Temperaturen färben ein Wärmebild und das Feld Energie zeigt, wohin der Strom fließt. Sonne,
Jahreszeit, Nacht und Wetter folgen der echten Zeit und dem Ort.

Dieses Repository macht 3DTwinHOMat zu einer App (früher „Add-on“) für Home Assistant OS und Supervised. Hier stehen
nur veröffentlichte Versionen. 3DTwinHOMat ist noch in der Entwicklung (Version 0.30.1); eine Website mit Häufigen
Fragen folgt mit Version 1.0.

## Funktionen

**Dein Haus in 3D**

- Haus im Assistenten in drei Schritten anlegen: Größe (oder LoD2), Haustyp mit Geschossen und Dach, auch als L-Form
  oder mit Anbau, Räume aus den Bereichen von Home Assistant; Fenster und Türen per Tippen auf die Wand. Ein Foto oder Grundriss lässt sich als Vorlage unterlegen.
- Garten mit Bäumen, Sträuchern, Koniferen und Hecken (rasten an Linien ein), dazu Pool, Whirlpool, Spielgeräte und
  mehr.
- Umgebung mit Nachbarhäusern, Straßen und Gelände, wo verfügbar aus amtlichen offenen Daten.
- Tageszeit, Jahreszeit mit Schneedecke, Nachthimmel und Wetter; jedes Datum und Wetter lässt sich ausprobieren.

**Live mit Home Assistant**

- Geräte aus Home Assistant mit Vorschlägen je Raum: Leuchten, Lichtstreifen und Lichterketten (auch um einen Baum
  gewickelt), Rollläden, Garagen- und Hoftore, Fenster und Türen, Temperatur- und Feuchtefühler.
- Freigegebene Leuchten per Klick direkt im Haus schalten.
- Werte erscheinen unter dem Zeiger oder dauerhaft im Feld „Werte“.
- **Ebenen** hebt Geschosse und Dach ab und zeigt alle Grundrisse mit Raumnamen.
- **Wärmebild** färbt die Räume nach den Temperaturen der Raumfühler.
- **Energie** zeigt Sonne, Netz, Speicher, Haus und Auto aus den Energie-Einstellungen von Home Assistant.
- Wetter aus Home Assistant, Regen nach einem Regenradar-Sensor.

**Für die ganze Familie**

- Keine eigene Anmeldung: Wer in Home Assistant angemeldet ist, ist es auch hier. Administratoren verwalten das Haus,
  alle anderen dürfen schalten oder nur ansehen (einstellbar).
- Im Dashboard: als Knopf oder als Karte „Webseite“ nur mit dem Haus, mit frei wählbarer Startansicht.
- Wandtablets (z. B. Fully Kiosk Browser) bekommen einen eigenen Zugang nur zum Ansehen, mit Geräteschlüssel.
- Jede Änderung steht im Verlauf und lässt sich vergleichen und wiederherstellen.
- Oberfläche auf Deutsch und Englisch, hell und dunkel.
- Alles bleibt bei dir zu Hause: keine Cloud, kein Konto, kein Tracking.

## Bilder

| | |
|---|---|
| ![Garten in der Abendsonne](bilder/de/ansicht-garten.jpg) | ![Wintertag mit Schnee](bilder/de/ansicht-winter.jpg) |
| Garten in der Abendsonne | Wintertag mit Schnee |
| ![Winterabend mit Licht](bilder/de/ansicht-nacht.jpg) | ![Ebenen mit Raumnamen](bilder/de/ebenen.jpg) |
| Winterabend mit Licht | Ebenen mit Raumnamen |
| ![Wärmebild der Räume](bilder/de/waermebild.jpg) | ![Energiefluss](bilder/de/energie.jpg) |
| Wärmebild der Räume | Energiefluss |
| ![Haus bearbeiten: Objekt nach Name, Raum oder Entität finden](bilder/de/haus.jpg) | ![Gartenplan mit Suche](bilder/de/garten.jpg) |
| Haus bearbeiten mit Grundriss | Gartenplan |

Alle Bilder zeigen das Musterhaus mit erfundenen Werten.

## Installieren

[![Repository zu Home Assistant hinzufügen](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FWeitenbummler%2F3dtwinhomat-ha)

Oder von Hand:

1. **Einstellungen → Apps → App-Store → ⋮ → Repositories**
2. `https://github.com/Weitenbummler/3dtwinhomat-ha` eintragen
3. **3DTwinHOMat** öffnen, **Installieren**, dann **Starten** und „In Seitenleiste anzeigen“.

Home Assistant baut das Image auf deinem Gerät (aarch64 oder amd64) und lädt dazu das Programmpaket
`3DTwinHOMat-<version>-server.tar` aus dem Release dieses Repositorys. Updates erscheinen in Home Assistant wie bei
jeder anderen App; mit „Automatisch aktualisieren“ installiert Home Assistant sie selbst.

**Voraussetzungen:** Home Assistant OS oder Supervised auf aarch64 oder amd64 und ein Browser mit WebGL (jeder
aktuelle Browser auf Rechner, Tablet oder Telefon).

Die ausführliche Anleitung – erste Schritte, Optionen, Rollen, Dashboard, Wandtablets, Sicherung und bekannte Grenzen
– steht in der [Dokumentation](3dtwinhomat/DOCS.de.md). Änderungen: [CHANGELOG.md](3dtwinhomat/CHANGELOG.md).

### Ohne Home Assistant OS (docker compose)

```bash
git clone https://github.com/Weitenbummler/3dtwinhomat-ha.git
cd 3dtwinhomat-ha
echo "DREIDTWINHOMAT_HA_TOKEN=<langlebiges Zugriffstoken>" > .env
docker compose up -d --build
```

Dann `http://localhost:8090` öffnen und den ersten Verwalter anlegen. `DREIDTWINHOMAT_HA_ADRESSE` zeigt auf Home
Assistant (Standard `http://localhost:8123`).

### Haus mit KI beschreiben

Mit einer KI, die Bilder versteht, beschreibst du dein Haus aus Fotos und Plänen, Schritt für Schritt. Jedes Paket
enthält die Anleitung für dich, Auftrag und Regeln für die KI und ein gültiges Beispiel; die App prüft jedes Ergebnis.
Die Pakete gibt es auch in der App (Hilfe → „Haus mit KI beschreiben“).

Am einfachsten: Gib einer KI mit Internetzugang den Link zur Startdatei und schreib dazu „Lies diese Datei und arbeite
sie mit mir ab.“ – sie holt sich die Pakete selbst:
`https://raw.githubusercontent.com/Weitenbummler/3dtwinhomat-ha/main/ki/3dtwinhomat-ki-start-de.md`

| Stufe | Paket |
|---|---|
| Start (alle Stufen nacheinander) | [ki/3dtwinhomat-ki-start-de.md](ki/3dtwinhomat-ki-start-de.md) |
| 0 Vorbereitung | [ki/3dtwinhomat-ki-0-vorbereitung-de.md](ki/3dtwinhomat-ki-0-vorbereitung-de.md) |
| 1 Hülle | [ki/3dtwinhomat-ki-1-huelle-de.md](ki/3dtwinhomat-ki-1-huelle-de.md) |
| 2 Fenster, Türen, Tore | [ki/3dtwinhomat-ki-2-oeffnungen-de.md](ki/3dtwinhomat-ki-2-oeffnungen-de.md) |
| 3 Anbauten und Nebengebäude | [ki/3dtwinhomat-ki-3-anbauten-de.md](ki/3dtwinhomat-ki-3-anbauten-de.md) |
| 4 Räume | [ki/3dtwinhomat-ki-4-raeume-de.md](ki/3dtwinhomat-ki-4-raeume-de.md) |
| 5 Garten | [ki/3dtwinhomat-ki-5-garten-de.md](ki/3dtwinhomat-ki-5-garten-de.md) |

## Datenschutz

3DTwinHOMat läuft vollständig in deinem Home Assistant und verbindet sich nur mit ihm. Es sendet keine Daten an
T3SCH.digital oder an Dritte und enthält kein Tracking. Beim Installieren und bei Updates lädt Home Assistant das
Programmpaket von GitHub; dafür gelten die Datenschutzbestimmungen von GitHub.

## Hilfe und Fehler melden

Fehler gefunden oder eine Idee? Bitte ein [Issue](https://github.com/Weitenbummler/3dtwinhomat-ha/issues) anlegen – auf Deutsch oder
Englisch. Bitte die Version von 3DTwinHOMat und Home Assistant, den Browser und bei Fehlern das Protokoll der App
angeben (**Einstellungen → Apps → 3DTwinHOMat → Protokoll**). Bitte nie Zugriffstokens, Geräteadressen mit `geraet=`
oder andere Geheimnisse einstellen.

## Lizenz

3DTwinHOMat ist für die private Nutzung kostenlos. Alle Rechte vorbehalten: Du darfst es installieren und nutzen,
aber nicht weitergeben oder verändern. Einzelheiten: [LICENSE.md](LICENSE.md). Fremdkomponenten und ihre Lizenzen:
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

„3DTwinHOMat“ und sein Symbol sind Marken von T3SCH.digital. Home Assistant ist eine Marke ihres Inhabers;
3DTwinHOMat ist ein eigenständiges Produkt und steht in keiner Verbindung zum Projekt Home Assistant.

---

Dieses Repository wird bei jedem Release automatisch erzeugt; Änderungen hier gehen beim nächsten Release verloren.
This repository is generated automatically for every release.

Ein Produkt von T3SCH.digital, Inhaber Oliver&nbsp;Tesch. © 2026 Oliver Tesch · T3SCH.digital
