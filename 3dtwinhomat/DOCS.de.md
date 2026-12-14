# 3DTwinHOMat

Dein Haus in 3D – mit Licht, Fenstern, Toren, Temperaturen und Energie aus Home Assistant.

[English documentation](https://github.com/Weitenbummler/3dtwinhomat-ha/blob/main/3dtwinhomat/DOCS.md)

## Installieren

1. Unter **Einstellungen → Apps → App-Store → ⋮ → Repositories** das Repository
   `https://github.com/Weitenbummler/3dtwinhomat-ha` eintragen (oder den Knopf in der
   [README](https://github.com/Weitenbummler/3dtwinhomat-ha#deutsch) nehmen).
2. **3DTwinHOMat** öffnen, **Installieren**. Home Assistant baut das Image auf dem Gerät; das dauert einige Minuten.
3. **Starten** und „In Seitenleiste anzeigen“ einschalten. In der Seitenleiste erscheint **3D-Haus**.

Voraussetzungen: Home Assistant OS oder Supervised auf aarch64 oder amd64 und ein Browser mit WebGL.

## Erste Schritte

1. **3D-Haus** öffnen. Beim ersten Start legt die App das **Musterhaus** an. Es läuft mit Vorführwerten und kennt
   schon die Verbindung `ha` zu diesem Home Assistant – ein Zugriffstoken ist nicht nötig.
2. Unter **Haus** mit dem Assistenten das eigene Haus anlegen (Größe, Haustyp mit Geschossen und Dach, Räume aus den
   Bereichen von Home Assistant, dazu Fenster und Türen) oder eine Hausdatei hochladen. Ein Foto oder Grundriss lässt sich als Vorlage
   unterlegen.
3. Unter **Smart Home** „Geräte aus Home Assistant“ öffnen: Die App schlägt Geräte je Raum vor. Vorschläge übernehmen
   oder Entitäten von Hand zuordnen (Quelle `ha`).
4. Unter **Garten** Bäume, Hecken und Gartenausstattung hinzufügen.
5. Zurück in **Ansicht**: **Energie**, **Ebenen**, **Wärmebild** und **Mehr** (Ansichten, Rundfahrt, Werte)
   ausprobieren. Die Seite **Hilfe** in der App erklärt jeden Bereich.

Eine eigene Anmeldung gibt es nicht: Wer in Home Assistant angemeldet ist, ist es auch hier.

## Konfiguration

```yaml
andere_benutzer: bediener
```

### Option: `andere_benutzer`

Rolle aller Benutzer von Home Assistant, die keine Administratoren sind:

- `bediener` (Standard): dürfen das Haus ansehen und Leuchten schalten, die im Haus zum Schalten freigegeben sind.
- `betrachter`: dürfen nur ansehen.

Administratoren und der Eigentümer von Home Assistant verwalten das Haus immer (Haus und Garten bearbeiten, Benutzer,
Einstellungen).

### Netzwerk: Port `8099/tcp`

Direkter Zugang für Wandtablets mit Geräteschlüssel (siehe unten). Leer heißt aus, das ist der Standard. Ohne
Geräteschlüssel kommt über diesen Port niemand herein.

## Rollen

| Benutzer in Home Assistant | Rolle in 3DTwinHOMat |
|---|---|
| Administrator oder Eigentümer | Verwalter (Haus bearbeiten, Benutzer, Einstellungen) |
| alle anderen | wie in `andere_benutzer` eingestellt: Bediener (schalten) oder Betrachter (nur ansehen) |

Schalten geht nur bei Leuchten, die im Haus dafür freigegeben sind. Ports, Ordner und Netz regelt Home Assistant;
diese Einstellungen bleiben in der App gesperrt.

## Das Haus im Dashboard

**Knopf (klappt immer):** Dashboard bearbeiten → *Karte hinzufügen* → **Schaltfläche**, beim Tippen *Navigieren*, als
Pfad den Pfad aus der Adresszeile, während **3D-Haus** offen ist:

```yaml
type: button
name: 3D-Haus
icon: mdi:home-city-outline
tap_action:
  action: navigate
  navigation_path: /app/<kennung>_3dtwinhomat
```

**Karte „Webseite“ (nur das Haus):** Die Adresse zeigt die App unter **Hilfe → Im Dashboard von Home Assistant**
(`/api/hassio_ingress/<kennung>/einbettung`). Für eine eigene Ansicht den Ansichtstyp **Panel (eine Karte)** nehmen.

```yaml
type: iframe
url: /api/hassio_ingress/<kennung>/einbettung?profil=mein_haus
aspect_ratio: 75%
```

Zusätze zur Adresse: `profil=<kennung>` wählt das Haus, `energie=1` öffnet das Feld Energie, `knoepfe=0` blendet die
Knöpfe aus, `blick=x,y,h,zx,zy,zh` legt die Startansicht fest (Kamera und Blickziel in Metern; die Zeile „Blick“ der
Diagnose, Taste D, zeigt die aktuellen Werte).

## Wandtablets (z. B. Fully Kiosk Browser)

Das Dashboard bleibt, wie es ist; nur die Karte mit dem Haus lädt direkt über einen Port der App.

1. **Einstellungen → Apps → 3DTwinHOMat → Konfiguration → Netzwerk:** beim „Direkten Zugang für Wandtablets“ `8099`
   eintragen, speichern, App neu starten.
2. In der App **Benutzer → Geräte** öffnen, einen Namen eingeben (z. B. `wandtablet`), das Haus wählen, **Gerät
   anlegen**. Die Adresse `http://<home-assistant>:8099/einbettung?profil=<haus>&geraet=…` erscheint **nur einmal**:
   sofort kopieren und wie ein Passwort behandeln.
3. Dashboard bearbeiten → *Karte hinzufügen* → **Webseite** mit dieser Adresse.

Das Tablet zeigt nur sein Haus und ändert nichts. Ein Gerät lässt sich jederzeit unter **Benutzer → Geräte**
entfernen.

## Daten, Sicherung und Updates

Häuser, Einstellungen und Datenbank liegen im Datenordner der App und sind Teil jeder Sicherung von Home Assistant.
Neue Versionen erscheinen als Update der App. Mit „Automatisch aktualisieren“ installiert Home Assistant sie selbst,
frühestens einen Tag nach dem Erscheinen und vorher mit Sicherung.

## Bekannte Grenzen

- Die Karte „Webseite“ klappt nur, solange der Browser eine Ingress-Sitzung von Home Assistant hat. Sie entsteht beim
  Öffnen der App über die Seitenleiste und verfällt nach einer Weile; dann zeigt die Karte „401: Unauthorized“.
  Einmal **3D-Haus** öffnen oder den Knopf nehmen.
- Benutzer ohne Administratorrechte lässt Home Assistant über die Seitenleiste nicht immer in die App („nicht
  erreichbar (Unauthorized)“). Für Wandtablets den direkten Zugang oben nehmen.
- Die 3D-Ansicht braucht WebGL. Auf langsamen Geräten mit Taste Q eine niedrigere Qualität wählen.
- Die Oberfläche gibt es auf Deutsch und Englisch.
- 3DTwinHOMat ist noch in der Entwicklung; das Format der Hausdatei kann sich bis Version 1.0 noch ändern (mit
  automatischer Umstellung).

## Hilfe und Fehler melden

Bitte ein Issue auf [GitHub](https://github.com/Weitenbummler/3dtwinhomat-ha/issues) anlegen, auf Deutsch oder
Englisch, mit den Versionen von 3DTwinHOMat und Home Assistant, dem Browser und dem Protokoll der App. Nie
Zugriffstokens oder Geräteadressen einstellen.

## Lizenz

Für die private Nutzung kostenlos, alle Rechte vorbehalten; Einzelheiten in
[LICENSE.md](https://github.com/Weitenbummler/3dtwinhomat-ha/blob/main/LICENSE.md). Fremdkomponenten:
[THIRD-PARTY-NOTICES.md](https://github.com/Weitenbummler/3dtwinhomat-ha/blob/main/THIRD-PARTY-NOTICES.md).

---

Ein Produkt von T3SCH.digital, Inhaber Oliver&nbsp;Tesch. © 2026 Oliver Tesch · T3SCH.digital
