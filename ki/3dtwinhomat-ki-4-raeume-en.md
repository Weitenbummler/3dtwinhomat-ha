# 3DTwinHOMat – AI pack, step 4: Rooms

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

Add the rooms per storey (list `raeume`), the inner walls with their doors (`innenwaende`) and the stairs
(`treppen`) to my `profil.yaml`, following my floor plan.

Approach: read the dimensions from the plan (dimension chains, scale). Room outlines are inner dimensions: they
start at the inside of the outer wall (outline plus wall thickness) and leave space for the inner walls. If I
give you the names of my areas in Home Assistant, name the rooms like them; if the identifier differs, put it
under `bereich`.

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

### Räume

Räume je Geschoss; Grundlage für Raumansicht, Licht und Temperaturen.

| Feld | Pflicht | Art | Beschreibung |
|---|---|---|---|
| `raeume` | Kann | Liste von „Raum“ (bis 500) | Jeder Raum mit Geschoss und Innenmaß. |
| `raeume[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für den Raum, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `eg_wohnen` |
| `raeume[].geschoss` | Muss | Kennung aus Geschosse | In welchem Geschoss der Raum liegt (Kennung eines Geschosses von oben). · Beispiel: `eg` |
| `raeume[].name` | Muss | Text je Sprache `{de: …, en: …}` | So erscheint der Raum in der Oberfläche. Deutsch (de) ist Pflicht, Englisch (en) freiwillig. · Beispiel: `{de: Wohnen, en: Living room}` |
| `raeume[].grundriss` | Muss | Punkte `[[x, y], …]`, 3 bis 500 | Innenmaß des Raums (lichte Maße zwischen den Wänden). Koordinaten in Metern als Paar [x, y]: x nach rechts, y nach unten, wie auf einem Plan mit Norden oben (die wahre Nordrichtung stellt der Nordwinkel ein). Den Nullpunkt legen Sie selbst fest, am besten an eine Hausecke. Die Punkte gehen einmal um die Fläche herum; der letzte wird automatisch mit dem ersten verbunden. Raumflächen aus dem Plan helfen beim Prüfen: die Erfassung zeigt die berechnete Fläche an. · Beispiel: `[[0.365, 0.365], [6.9, 0.365], [6.9, 5.2], [0.365, 5.2]]` |
| `raeume[].bereich` | Kann | Text (bis 64 Zeichen) | Kennung des Bereichs (area_id) in Home Assistant, zu dem der Raum gehört. Nur nötig, wenn er anders heißt als der Raum; sonst findet 3DTwinHOMat ihn über Kennung und Namen. Damit kommen Geräte des Bereichs als Vorschläge in diesen Raum. · Beispiel: `wohnzimmer` |
| `innenwaende` | Kann | Liste von „Innenwand“ (bis 500) | Wände zwischen den Räumen mit ihren Türen. |
| `innenwaende[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für die Wand, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `eg_wand_bad_kueche` |
| `innenwaende[].geschoss` | Muss | Kennung aus Geschosse | In welchem Geschoss die Wand steht. · Beispiel: `eg` |
| `innenwaende[].punkte` | Muss | Punkte `[[x, y], …]`, 2 bis 2 | Mittellinie der Wand als zwei Punkte [x, y] (Koordinaten wie bei der Hülle). Am besten von Wandmitte zu Wandmitte bzw. bis an die Innenseite der Außenwand. · Beispiel: `[[4.76, 0.365], [4.76, 3.96]]` |
| `innenwaende[].staerke` | Kann | Zahl in m, 0.05 bis 1 | Dicke der Wand mit Putz (im Plan z. B. 11,5 cm = 0.115). · Standard: 0.115 · Beispiel: `0.115` |
| `innenwaende[].tueren` | Kann | Liste von „Tür“ (bis 20) | Türen und Durchgänge in dieser Wand. |
| `innenwaende[].tueren[].kennung` | Kann | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für die Tür, nur nötig, wenn sie später einen Sensor bekommt. · Beispiel: `eg_bad_tuer` |
| `innenwaende[].tueren[].art` | Kann | Auswahl: `drehtuer` (Drehtür), `schiebetuer` (Schiebetür), `durchgang` (Durchgang ohne Tür), `kamin` (Tunnelkamin (Feuerraum mit Glas auf beiden Seiten)) | Drehtür, Schiebetür, offener Durchgang oder Kamin, der durch die Wand geht. · Standard: drehtuer · Beispiel: `drehtuer` |
| `innenwaende[].tueren[].abstand` | Muss | Zahl in m, 0 bis 100 | Vom ersten Punkt der Wand bis zur Türkante. · Beispiel: `1.2` |
| `innenwaende[].tueren[].breite` | Kann | Zahl in m, 0.5 bis 5 | Rohbaubreite der Türöffnung. · Standard: 0.885 · Beispiel: `0.885` |
| `innenwaende[].tueren[].hoehe` | Kann | Zahl in m, 0.1 bis 4 | Rohbauhöhe der Öffnung. · Standard: 2.01 · Beispiel: `2.01` |
| `innenwaende[].tueren[].bruestung` | Kann | Zahl in m, 0 bis 4 | Höhe der Unterkante über dem Boden; 0 bei Türen, z. B. 0.32 bei einem Kamin. · Standard: 0 · Beispiel: `0.32` |
| `treppen` | Kann | Liste von „Treppe“ (bis 20) | Treppen zwischen den Geschossen als offene Holztreppe; Geländer, wo keine Wand neben dem Lauf steht. Im oberen Geschoss entstehen Deckenloch und Galeriegeländer. |
| `treppen[].kennung` | Muss | Kennung (a–z, 0–9, _) | Kurzer, eindeutiger Name für die Treppe, den Programme und Smart-Home-Zuordnungen verwenden. Nur Kleinbuchstaben, Ziffern und Unterstrich (a–z, 0–9, _), höchstens 64 Zeichen. Später nicht mehr ändern, sonst gehen Zuordnungen verloren – die Anzeige ändern Sie über den Namen. · Beispiel: `treppe` |
| `treppen[].von` | Muss | Kennung aus Geschosse | Geschoss, in dem die Treppe beginnt (Antritt). · Beispiel: `eg` |
| `treppen[].bis` | Muss | Kennung aus Geschosse | Geschoss, in dem die Treppe ankommt (Austritt). · Beispiel: `dg` |
| `treppen[].lauflinie` | Muss | Punkte `[[x, y], …]`, 2 bis 200 | Mitte des Laufs vom Antritt bis zum Austritt als Punkte [x, y] (Koordinaten wie bei der Hülle). Bei einer gewendelten Treppe Zwischenpunkte auf dem Bogen angeben; die Stufen werden gleichmäßig entlang der Linie verteilt. · Beispiel: `[[9.2, 5.8], [9.2, 9.0]]` |
| `treppen[].stufen` | Muss | ganze Zahl, 2 bis 40 | Anzahl der Steigungen (im Plan z. B. „16 STG“). · Beispiel: `16` |
| `treppen[].laufbreite` | Kann | Zahl in m, 0.5 bis 3 | Breite des Laufs zwischen den Wangen, quer zur Lauflinie gemessen. · Standard: 1 · Beispiel: `1.0` |
| `treppen[].name` | Kann | Text je Sprache `{de: …, en: …}` | So erscheint die Treppe in der Oberfläche. Deutsch (de) ist empfohlen, Englisch (en) freiwillig. · Beispiel: `{de: Treppe}` |

## Example

Only the new part, matching the sample house of the previous steps; in the answer it is part of the complete file:

```yaml
raeume:
  - kennung: eg_kueche
    geschoss: eg
    name: {de: Küche, en: Kitchen}
    grundriss: [[0.365, 0.365], [4.9, 0.365], [4.9, 4.0], [0.365, 4.0]]
  - kennung: eg_flur
    geschoss: eg
    name: {de: Flur, en: Hall}
    grundriss: [[5.015, 0.365], [11.135, 0.365], [11.135, 4.0], [5.015, 4.0]]
  - kennung: eg_wohnen
    geschoss: eg
    name: {de: Wohnen, en: Living room}
    grundriss: [[0.365, 4.115], [11.135, 4.115], [11.135, 8.135], [0.365, 8.135]]
    bereich: wohnzimmer
innenwaende:
  - kennung: eg_wand_kueche_flur
    geschoss: eg
    punkte: [[4.9575, 0.365], [4.9575, 4.0]]
    tueren:
      - abstand: 2.5
  - kennung: eg_wand_wohnen
    geschoss: eg
    punkte: [[0.365, 4.0575], [11.135, 4.0575]]
    tueren:
      - kennung: eg_wohnen_tuer
        abstand: 7.0
treppen:
  - kennung: treppe
    von: eg
    bis: og
    lauflinie: [[10.5, 0.9], [10.5, 3.7]]
    stufen: 16
```

---
© 2026 Oliver Tesch · T3SCH.digital
