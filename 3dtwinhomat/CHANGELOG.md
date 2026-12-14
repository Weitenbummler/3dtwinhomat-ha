# Änderungen

## 0.30.1

- Die Seitenwände eines Vorbaus mit Pultdach scheinen nicht mehr als Linie durch das Dach.
- Der umlaufende Sockel läuft auch unter Brüstung und gemauerter Stütze; das Pflaster davor scheint nicht mehr durch.

## 0.30.0

- Alle gängigen Dachformen: Sattel-, Walm-, Krüppelwalm-, Zelt-, Pult-, Mansard- und Flachdach; Dachfenster und
  Solarmodule auf jeder geneigten Fläche.
- Anbauten mit Sattel-, Walm- oder Zeltdach; ein Satteldach läuft mit einer Kehle in das Hauptdach, so auch die L-Form.
- LoD2 übernimmt die Dachform; neue Haustypen „Bungalow mit Walmdach“ und „Stadtvilla mit Walmdach“.

## 0.29.0

- Neues Haus in drei Schritten: Größe (oder LoD2-Kachel), Haustyp, Räume. Sechs Haustypen von Bungalow bis
  Mehrfamilienhaus legen Geschosse und Dach fest; auch als L-Form oder mit Anbau.
- „Übliche Räume anlegen“ je Haustyp; Fenster, Türen und Umgebung bleiben als freiwillige Zusätze.
- Geschlossene Anbauten (Windfang, Garage) sind innen verputzt statt mit der Fassade des Hauses; eine Tür der
  Hauswand dorthin ist eine weiße Innentür.

## 0.28.0

- Objekte finden: Suche nach Name, Raum oder Entität in „Haus“ und „Garten“, „Springe zu …“ je Abschnitt, lange
  Listen zugeklappt.
- Raum, Fenster, Tür oder Leuchte im Grundriss antippen öffnet die Einstellungen; in der Ansicht „„…“ bearbeiten“.

## 0.27.0

- Fenster und Türen mit zwei Flügeln (`fluegel: 2`) und Anschlag links oder rechts. Offen stehen sie 45° nach innen,
  bei zwei Flügeln jeder für sich (`offen_links`, `offen_rechts`), ohne Spalt an der Zarge.
- Dachfenster sind durchsichtig und klappen offen unten nach außen auf.

## 0.26.0

- Kamerafahrten: „Mehr“ → „Fahrten“ (Taste F) spielt gespeicherte Fahrten ab; Verwalter merken den aktuellen Blick
  mit „Blick merken“. Aus einem Dashboard lassen sich Fahrten per Nachricht starten.
- Bild speichern: „Mehr“ → „Bild speichern“ (Taste B, Umschalt+B doppelte Größe) legt die 3D-Ansicht als PNG auf dem
  Gerät ab.
- Schaltknöpfe: „Mehr“ → „Schalter zeigen“ (Taste S) legt Knöpfe auf Leuchten, Steckdosen, Schalter und Tore, die in
  der Zuordnung mit `bedienung` freigegeben sind. Tore und Taster nur für Verwalter und mit Rückfrage.

## 0.25.1

- Haus mit KI beschreiben: Startdatei – einer KI mit Internetzugang genügt ihr Link und „Lies diese Datei und arbeite sie
  mit mir ab.“; sie lädt die Pakete der Stufen selbst und arbeitet sie nacheinander mit Ihnen ab.

## 0.25.0

- Haus mit KI beschreiben: In der Hilfe gibt es sechs Pakete (Vorbereitung, Hülle aus Fotos und einem Maß, Fenster und
  Türen, Anbauten, Räume, Garten), mit denen eine KI das Haus Schritt für Schritt im Format der App beschreibt; die App
  prüft jedes Ergebnis.
- Zeitleiste: „Weihnachtsbeleuchtung ausblenden“ blendet Lichterketten mit der Eigenschaft „sichtbar“ ganz aus, etwa
  für einen Sommertag mit verstellter Zeit.

## 0.24.1

- Unten im Fächer „Mehr“ steht die laufende Version. Nach einem Update erscheint in offenen Fenstern „Neue Version …
  installiert“ mit „Neu laden“; Wandtablets laden selbst neu. Der Browser nimmt Seite und Programmdatei nicht mehr
  ungeprüft aus seinem Zwischenspeicher. Bäume der Umgebung sind im Winter sofort kahl. Änderungen im Einzelnen:
  CHANGELOG von 3DTwinHOMat 0.24.1.

## 0.24.0

- Tor und Rollläden zurücksetzen (Ansicht, „Mehr“, Taste N, Bediener und
  Verwalter) – die Anzeige zeigt auf allen Geräten Tore zu und Rollläden offen, an Home Assistant geht nichts; die
  nächste neuere Meldung gilt wieder. Die Stellung eines Tors, das nur seine Fahrt meldet, leitet der Server ab und
  merkt sie sich. Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.24.0.

## 0.23.0

- Gesamtsicherung (Bereich „Benutzer“, nur Verwalter) – alle Daten als
  eine ZIP-Datei herunterladen und in einer anderen App oder auf einem anderen Rechner einspielen, mit Prüfung,
  Vorschau, Rückfrage und Neustart; der bisherige Stand bleibt unter `/data/.gesamtsicherung-vorher/`. Paket ohne
  Quelltext-Karte. Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.23.0.

## 0.22.0

- Geräte aus Home Assistant (Reiter „Smart Home“, nur Verwalter) mit
  Vorschlägen je Raum, Bereich je Raum, „Zeigen“ und „Ausgewählte übernehmen“; Energie aus den Energie-Einstellungen
  von Home Assistant; Leuchten verschieben (Taste L); lesbare Namen für Leuchten und Nebengebäude ohne eigenen Namen.
  Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.22.0.

## 0.21.0

- Wärmebild der Räume aus den Raumfühlern (Schätzung aus Nachbarräumen,
  Nebengebäude, Außentemperatur, Legende, Knopf „Wärmebild“ und Taste T), Werte unter dem Zeiger im Feld am Rand mit
  Linie, keine Werte ohne Inhalt, einheitliche Temperaturen, Raumnamen frei von Wänden.
  Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.21.0.

## 0.20.0

- Gartenausstattung mit 17 Arten (Pool, Trampolin, Schaukel, Carport,
  Waldschänke, Spielhaus auf Stelzen, Stelzenhaus mit Veranda u. a.), Pool aus dem Hausprofil im Garten.
  Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.20.0.

## 0.19.0

- Hecken (sommergrün und immergrün) mit Länge, Breite und Höhe, die an
  Grenze, Zaun, Hauswand, Fläche oder anderer Hecke einrasten; Konifere als Säule, Kegel oder Polster.
  Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.19.0.

## 0.18.1

- Bäume und Sträucher ohne Durchscheinen, Sträucher im Winter kahl.
  Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.18.1.

## 0.18.0

- Assistent „Eigenes Haus“ in
  sechs Schritten mit Räumen aus den Bereichen von Home Assistant, Fenstern und Türen per Tippen, Umgebung aus
  amtlichen Daten (LoD2, DGM, ALKIS) direkt in der App, Vorlagenbild zum Nachzeichnen, Haus löschen mit Papierkorb im
  Verlauf. Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.18.0.

## 0.17.0

- Eigenes Haus per
  Assistent oder LoD2, Haus-ZIP (auch zum Ersetzen), schwebende Bedienung, Lichterketten an Dach und Zaun,
  Baufortschritt auf langsamen Geräten, Wandtablet über die Karte im Dashboard (Port 8099, Geräteschlüssel), Zeile
  „Blick“ der Diagnose als Startansicht. Änderungen im Einzelnen: CHANGELOG von 3DTwinHOMat 0.17.0.

## 0.15.0

- Erste Fassung als App für Home Assistant: Oberfläche in der Seitenleiste (Ingress),
  Anmeldung über Home Assistant, Verbindung über den Supervisor, Daten im Backup.
