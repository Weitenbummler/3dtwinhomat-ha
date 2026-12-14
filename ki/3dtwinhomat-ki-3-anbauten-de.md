# 3DTwinHOMat – KI-Paket, Stufe 3: Anbauten und Nebengebäude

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

1. Diese Datei, die Unterlagen und den aktuellen YAML-Text des Hauses an die KI geben (App: Bereich „Haus“, Haus wählen, „YAML“, Text ganz kopieren).
2. Die KI fragt nach, wenn etwas fehlt, und antwortet mit der vollständigen profil.yaml, ihren Annahmen und
   offenen Fragen.
3. Ergebnis in die App übernehmen: Bereich „Haus“, Haus wählen → „YAML“, den Text ersetzen.
4. Die App prüft sofort. Stehen oben Hinweise, diese wörtlich an die KI geben; sie korrigiert die Datei.
5. Passt die Vorschau rechts, „Alles speichern“. Jede gespeicherte Fassung steht im Verlauf.

## Auftrag an die KI

Ergänze in meiner `profil.yaml` die Anbauten (Liste `anbauten`: Garage, Carport, Vorbau, Windfang, Vordach) und
die frei stehenden Nebengebäude (Liste `nebengebaeude`: Gartenhaus, Schuppen). Öffnungen in Anbauten (Garagentor,
Haustür im Vorbau) kommen mit `anbau: <kennung>` in die Liste `oeffnungen`; Wand und Abstand zählen dann am
Umriss des Anbaus.

Vorgehen: Leite Lage und Maße aus den Fotos und dem Umriss des Hauses ab. Ein Anbau berührt das Haus, liegt aber
nicht im Umriss des Hauses. Offene Anbauten (Carport, Vordach) haben `offen: true`.

## Regeln für die KI

1. Antworte mit genau einem YAML-Codeblock mit der **vollständigen** profil.yaml (alles Bisherige unverändert plus das Neue).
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

Datei `profil.yaml`, Format `3dtwinhomat-profil/1`. **Muss** = Pflichtfeld, **Kann** = freiwillig (fehlt es, gilt der Standard). Pfade wie `geschosse[].hoehe` meinen das Feld `hoehe` in jedem Eintrag der Liste `geschosse`.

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

## Beispiel

Nur der neue Teil, passend zum Beispielhaus aus Stufe 1 und 2. Das Garagentor ist ein weiterer Eintrag der vorhandenen Liste `oeffnungen`; in der Antwort steht alles in der vollständigen Datei:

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
