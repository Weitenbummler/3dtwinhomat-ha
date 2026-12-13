# 3DTwinHOMat – AI pack, step 2: Windows, doors, gates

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

Add all windows, doors, patio doors and gates in the outer walls of the main building to my `profil.yaml` (list
`oeffnungen`). For each opening determine storey, wall number, distance from the wall corner, width, height,
sill height, how it opens and whether a roller shutter sits in front.

Approach: assign each facade photo to a wall (wall 1 runs from the first to the second point of the outline and
so on; tell me which wall you assign to which photo). Measure on the photo using the known wall length. Usual
shell sizes (German standard): windows 1.01 / 1.26 / 1.51 m wide, sill 0.9 m (bathroom 1.2 m), front door
1.135 × 2.135 m. Openings in extensions follow in step 3.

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

### Fenster, Türen, Tore

Öffnungen in den Außenwänden des Hauptgebäudes.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `oeffnungen` | Kann | Liste von „Öffnung“ (bis 500) | Jede Öffnung mit Wand, Lage und Rohbaumaß. |
| `oeffnungen[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für die Öffnung, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `eg_wohnen_fenster_1` |
| `oeffnungen[].art` | Muss | Auswahl: `fenster` (Fenster), `tuer` (Tür), `terrassentuer` (Terrassen- oder Balkontür), `tor` (Tor (Garage, Einfahrt)) | Was für eine Öffnung es ist. · Beispiel: `fenster` |
| `oeffnungen[].geschoss` | Muss | Kennung aus Geschosse | Geschoss, in dessen Außenwand die Öffnung sitzt. · Beispiel: `eg` |
| `oeffnungen[].wand` | Muss | ganze Zahl, 1 bis 500 | Nummer der Außenwand: Wand 1 läuft vom ersten zum zweiten Eckpunkt des Hüllen-Umrisses, Wand 2 vom zweiten zum dritten und so weiter. Die Skizze zeigt die Nummern an jeder Wand. · Beispiel: `1` |
| `oeffnungen[].abstand` | Muss | Zahl in m, 0 bis 1000 | Abstand vom Anfang der Wand (Außenecke beim ersten Punkt dieser Wand) bis zur ersten Kante der Öffnung, außen gemessen. · Beispiel: `1.5` |
| `oeffnungen[].breite` | Muss | Zahl in m, 0.2 bis 20 | Lichte Breite der Öffnung im Rohbau (Rohbaumaß, im Plan oft über dem Fenster). · Beispiel: `1.26` |
| `oeffnungen[].hoehe` | Muss | Zahl in m, 0.2 bis 10 | Lichte Höhe der Öffnung im Rohbau. · Beispiel: `1.385` |
| `oeffnungen[].bruestung` | Kann | Zahl in m, 0 bis 10 | Höhe der Unterkante über der OKFF des Geschosses (BRH im Plan). Türen und Tore haben 0. · Standard: 0 · Beispiel: `0.9` |
| `oeffnungen[].bewegung` | Kann | Auswahl: `fest` (Festverglasung), `drehen` (Drehen), `kippen` (Kippen), `dreh_kipp` (Dreh-Kipp), `schieben` (Schieben), `heben_schieben` (Heben-Schieben), `drehtor` (Drehtor), `schwingtor` (Schwingtor), `sektionaltor` (Sektionaltor), `rolltor` (Rolltor) | Wie die Öffnung aufgeht. · Beispiel: `dreh_kipp` · Hinweis: Bestimmt, wie die Öffnung in der 3D-Ansicht aufgeht, wenn das Smart Home sie meldet (Kippen bei „gekippt“). |
| `oeffnungen[].rollladen` | Kann | ja/nein (`true`/`false`) | Ja, wenn außen ein Rollladen oder Raffstore vor der Öffnung sitzt. · Standard: false · Beispiel: `true` · Hinweis: Der Behang folgt in der 3D-Ansicht der Position aus dem Smart Home. |
| `oeffnungen[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint die Öffnung in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Wohnzimmerfenster}` |
| `oeffnungen[].anbau` | Kann | Kennung aus Anbauten | Nur für Öffnungen in der Wand eines Anbaus (Haustür im Vorbau, Garagentor): Kennung des Anbaus. Wand und Abstand zählen dann am Umriss des Anbaus. · Beispiel: `garage` |
| `oeffnungen[].gitter` | Kann | Zahl in m, 0.2 bis 2 | Absturzgitter außen vor dem Fenster, z. B. bei niedriger Brüstung oder französischem Balkon: Höhe über der Unterkante der Öffnung. · Beispiel: `0.9` |
| `oeffnungen[].glaseinsatz` | Kann | Zahl in m, 0.1 bis 1.5 | Nur für Türen: Glasfeld im oberen Teil des Türblatts, z. B. bei einer Landhaustür mit kleinem Fenster. Höhe des Glases; darunter wird das Türblatt mit Füllungen gezeichnet. · Beispiel: `0.45` |
| `oeffnungen[].fluegel` | Kann | ganze Zahl, 1 bis 2 | Anzahl der Flügel: 2 teilt die Öffnung in der Mitte (50:50), jeder Flügel ist außen angeschlagen, z. B. ein zweiflügeliges Fenster oder eine Terrassentür mit Stulp. · Standard: 1 · Beispiel: `2` · Hinweis: Offen stehen die Flügel in der 3D-Ansicht 45° nach innen; mit „offen_links“ und „offen_rechts“ lässt sich jeder Flügel einzeln zuordnen. |
| `oeffnungen[].anschlag` | Kann | Auswahl: `links` (links), `rechts` (rechts) | Seite der Bänder (Scharniere), von innen gesehen. Bei zwei Flügeln: der Flügel, der zuerst aufgeht. · Standard: links · Beispiel: `rechts` |

## Example

Only the new part, matching the sample house of the previous steps; in the answer it is part of the complete file:

```yaml
oeffnungen:
  - kennung: eg_haustuer
    art: tuer
    geschoss: eg
    wand: 1
    abstand: 5.2
    breite: 1.135
    hoehe: 2.135
    name: {de: Haustür, en: Front door}
  - kennung: eg_kueche_fenster
    art: fenster
    geschoss: eg
    wand: 1
    abstand: 1.5
    breite: 1.26
    hoehe: 1.26
    bruestung: 1.0
    bewegung: dreh_kipp
    rollladen: true
  - kennung: eg_wohnen_terrassentuer
    art: terrassentuer
    geschoss: eg
    wand: 3
    abstand: 3.0
    breite: 2.01
    hoehe: 2.26
    bewegung: heben_schieben
    rollladen: true
  - kennung: og_schlafen_fenster
    art: fenster
    geschoss: og
    wand: 3
    abstand: 2.0
    breite: 1.26
    hoehe: 1.385
    bruestung: 0.9
    bewegung: dreh_kipp
    rollladen: true
```

---
© 2026 Oliver Tesch · T3SCH.digital
