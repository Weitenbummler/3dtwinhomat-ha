# 3DTwinHOMat – KI-Paket, Stufe 0: Vorbereitung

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

1. Neue Unterhaltung mit der KI beginnen und diese Datei anhängen (oder ihren Text einfügen).
2. Die KI nennt Ihnen, welche Fotos sie braucht und welches Maß Sie messen sollen. Fotos machen, Maß messen.
3. Weiter mit Stufe 1 in derselben oder einer neuen Unterhaltung.

Datenschutz: Was Sie der KI geben, verlässt Ihr Zuhause. Fotos ohne Personen und Autokennzeichen, Standortdaten
aus den Fotos entfernen (in vielen Fotoprogrammen: „Ort entfernen“), keine Adresse nennen.

## Auftrag an die KI

Du hilfst mir, mein Haus für die App 3DTwinHOMat zu beschreiben. In den nächsten Stufen erzeugst du daraus YAML-
Dateien. Bereite das jetzt vor:

1. Frage mich nach Hausart (frei stehend, Doppelhaushälfte, Reihenhaus), Zahl der Geschosse, Keller,
   ausgebautem Dachgeschoss, Dachform, Anbauten (Garage, Carport, Vorbau) und ob ich Pläne habe (Grundriss,
   Schnitt, Ansichten, Bauantrag).
2. Erstelle eine Fotoliste für mich: jede Fassade möglichst frontal und ganz im Bild, aus Augenhöhe, mit etwas
   Abstand; das Dach schräg von einer Ecke; Anbauten; je ein Foto von Haustür und einem typischen Fenster aus der
   Nähe; bei Bedarf ein Luftbild des Grundstücks.
3. Nenne genau ein Maß, das ich messen soll und mit dem du alle anderen aus den Fotos ableiten kannst – am
   besten die Länge einer ganzen Hauswand (außen, mit Maßband oder Laser). Als zweites, falls möglich: Breite
   der Haustür oder des Garagentors.
4. Weise mich darauf hin, keine Personen, Kennzeichen und Hausnummern zu fotografieren und Standortdaten aus
   den Fotos zu entfernen.

Antworte kurz und als Liste zum Abhaken. Noch kein YAML.

---
© 2026 Oliver Tesch · T3SCH.digital
