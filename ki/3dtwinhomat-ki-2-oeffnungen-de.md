# 3DTwinHOMat – KI-Paket, Stufe 2: Fenster, Türen, Tore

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

Ergänze in meiner `profil.yaml` alle Fenster, Türen, Terrassentüren und Tore in den Außenwänden des Hauptgebäudes
(Liste `oeffnungen`). Bestimme für jede Öffnung Geschoss, Wandnummer, Abstand von der Wandecke, Breite, Höhe,
Brüstung, Bewegung und ob ein Rollladen davor sitzt.

Vorgehen: Ordne jedes Fassadenfoto einer Wand zu (Wand 1 läuft vom ersten zum zweiten Punkt des Umrisses usw.;
sag mir, welche Wand du welchem Foto zuordnest). Miss am Foto über die bekannte Wandlänge. Übliche Rohbaumaße:
Fenster 1,01 / 1,26 / 1,51 m breit, Brüstung 0,9 m (Bad 1,2 m), Haustür 1,135 × 2,135 m. Öffnungen in Anbauten
kommen in Stufe 3.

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

## Beispiel

Nur der neue Teil, passend zum Beispielhaus der vorigen Stufen; in der Antwort steht er in der vollständigen Datei:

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
