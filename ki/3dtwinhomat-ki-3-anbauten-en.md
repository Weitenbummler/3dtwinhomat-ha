# 3DTwinHOMat – AI pack, step 3: Extensions and outbuildings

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

1. Give this file, your documents and the current YAML text of the house to the AI (app: area “House”, choose the house, “YAML”, copy the whole text).
2. The AI asks if something is missing and answers with the complete profil.yaml, its assumptions and open
   questions.
3. Take the result into the app: area “House”, choose the house → “YAML”, replace the text.
4. The app checks at once. If hints appear at the top, give them to the AI word for word; it corrects the file.
5. When the preview on the right looks right, “Save all”. Every saved version is kept in the history.

## Task for the AI

Add the extensions (list `anbauten`: garage, carport, porch, canopy) and the free-standing outbuildings (list
`nebengebaeude`: garden shed) to my `profil.yaml`. Openings in extensions (garage door, front door in a porch) go
into the list `oeffnungen` with `anbau: <identifier>`; wall and distance then count along the outline of the
extension.

Approach: derive position and size from the photos and the outline of the house. An extension touches the house
but does not lie within its outline. Open extensions (carport, canopy) have `offen: true`.

## Rules for the AI

1. Answer with exactly one YAML code block containing the **complete** profil.yaml (everything so far unchanged plus the new part).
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

File `profil.yaml`, format `3dtwinhomat-profil/1`. **Muss** = required, **Kann** = optional (if missing, the default applies). Paths like `geschosse[].hoehe` mean the field `hoehe` in every entry of the list `geschosse`. Descriptions in German.

### Anbauten

Garage, Vorbau, Carport oder Windfang neben dem Hauptgebäude.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `anbauten` | Kann | Liste von „Anbau“ (bis 50) | Einfache Körper mit Flach-, Pult-, Sattel-, Walm- oder Zeltdach, auch offene Vordächer. |
| `anbauten[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für den Anbau, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `garage` |
| `anbauten[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint der Anbau in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Garage}` |
| `anbauten[].umriss` | Muss | Punkte `[[x, y], …]`, 3 bis 500 | Außenmaß des Anbaus. Koordinaten in Metern als Paar [x, y]: x nach rechts, y nach unten, wie auf einem Plan mit Norden oben (die wahre Nordrichtung stellt der Nordwinkel ein). Den Nullpunkt legen Sie selbst fest, am besten an eine Hausecke. Die Punkte gehen einmal um die Fläche herum; der letzte wird automatisch mit dem ersten verbunden. · Beispiel: `[[12, 0], [15, 0], [15, 6], [12, 6]]` |
| `anbauten[].hoehe` | Muss | Zahl in m, 0.5 bis 30 | Höhe der Wand über der Unterkante des Anbaus: beim Flachdach bis zur Attika, bei geneigten Dächern bis zur Traufe (niedrigste Stelle des Dachs). · Beispiel: `2.7` |
| `anbauten[].hoehenlage` | Kann | Zahl in m, -20 bis 50 | Höhe der Unterkante des Anbaus über der OKFF des untersten Geschosses (meist 0 oder leicht negativ). · Standard: 0 · Beispiel: `0` |
| `anbauten[].dach` | Kann | Gruppe | Ohne Angabe hat der Anbau ein Flachdach. |
| `anbauten[].dach.art` | Muss | Auswahl: `flach` (Flachdach), `pultdach` (Pultdach), `satteldach` (Satteldach), `walmdach` (Walmdach), `zeltdach` (Zeltdach) | Flachdach, Pultdach (Schleppdach, läuft ins Hauptdach über) oder ein eigenes Sattel-, Walm- oder Zeltdach. · Beispiel: `pultdach` |
| `anbauten[].dach.neigung` | Kann | Zahl in °, 3 bis 60 | Neigung in Grad. Ein Pultdach steigt von der Traufe an, bis es die Fläche des Hauptdachs trifft oder die Hauswand erreicht – so gehen beide Dächer ineinander über. Sattel-, Walm- und Zeltdach steigen von allen Traufen zum First oder zur Spitze. · Beispiel: `25` |
| `anbauten[].dach.abfall` | Kann | Auswahl: `oben` (oben (y klein)), `unten` (unten (y groß)), `links` (links (x klein)), `rechts` (rechts (x groß)) | Seite im Grundriss, zu der das Pultdach abfällt; meist die Seite, die vom Haus weg zeigt. · Beispiel: `unten` |
| `anbauten[].dach.ueberstand` | Kann | Zahl in m, 0 bis 2 | Überstand an der Traufe und an freien Seiten, waagerecht gemessen. Beim Pultdach gibt es an der Hauswand und an Nachbaranbauten keinen Überstand. · Standard: 0.2 · Beispiel: `0.2` |
| `anbauten[].dach.firstrichtung` | Kann | Auswahl: `x` (x (Ost–West)), `y` (y (Nord–Süd)) | Sattel- und Walmdach: Richtung des Firsts. Ohne Angabe läuft er entlang der längeren Seite. · Beispiel: `x` |
| `anbauten[].offen` | Kann | ja/nein (`true`/`false`) | Ja für ein Vordach oder einen Carport: nur Dach auf Stützen an den freien Ecken, ohne Wände. · Standard: false · Beispiel: `false` |
| `anbauten[].stuetze` | Kann | Gruppe | Art der Stützen an den freien Ecken eines offenen Anbaus. |
| `anbauten[].stuetze.art` | Kann | Auswahl: `stahl` (Stahl), `holz` (Holz), `gemauert` (gemauert) | Stahl oder Holz (schlank) oder gemauert und verputzt in der Fassadenfarbe. · Standard: stahl · Beispiel: `gemauert` |
| `anbauten[].stuetze.breite` | Kann | Zahl in m, 0.05 bis 1 | Seitenlänge des quadratischen Querschnitts. · Standard: 0.12 · Beispiel: `0.3` |
| `anbauten[].bruestungen` | Kann | Liste von „Brüstung“ (bis 20) | Niedrige gemauerte Wände an Kanten eines offenen Anbaus, z. B. vorn am Vordach über dem Hauseingang. |
| `anbauten[].bruestungen[].kante` | Muss | ganze Zahl, 1 bis 500 | Nummer der Kante des Anbau-Umrisses (1 = vom ersten zum zweiten Punkt). · Beispiel: `3` |
| `anbauten[].bruestungen[].hoehe` | Muss | Zahl in m, 0.1 bis 2 | Höhe der Brüstung über der Unterkante des Anbaus. · Beispiel: `0.6` |
| `anbauten[].bruestungen[].staerke` | Kann | Zahl in m, 0.05 bis 1 | Dicke der Brüstung (Mauerstärke mit Putz). · Standard: 0.24 · Beispiel: `0.24` |
| `anbauten[].bruestungen[].abstand` | Kann | Zahl in m, 0 bis 100 | Beginn ab dem Anfang der Kante. · Standard: 0 · Beispiel: `0` |
| `anbauten[].bruestungen[].breite` | Kann | Zahl in m, 0.1 bis 100 | Länge der Brüstung; ohne Angabe bis zum Ende der Kante. · Beispiel: `1.3` |

### Nebengebäude

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `nebengebaeude` | Kann | Liste von „Nebengebäude“ (bis 50) | Scheune, Gartenhaus, freistehende Garage. |
| `nebengebaeude[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für das Nebengebäude, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `scheune` |
| `nebengebaeude[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint das Nebengebäude in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Scheune}` |
| `nebengebaeude[].umriss` | Muss | Punkte `[[x, y], …]`, 3 bis 500 | Außenmaß. Koordinaten in Metern als Paar [x, y]: x nach rechts, y nach unten, wie auf einem Plan mit Norden oben (die wahre Nordrichtung stellt der Nordwinkel ein). Den Nullpunkt legen Sie selbst fest, am besten an eine Hausecke. Die Punkte gehen einmal um die Fläche herum; der letzte wird automatisch mit dem ersten verbunden. · Beispiel: `[[20, 0], [26, 0], [26, 4], [20, 4]]` |
| `nebengebaeude[].traufhoehe` | Muss | Zahl in m, 0.5 bis 30 | Höhe der Wand bis zum Dach über dem Gelände. · Beispiel: `2.6` |
| `nebengebaeude[].dachneigung` | Kann | Zahl in °, 0 bis 75 | Neigung des Satteldachs in Grad; 0 = Flachdach. · Standard: 0 · Beispiel: `30` |
| `nebengebaeude[].firstrichtung` | Kann | Auswahl: `x` (x – von links nach rechts), `y` (y – von oben nach unten) | In welche Richtung des Grundrisses der First läuft. · Standard: x · Beispiel: `x` |
| `nebengebaeude[].ueberstand` | Kann | Zahl in m, 0 bis 3 | Überstand an Traufe und Giebel, waagerecht gemessen. · Standard: 0.3 · Beispiel: `0.3` |
| `nebengebaeude[].fassade` | Kann | Farbe `"#rrggbb"` | Farbe der Wände als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#8a6a4a` |
| `nebengebaeude[].dach` | Kann | Farbe `"#rrggbb"` | Farbe der Dacheindeckung als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#5a3a30` |
| `nebengebaeude[].tore` | Kann | Liste von „Tor“ (bis 20) | Große Tore in den Wänden, z. B. das Scheunentor. |
| `nebengebaeude[].tore[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für das Tor, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `scheunentor` |
| `nebengebaeude[].tore[].wand` | Muss | ganze Zahl, 1 bis 500 | Nummer der Wand (1 = vom ersten zum zweiten Punkt des Umrisses). · Beispiel: `4` |
| `nebengebaeude[].tore[].abstand` | Muss | Zahl in m, 0 bis 200 | Vom Anfang der Wand bis zur Torkante. · Beispiel: `2.15` |
| `nebengebaeude[].tore[].breite` | Muss | Zahl in m, 0.5 bis 20 | Lichte Breite des Tors. · Beispiel: `4` |
| `nebengebaeude[].tore[].hoehe` | Muss | Zahl in m, 0.5 bis 10 | Lichte Höhe des Tors über dem Boden. · Beispiel: `3` |
| `nebengebaeude[].tore[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint das Tor in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Scheunentor}` |

## Example

Only the new part, matching the sample house from steps 1 and 2. The garage door is one more entry of the existing list `oeffnungen`; in the answer everything is part of the complete file:

```yaml
anbauten:
  - kennung: garage
    name: {de: Garage, en: Garage}
    umriss: [[11.5, 0.5], [14.5, 0.5], [14.5, 6.5], [11.5, 6.5]]
    hoehe: 2.7
    dach:
      art: flach
oeffnungen:
  - kennung: garage_tor
    art: tor
    geschoss: eg
    anbau: garage
    wand: 1
    abstand: 0.25
    breite: 2.5
    hoehe: 2.125
    bewegung: sektionaltor
```

---
© 2026 Oliver Tesch · T3SCH.digital
