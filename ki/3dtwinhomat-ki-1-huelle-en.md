# 3DTwinHOMat – AI pack, step 1: Building shell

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

1. Give this file, the photos and the measured length to the AI.
2. The AI asks if something is missing and answers with the complete profil.yaml, its assumptions and open
   questions.
3. Take the result into the app: area “House” → “New house” → “To the form” → “YAML”, replace the text. Or save the answer as profil.yaml and use “Load file”.
4. The app checks at once. If hints appear at the top, give them to the AI word for word; it corrects the file.
5. When the preview on the right looks right, “Save all”. Every saved version is kept in the history.

## Task for the AI

From my photos and the measured length, describe the shell of my house as a new `profil.yaml` in the format
`3dtwinhomat-profil/1`: identifier and name, outline of the outer walls, wall thickness, storeys with heights, roof,
colours and – if visible – the north angle. No windows, doors, extensions or rooms yet.

Approach: derive the scale of each photo from the measured length and determine lengths, heights and the roof
pitch (gable photo). Typical values if nothing else is visible: storey height 2.75–2.9 m, wall thickness 0.365 m
for masonry, roof overhang 0.3–0.6 m. The app only supports a gable roof (`satteldach`) as main roof; for another
shape use the closest gable roof and state it as an assumption.

## Rules for the AI

1. Answer with exactly one YAML code block containing the **complete** profil.yaml.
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

### Allgemein

Grunddaten, an denen das Programm das Haus erkennt.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `format` | Muss | Auswahl: `3dtwinhomat-profil/1` (3dtwinhomat-profil/1) | Kennung des Dateiformats. Steht in jeder Profildatei an erster Stelle und wird nur bei einer neuen Formatversion geändert (dann mit automatischer Umstellung). · Beispiel: `3dtwinhomat-profil/1` |
| `kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für das Haus, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `musterhaus` |
| `name` | Muss | Text je Sprache `{de: …, en: …}` | So erscheint das Haus in der Oberfläche. Deutsch (de) ist Pflicht, Englisch (en) freiwillig. · Beispiel: `{de: Musterhaus, en: Sample house}` |
| `herkunft` | Kann | Text (bis 500 Zeichen) | Woher die Maße stammen, z. B. „Bauantrag 2018, Grundrisse M 1:100; Überstand geschätzt“. Hilft später zu beurteilen, wie genau das Modell ist. · Beispiel: `Eigene Messung 2026` |

### Hülle

Außenwände des Hauptgebäudes von außen gemessen.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `huelle` | Muss | Gruppe | Umriss und Stärke der Außenwände. |
| `huelle.umriss` | Muss | Punkte `[[x, y], …]`, 3 bis 500 | Außenkante der Außenwände, ohne Putzüberstand und ohne Anbauten. Koordinaten in Metern als Paar [x, y]: x nach rechts, y nach unten, wie auf einem Plan mit Norden oben (die wahre Nordrichtung stellt der Nordwinkel ein). Den Nullpunkt legen Sie selbst fest, am besten an eine Hausecke. Die Punkte gehen einmal um die Fläche herum; der letzte wird automatisch mit dem ersten verbunden. Ein rechteckiges Haus von 12 m × 9 m: [[0, 0], [12, 0], [12, 9], [0, 9]]. · Beispiel: `[[0, 0], [12, 0], [12, 9], [0, 9]]` |
| `huelle.wandstaerke` | Muss | Zahl in m, 0.05 bis 2 | Dicke der Außenwand einschließlich Dämmung und Putz (im Plan z. B. 36,5 cm = 0.365). · Beispiel: `0.365` |

### Geschosse

Alle Geschosse von unten nach oben (Keller, Erdgeschoss, Obergeschosse, Dachgeschoss).

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `geschosse` | Muss | Liste von „Geschoss“ (bis 50) | Mindestens ein Geschoss, von unten nach oben sortiert. |
| `geschosse[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für das Geschoss, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `eg` |
| `geschosse[].name` | Muss | Text je Sprache `{de: …, en: …}` | So erscheint das Geschoss in der Oberfläche. Deutsch (de) ist Pflicht, Englisch (en) freiwillig. · Beispiel: `{de: Erdgeschoss, en: Ground floor}` |
| `geschosse[].hoehenlage` | Muss | Zahl in m, -20 bis 200 | Höhe der Oberkante des fertigen Fußbodens (OKFF) über der OKFF des untersten Geschosses. Das unterste Geschoss hat 0, ein Keller einen negativen Wert. Steht im Schnitt meist als ±0,00 bzw. +2,80. · Beispiel: `0` |
| `geschosse[].hoehe` | Muss | Zahl in m, 0.5 bis 20 | Abstand von dieser OKFF bis zur OKFF des nächsten Geschosses (Rohbau- plus Deckenhöhe, im Schnitt abzulesen). Beim obersten Geschoss unter dem Dach: Höhe bis zum First bzw. zur obersten Decke. · Beispiel: `2.8` |
| `geschosse[].wandhoehe` | Kann | Zahl in m, 0.1 bis 20 | Nur nötig, wenn die Außenwand niedriger ist als das Geschoss, etwa der Drempel (Kniestock) im Dachgeschoss: Höhe von der OKFF bis zur Dachunterseite an der Außenwand. Fehlt der Wert, reicht die Wand im obersten Geschoss bis zur Traufe, sonst bis unter die Decke. · Beispiel: `1.1` |

### Dach

Form und Höhe des Dachs über dem Hauptgebäude.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `dach` | Kann | Gruppe | Ohne Dach endet das Haus flach über dem obersten Geschoss. |
| `dach.art` | Muss | Auswahl: `satteldach` (Satteldach), `walmdach` (Walmdach), `krueppelwalmdach` (Krüppelwalmdach), `zeltdach` (Zeltdach), `pultdach` (Pultdach), `mansarddach` (Mansarddach), `flachdach` (Flachdach) | Form des Dachs: Satteldach (zwei Flächen, Giebel), Walmdach (vier Flächen), Krüppelwalmdach (Giebel mit kleinem Walm oben), Zeltdach (vier Flächen bis zu einer Spitze), Pultdach (eine Fläche), Mansarddach (unten steil, oben flach) oder Flachdach. · Beispiel: `satteldach` |
| `dach.neigung` | Muss | Zahl in °, 0 bis 75 | Dachneigung in Grad (im Schnitt als Winkel eingetragen, z. B. 38°); beim Mansarddach die des oberen Teils, beim Flachdach 0. · Beispiel: `38` |
| `dach.firstrichtung` | Muss | Auswahl: `x` (x – von links nach rechts), `y` (y – von oben nach unten) | In welche Richtung des Grundrisses der First läuft (beim Pult- und Flachdach ohne Bedeutung, beim Zeltdach gleich). · Beispiel: `x` |
| `dach.traufhoehe` | Muss | Zahl in m, 0.5 bis 100 | Höhe, an der die Dachfläche die Außenwand außen schneidet, gemessen ab der OKFF des untersten Geschosses (im Schnitt: Schnittpunkt Außenwand/Dachhaut). · Beispiel: `3.8` |
| `dach.ueberstand` | Kann | Zahl in m, 0 bis 3 | Wie weit das Dach an Traufe und Giebel über die Außenwand hinausragt, waagerecht gemessen. · Standard: 0.4 · Beispiel: `0.5` |
| `dach.walmneigung` | Kann | Zahl in °, 5 bis 75 | Nur Walm- und Krüppelwalmdach: Neigung der Walmflächen an den Enden; ohne Angabe wie die Dachneigung. · Beispiel: `45` |
| `dach.walmanteil` | Kann | Zahl, 0.05 bis 0.95 | Nur Krüppelwalmdach: welcher Teil der Dachhöhe oben als Walm abgeschrägt ist (0,35 = das obere gute Drittel). · Standard: 0.35 · Beispiel: `0.35` |
| `dach.knickhoehe` | Kann | Zahl in m, 0.5 bis 10 | Nur Mansarddach: Höhe des Knicks über der Traufe, wo der steile untere Teil in den flachen oberen übergeht. · Standard: 2.4 · Beispiel: `2.4` |
| `dach.steilneigung` | Kann | Zahl in °, 30 bis 85 | Nur Mansarddach: Neigung des steilen unteren Teils in Grad. · Standard: 70 · Beispiel: `70` |
| `dach.abfall` | Kann | Auswahl: `oben` (oben (y klein)), `unten` (unten (y groß)), `links` (links (x klein)), `rechts` (rechts (x groß)) | Nur Pultdach: Seite im Grundriss, zu der die Dachfläche abfällt. · Beispiel: `unten` |
| `dach.fenster` | Kann | Liste von „Dachfenster“ (bis 100) | Dachflächenfenster mit Lage und Typenmaß. |
| `dach.fenster[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für das Dachfenster, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `dg_bad_dachfenster` |
| `dach.fenster[].dachseite` | Muss | Auswahl: `oben` (oben (y klein)), `unten` (unten (y groß)), `links` (links (x klein)), `rechts` (rechts (x groß)), `oben_steil` (oben, steiler Teil), `unten_steil` (unten, steiler Teil), `links_steil` (links, steiler Teil), `rechts_steil` (rechts, steiler Teil) | Seite im Grundriss, zu der die Dachfläche abfällt. Beim Satteldach mit First in x-Richtung „oben“ oder „unten“, beim First in y-Richtung „links“ oder „rechts“; Walm- und Zeltdach haben alle vier Seiten, beim Mansarddach heißen die steilen unteren Teile „…_steil“. Fenster und Module messen ihren Abstand entlang der Traufe ab dem Anfang der Hülle und „vom First“ ab der obersten Linie der Fläche. · Beispiel: `oben` |
| `dach.fenster[].abstand` | Muss | Zahl in m, 0 bis 500 | Waagerechter Abstand vom Anfang der Hülle (Giebel mit dem kleinsten x bzw. y) bis zur ersten Kante, entlang der Traufe gemessen – wie im Plan von der Hausecke aus. · Beispiel: `6.6` |
| `dach.fenster[].vom_first` | Muss | Zahl in m, 0 bis 50 | Abstand vom First die Dachfläche hinunter (schräg, in Falllinie gemessen) bis zur Oberkante. · Beispiel: `2.0` |
| `dach.fenster[].breite` | Muss | Zahl in m, 0.3 bis 5 | Außenmaß quer zur Falllinie (Typenangabe, z. B. 94 × 140 cm → 0.94). · Beispiel: `0.94` |
| `dach.fenster[].hoehe` | Muss | Zahl in m, 0.3 bis 5 | Außenmaß in Falllinie (bei 94 × 140 cm → 1.4). · Beispiel: `1.4` |
| `dach.fenster[].rollladen` | Kann | ja/nein (`true`/`false`) | Ja, wenn außen ein Rollladen oder eine Markise vor dem Fenster sitzt. · Standard: false · Beispiel: `false` |
| `dach.fenster[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint das Dachfenster in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Dachfenster Bad}` |

### Materialien

Farben der Bauteile; ohne Angabe gelten ruhige Standardfarben.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `materialien` | Kann | Gruppe | Farben von Fassade, Sockel, Dach und Fensterrahmen. |
| `materialien.fassade` | Kann | Farbe `"#rrggbb"` | Farbe des Außenputzes als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#e9e4da` |
| `materialien.sockel` | Kann | Farbe `"#rrggbb"` | Farbe des Sockels und der Bodenplatte als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#55575c` |
| `materialien.dach` | Kann | Farbe `"#rrggbb"` | Farbe der Dacheindeckung als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#3b3d42` |
| `materialien.fensterrahmen` | Kann | Farbe `"#rrggbb"` | Farbe der Fensterrahmen als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#f4f4f2` |
| `materialien.rollladen` | Kann | Farbe `"#rrggbb"` | Farbe der Rollladenpanzer und Führungsschienen als #rrggbb (z. B. aus einer Farbkarte oder dem Farbwähler). · Standard: Standardfarbe · Beispiel: `#e3d7bd` |

### Nordwinkel

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `nordwinkel` | Kann | Zahl in °, -360 bis 360 | Drehung des Grundrisses gegen Norden in Grad im Uhrzeigersinn: 0 heißt, die Oberkante des Plans zeigt genau nach Norden. Aus dem Nordpfeil im Lageplan ablesen. · Standard: 0 · Beispiel: `15` |

## Example

A made-up house with two storeys and a gable roof (this is what a valid answer looks like):

```yaml
format: 3dtwinhomat-profil/1
kennung: unser_haus
name: {de: Unser Haus, en: Our house}
herkunft: "Mit KI aus 6 Fotos beschrieben; Länge der Nordwand 11,5 m gemessen, übrige Maße aus den Fotos (etwa ±10 %)."
nordwinkel: 0
huelle:
  umriss: [[0, 0], [11.5, 0], [11.5, 8.5], [0, 8.5]]
  wandstaerke: 0.365
geschosse:
  - kennung: eg
    name: {de: Erdgeschoss, en: Ground floor}
    hoehenlage: 0
    hoehe: 2.8
  - kennung: og
    name: {de: Obergeschoss, en: Upper floor}
    hoehenlage: 2.8
    hoehe: 2.7
dach:
  art: satteldach
  neigung: 38
  firstrichtung: x
  traufhoehe: 5.8
  ueberstand: 0.5
materialien:
  fassade: "#e9e4da"
  sockel: "#55575c"
  dach: "#7a3b2e"
  fensterrahmen: "#f4f4f2"
```

---
© 2026 Oliver Tesch · T3SCH.digital
