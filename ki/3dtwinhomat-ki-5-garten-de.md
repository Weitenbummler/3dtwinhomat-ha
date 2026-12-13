# 3DTwinHOMat – KI-Paket, Stufe 5: Garten

<!-- Erzeugt aus kern/…/erfassung/Kipakete.kt und den Katalogen – nicht von Hand ändern. -->

Mit diesen Paketen beschreiben Sie Ihr Haus mit einer KI (z. B. einem Chat-Assistenten, der Bilder versteht) im
Format von 3DTwinHOMat – Schritt für Schritt, aus Fotos und Plänen. Jede Stufe hat ein kleines Ziel; die App prüft
das Ergebnis, bevor die nächste beginnt.

| Stufe | Sie geben | Ergebnis |
|---|---|---|
| 0 Vorbereitung | – | Liste der Fotos und ein Maß zum Messen |
| 1 Hülle | Fassadenfotos, ein gemessenes Maß | neue profil.yaml: Umriss, Geschosse, Dach, Farben |
| 2 Fenster, Türen, Tore | Fassadenfotos, profil.yaml | Öffnungen je Außenwand |
| 3 Anbauten und Nebengebäude | Fotos, profil.yaml | Garage, Carport, Vorbau, Gartenhaus |
| 4 Räume | Grundriss (Foto oder PDF), profil.yaml | Räume, Innenwände, Treppen |
| 5 Garten | Luftbild oder Gartenfotos, profil.yaml | garten.yaml: Bäume, Hecken, Ausstattung |

Gibt es für Ihr Haus amtliche 3D-Gebäudemodelle (LoD2, in Deutschland bei den Vermessungsämtern), holt der
Assistent der App die Hülle genauer; die KI hilft dann ab Stufe 2. Geräte aus Home Assistant ordnet die App selbst
zu (Bereich „Haus“, Geräte aus Home Assistant).

## Für Sie: so geht es

1. Diese Datei, das Luftbild oder die Gartenfotos und den aktuellen YAML-Text des Hauses an die KI geben (App:
   Bereich „Haus“, „YAML“). Die KI braucht ihn, um Lage und Maße des Hauses zu kennen.
2. Die KI antwortet mit einer vollständigen garten.yaml, ihren Annahmen und offenen Fragen.
3. In der App: Bereich „Garten“ → „YAML“, den Text ersetzen. Hinweise oben an die KI geben, bis alles stimmt,
   dann speichern.

## Auftrag an die KI

Beschreibe aus Luftbild oder Gartenfotos meinen Garten als `garten.yaml` im Format `3dtwinhomat-garten/1`: Bäume und
Sträucher (`pflanzen`), Hecken (`hecken`) und Ausstattung wie Trampolin, Schaukel oder Pool (`ausstattung`).

Vorgehen: Nutze den Umriss aus meiner profil.yaml als Maßstab für das Luftbild. Koordinaten wie im Haus: x nach
rechts (Osten, wenn der Nordwinkel 0 ist), y nach unten (Süden), in Metern vom Nullpunkt des Hauses. Pflanzen
stehen nicht im Haus, in Anbauten oder Nebengebäuden. Wege, Terrassen und Zäune gehören in die profil.yaml und
sind nicht Teil dieser Stufe.

## Regeln für die KI

1. Antworte mit genau einem YAML-Codeblock mit der **vollständigen** garten.yaml.
   Danach zwei kurze Listen: **Annahmen** (was du geschätzt hast, mit Grund) und **Offene Fragen**.
2. Nur Felder aus dem Abschnitt „Format“, Schlüssel genau so geschrieben (deutsch, ohne Umlaute). Unbekannte
   Felder lehnt die App ab.
3. Maße in Metern, Winkel in Grad, Dezimalpunkt statt Komma. Farben als `"#rrggbb"` in Anführungszeichen.
4. Keine Kommentare im YAML: Die App schreibt die Datei beim Speichern neu und verwirft sie. Annahmen gehören in
   die Liste nach dem Codeblock.
5. Nichts erfinden. Was du nicht erkennen oder ableiten kannst, lässt du bei Kann-Feldern weg. Fehlt dir für ein
   Muss-Feld eine Angabe, frag mich, bevor du rätst.
6. Kennungen: nur a–z, 0–9 und `_`, eindeutig, sprechend (z. B. `eg_wohnen_fenster_1`). Vorhandene Kennungen und
   Angaben nie ändern, außer ich bitte darum – an ihnen hängen Zuordnungen zum Smart Home.
7. Gib selbst keine Adresse und keinen Standort an; die App übernimmt die Lage aus Home Assistant. Steht schon ein
   `standort` in der Datei, bleibt er unverändert.
8. Koordinaten in Metern als `[x, y]`: x nach rechts, y nach unten, wie auf einem Plan mit Norden oben; Nullpunkt
   an einer Hausecke. Umrisse gehen einmal um die Fläche herum.
9. Wenn ich dir Hinweise der App gebe, korrigiere nur die genannten Stellen und gib die vollständige Datei erneut aus.

## Format

Datei `garten.yaml`, Format `3dtwinhomat-garten/1`. **Muss** = Pflichtfeld, **Kann** = freiwillig.

### Datei

Angaben zur Datei selbst.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `format` | Muss | Auswahl: `3dtwinhomat-garten/1` (3dtwinhomat-garten/1) | Kennung des Dateiformats. Steht in jeder Gartendatei an erster Stelle. · Beispiel: `3dtwinhomat-garten/1` |

### Pflanzen

Bäume und Sträucher mit Lage, Höhe und Krone. Koordinaten wie im Gebäudeprofil (x, y in Metern vom Nullpunkt des Hauses). Kleinere Beete und Rasen gehören als Flächen ins Gebäudeprofil.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `pflanzen` | Kann | Liste von „Pflanze“ (bis 500) | Alle Pflanzen des Gartens. |
| `pflanzen[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für die Pflanze, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `linde_vorn` |
| `pflanzen[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint die Pflanze in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Linde am Zaun}` |
| `pflanzen[].art` | Muss | Auswahl: `laubbaum` (Laubbaum), `obstbaum` (Obstbaum), `nadelbaum` (Nadelbaum), `strauch` (Strauch), `konifere` (Konifere (immergrün)) | Grobe Form; bestimmt Krone und Farbe. · Beispiel: `laubbaum` |
| `pflanzen[].x` | Muss | Zahl in m, -2000 bis 2000 | Lage im Grundriss in Metern (x wie bei der Hülle). · Beispiel: `-4` |
| `pflanzen[].y` | Muss | Zahl in m, -2000 bis 2000 | Lage im Grundriss in Metern (y wie bei der Hülle). · Beispiel: `12` |
| `pflanzen[].hoehe` | Muss | Zahl in m, 0.3 bis 60 | Gesamthöhe vom Boden bis zur Spitze, geschätzt. · Beispiel: `8` |
| `pflanzen[].krone` | Muss | Zahl in m, 0.3 bis 40 | Breite der Krone, geschätzt. · Beispiel: `5` |
| `pflanzen[].laub` | Kann | Farbe `"#rrggbb"` | Farbe des Laubs (z. B. rotlaubig) als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#7a3b3b` |
| `pflanzen[].kronenansatz` | Kann | Zahl in m, 0 bis 50 | Höhe, in der die Krone beginnt (unterste Äste); ohne Angabe nach der üblichen Wuchsform. · Beispiel: `5` |

### Hecken

Gerade Hecken mit Anfang, Richtung, Länge, Breite und Höhe. Für eine Ecke zwei Hecken aneinandersetzen.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `hecken` | Kann | Liste von „Hecke“ (bis 200) | Alle Hecken des Gartens. |
| `hecken[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für die Hecke, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `hecke_nord` |
| `hecken[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint die Hecke in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Hecke am Nachbarn}` |
| `hecken[].art` | Muss | Auswahl: `hecke` (Hecke, sommergrün), `hecke_immergruen` (Hecke, immergrün) | Sommergrün (Hainbuche, Liguster: im Winter braun) oder immergrün (Kirschlorbeer, Eibe, Thuja). · Beispiel: `hecke` |
| `hecken[].x` | Muss | Zahl in m, -2000 bis 2000 | Anfang der Hecke auf ihrer Mittellinie, in Metern (x wie bei der Hülle). · Beispiel: `-6` |
| `hecken[].y` | Muss | Zahl in m, -2000 bis 2000 | Anfang der Hecke auf ihrer Mittellinie, in Metern (y wie bei der Hülle). · Beispiel: `-8` |
| `hecken[].richtung` | Kann | Zahl in °, -360 bis 360 | Winkel gegen die x-Achse in Grad: 0 = entlang x, 90 = entlang y. · Standard: 0 · Beispiel: `0` |
| `hecken[].laenge` | Muss | Zahl in m, 0.3 bis 300 | Länge der Hecke vom Anfang bis zum Ende. · Beispiel: `23` |
| `hecken[].breite` | Kann | Zahl in m, 0.2 bis 5 | Breite der geschnittenen Hecke. · Standard: 0.7 · Beispiel: `0.7` |
| `hecken[].hoehe` | Kann | Zahl in m, 0.3 bis 8 | Höhe über dem Gelände. · Standard: 1.8 · Beispiel: `1.8` |
| `hecken[].laub` | Kann | Farbe `"#rrggbb"` | Farbe des Laubs im Sommer als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#3f5f2f` |

### Ausstattung

Pool, Whirlpool, Trampolin, Schaukel, Spielhaus, Carport und anderes mit Mitte, Richtung und Maßen. Fehlt die Liste, gelten Pool und Ausstattung des Gebäudeprofils.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `ausstattung` | Kann | Liste von „Stück“ (bis 200) | Alle Ausstattungsstücke des Gartens. |
| `ausstattung[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für das Stück, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `trampolin` |
| `ausstattung[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint das Stück in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Trampolin}` |
| `ausstattung[].art` | Muss | Auswahl: `pool` (Pool), `whirlpool` (Whirlpool), `trampolin` (Trampolin), `schaukel` (Schaukel), `spielhaus` (Spielhaus), `stelzenhaus` (Stelzenhaus mit Veranda), `sandkasten` (Sandkasten), `rutsche` (Rutsche), `carport` (Carport), `geraetehaus` (Gerätehaus), `gewaechshaus` (Gewächshaus), `sitzgruppe` (Sitzgruppe), `waldschaenke` (Waldschänke), `sonnenschirm` (Sonnenschirm), `hochbeet` (Hochbeet), `waeschespinne` (Wäschespinne), `muelltonnenbox` (Mülltonnenbox) | Was dort steht; bestimmt Aussehen und übliche Maße. · Beispiel: `trampolin` |
| `ausstattung[].x` | Muss | Zahl in m, -2000 bis 2000 | Mitte des Stücks in Metern (x wie bei der Hülle). · Beispiel: `14` |
| `ausstattung[].y` | Muss | Zahl in m, -2000 bis 2000 | Mitte des Stücks in Metern (y wie bei der Hülle). · Beispiel: `12` |
| `ausstattung[].richtung` | Kann | Zahl in °, -360 bis 360 | Drehung um die Mitte in Grad gegen die x-Achse: 0 = Länge entlang x, 90 = entlang y. · Standard: 0 · Beispiel: `0` |
| `ausstattung[].laenge` | Kann | Zahl in m, 0.2 bis 50 | Länge entlang der Richtung; bei runden Stücken der Durchmesser. Fehlt sie, gilt das übliche Maß der Art. · Beispiel: `3.66` |
| `ausstattung[].breite` | Kann | Zahl in m, 0.2 bis 50 | Breite quer zur Richtung. Fehlt sie, gilt das übliche Maß der Art. · Beispiel: `1.8` |
| `ausstattung[].hoehe` | Kann | Zahl in m, 0 bis 10 | Höhe über dem Gelände; beim Pool die Höhe des Beckenrands (0 = eingelassen). Fehlt sie, gilt das übliche Maß der Art. · Beispiel: `2.6` |
| `ausstattung[].form` | Kann | Auswahl: `rund` (rund), `eckig` (eckig) | Nur Pool und Whirlpool: Grundform. · Beispiel: `eckig` |
| `ausstattung[].abgedeckt` | Kann | ja/nein (`true`/`false`) | Nur Pool und Whirlpool: meist mit einer Abdeckung geschlossen. · Standard: false · Beispiel: `false` |
| `ausstattung[].dach` | Kann | ja/nein (`true`/`false`) | Nur Waldschänke: mit Satteldach auf vier Pfosten. · Standard: false · Beispiel: `false` |
| `ausstattung[].stelzen` | Kann | Zahl in m, 0 bis 3 | Spielhaus und Stelzenhaus: Höhe des Bodens über dem Gelände; beim Spielhaus 0 = am Boden. Auf Stelzen kommt eine Leiter dazu. · Standard: 0 · Beispiel: `1.2` |
| `ausstattung[].rutsche` | Kann | ja/nein (`true`/`false`) | Spielhaus auf Stelzen: Rutsche an der Schmalseite gegenüber der Leiter; Stelzenhaus: seitlich an der Veranda. · Standard: false · Beispiel: `true` |
| `ausstattung[].farbe` | Kann | Farbe `"#rrggbb"` | Farbe der Hauptfläche (Holz, Dach, Stoff) als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#8a6a4a` |

## Beispiel

Eine gültige garten.yaml zum Beispielhaus aus Stufe 1:

```yaml
format: 3dtwinhomat-garten/1
pflanzen:
  - kennung: apfelbaum
    name: {de: Apfelbaum, en: Apple tree}
    art: obstbaum
    x: 4
    y: 15
    hoehe: 5
    krone: 4
  - kennung: fichte_ecke
    art: nadelbaum
    x: -4
    y: 18
    hoehe: 12
    krone: 4.5
hecken:
  - kennung: hecke_west
    art: hecke
    x: -6
    y: -2
    richtung: 90
    laenge: 22
    hoehe: 1.6
ausstattung:
  - kennung: trampolin
    art: trampolin
    x: 11
    y: 16
```

---
© 2026 Oliver Tesch · T3SCH.digital
