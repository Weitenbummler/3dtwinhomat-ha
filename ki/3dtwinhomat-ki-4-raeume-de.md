# 3DTwinHOMat – KI-Paket, Stufe 4: Räume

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

Ergänze in meiner `profil.yaml` die Räume je Geschoss (Liste `raeume`), die Innenwände mit ihren Türen
(`innenwaende`) und die Treppen (`treppen`) nach meinem Grundriss.

Vorgehen: Lies die Maße aus dem Plan (Maßketten, Maßstab). Raumgrundrisse sind Innenmaße: Sie beginnen an der
Innenseite der Außenwand (Umriss plus Wandstärke) und lassen Platz für die Innenwände. Wenn ich dir die Namen
meiner Bereiche in Home Assistant nenne, benenne die Räume so; weicht die Kennung ab, trage sie unter `bereich` ein.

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

## Beispiel

Nur der neue Teil, passend zum Beispielhaus der vorigen Stufen; in der Antwort steht er in der vollständigen Datei:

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
