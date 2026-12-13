# 3DTwinHOMat – AI pack, step 5: Garden

<!-- Erzeugt aus kern/…/erfassung/Kipakete.kt und den Katalogen – nicht von Hand ändern. -->

With these packs you describe your house with an AI (for example a chat assistant that understands images) in
the format of 3DTwinHOMat – step by step, from photos and plans. Each step has a small goal; the app checks the
result before the next one starts.

| Step | You provide | Result |
|---|---|---|
| 0 Preparation | – | list of photos and one measurement to take |
| 1 Building shell | facade photos, one measured length | new profil.yaml: outline, storeys, roof, colours |
| 2 Windows, doors, gates | facade photos, profil.yaml | openings per outer wall |
| 3 Extensions and outbuildings | photos, profil.yaml | garage, carport, porch, garden shed |
| 4 Rooms | floor plan (photo or PDF), profil.yaml | rooms, inner walls, stairs |
| 5 Garden | aerial photo or garden photos, profil.yaml | garten.yaml: trees, hedges, equipment |

If official 3D building models (LoD2) exist for your house, the app's assistant gets the shell more precisely;
the AI then helps from step 2. The app assigns devices from Home Assistant itself.

The file format uses German field names. They are the YAML keys and must be written exactly as given; the field
descriptions in the section “Format” are in German as well – the AI can read them.

## For you: how it works

1. Give this file, the aerial photo or garden photos and the current YAML text of the house to the AI (app: area
   “House”, “YAML”). The AI needs it to know where the house is and how big it is.
2. The AI answers with a complete garten.yaml, its assumptions and open questions.
3. In the app: area “Garden” → “YAML”, replace the text. Give hints at the top to the AI until everything is
   right, then save.

## Task for the AI

From an aerial photo or garden photos, describe my garden as `garten.yaml` in the format `3dtwinhomat-garten/1`: trees
and shrubs (`pflanzen`), hedges (`hecken`) and equipment such as trampoline, swing or pool (`ausstattung`).

Approach: use the outline from my profil.yaml as the scale for the aerial photo. Coordinates as for the house: x
to the right (east if the north angle is 0), y down (south), in metres from the origin of the house. Plants are
not inside the house, extensions or outbuildings. Paths, terraces and fences belong to profil.yaml and are not
part of this step.

## Rules for the AI

1. Answer with exactly one YAML code block containing the **complete** garten.yaml.
   Then two short lists: **Assumptions** (what you estimated, with the reason) and **Open questions**.
2. Only fields from the section “Format”, keys written exactly as given (German, without umlauts). The app rejects
   unknown fields.
3. Lengths in metres, angles in degrees, decimal point. Colours as `"#rrggbb"` in quotes. Names as
   `{de: …, en: …}`; German (`de`) is required where the field is required.
4. No comments in the YAML: the app rewrites the file when saving and drops them. Assumptions go into the list
   after the code block.
5. Do not invent anything. Leave out optional fields (Kann) you cannot see or derive. If you lack information for
   a required field (Muss), ask me before guessing.
6. Identifiers: only a–z, 0–9 and `_`, unique, meaningful (e.g. `eg_wohnen_fenster_1`). Never change existing
   identifiers or values unless I ask – smart home assignments depend on them.
7. Do not add an address or location yourself; the app takes the location from Home Assistant. If the file already
   contains `standort`, keep it unchanged.
8. Coordinates in metres as `[x, y]`: x to the right, y down, like a plan with north up; origin at a corner of the
   house. Outlines go once around the area.
9. If I give you hints from the app, correct only the places named and output the complete file again.

## Format

File `garten.yaml`, format `3dtwinhomat-garten/1`. **Muss** = required, **Kann** = optional. Descriptions in German.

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

## Example

A valid garten.yaml for the sample house from step 1:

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
