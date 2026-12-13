#!/bin/sh
# 3DTwinHOMat – App für Home Assistant (Release-Kanal) · © 2026 Oliver Tesch · T3SCH.digital
#
# Prüfung des Release-Kanals, lokal und in der CI:
#  - nur veröffentlichte Versionen (MAJOR.MINOR.PATCH, keine Testfassung)
#  - gleiche Version in version.properties, 3dtwinhomat/config.yaml, Dockerfile (BUILD_VERSION) und compose.yaml
#  - Abschnitt der Version in 3dtwinhomat/CHANGELOG.md, keine Abschnitte von Testfassungen
#  - Paket wird vom öffentlichen Release geladen (B10.4), keine Adressen aus dem Heimnetz
#  - Urheberhinweis in den ersten 5 Zeilen der eigenen Dateien, Syntax des Startskripts
#  - Lizenz, Dokumentation (Englisch und Deutsch), Symbol und Logo, Issue-Vorlage, Abschnitte und Bilder der README
#
# Aufruf:   sh werkzeuge/pruefe.sh
# Rückgabe: 0 = in Ordnung, 1 = mindestens ein Fehler.

set -u
cd "$(dirname "$0")/.."
HINWEIS="© 2026 Oliver Tesch · T3SCH.digital"
fehler=0
melde() { echo "Fehler: $*" >&2; fehler=1; }

version=$(sed -n 's/^version=//p' version.properties)
echo "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || melde "version.properties: $version ist keine veröffentlichte Version"

app=$(sed -n 's/^version: *"\{0,1\}\([^"]*\)"\{0,1\} *$/\1/p' 3dtwinhomat/config.yaml)
[ "$app" = "$version" ] || melde "3dtwinhomat/config.yaml: version $app, version.properties: $version"

docker=$(sed -n 's/^ARG BUILD_VERSION=//p' 3dtwinhomat/Dockerfile)
[ "$docker" = "$version" ] || melde "Dockerfile: BUILD_VERSION $docker, version.properties: $version"

compose=$(sed -n 's/^ *BUILD_VERSION: *"\{0,1\}\([^"]*\)"\{0,1\} *$/\1/p' compose.yaml)
[ "$compose" = "$version" ] || melde "compose.yaml: BUILD_VERSION $compose, version.properties: $version"
grep -q "image: 3dtwinhomat:$version\$" compose.yaml || melde "compose.yaml: image nicht 3dtwinhomat:$version"

grep -q "^## $version\$" 3dtwinhomat/CHANGELOG.md || melde "3dtwinhomat/CHANGELOG.md: Abschnitt „## $version“ fehlt"
if grep -qi 'vorab\|Testfassung' 3dtwinhomat/CHANGELOG.md 3dtwinhomat/config.yaml 3dtwinhomat/Dockerfile compose.yaml version.properties; then
    melde "Hinweis auf eine Testfassung im Release-Kanal"
fi

grep -q '^ARG PAKET=https://github\.com/.*/releases/download/v${BUILD_VERSION}/3DTwinHOMat-${BUILD_VERSION}-server\.tar$' 3dtwinhomat/Dockerfile \
    || melde "Dockerfile lädt das Paket nicht vom öffentlichen Release als 3DTwinHOMat-<version>-server.tar (B10.4)"

if git grep -n -E '192\.168\.|\.home([^.a-zA-Z0-9-]|$)|:3000/' -- . ':!werkzeuge/pruefe.sh' >/dev/null; then
    git grep -n -E '192\.168\.|\.home([^.a-zA-Z0-9-]|$)|:3000/' -- . ':!werkzeuge/pruefe.sh' >&2
    melde "Adresse aus dem Heimnetz im Release-Kanal"
fi

sh -n 3dtwinhomat/start.sh || melde "3dtwinhomat/start.sh: Syntaxfehler"

# Darstellung auf GitHub und in Home Assistant (Richtlinien von Home Assistant für Apps): Pflichtdateien, Abschnitte
# der README in beiden Sprachen, jedes eingebundene Bild vorhanden.
for datei in LICENSE.md THIRD-PARTY-NOTICES.md 3dtwinhomat/DOCS.md 3dtwinhomat/DOCS.de.md 3dtwinhomat/README.md \
    3dtwinhomat/icon.png 3dtwinhomat/logo.png .github/ISSUE_TEMPLATE/fehler.yml; do
    [ -f "$datei" ] || melde "$datei fehlt"
done
for abschnitt in "## About" "## Features" "## Screenshots" "## Installation" "## Privacy" "## Support" "## Licence" \
    "## Worum es geht" "## Funktionen" "## Bilder" "## Installieren" "## Datenschutz" "## Hilfe und Fehler melden" "## Lizenz"; do
    grep -qx "$abschnitt" README.md || melde "README.md: Abschnitt „$abschnitt“ fehlt"
done
grep -q "Inhaber Oliver&nbsp;Tesch" README.md || melde "README.md: Markenzeile „Inhaber Oliver&nbsp;Tesch“ fehlt (B7.2)"
grep -q "supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2F" README.md \
    || melde "README.md: Knopf „Repository hinzufügen“ fehlt"
for paket in $(grep -oE '\]\(ki/[^)]+\.md\)' README.md | sed -E 's/^\]\(//; s/\)$//'); do
    [ -f "$paket" ] || melde "README.md: KI-Paket $paket fehlt"
done
for bild in $(grep -oE '\]\((bilder|3dtwinhomat)/[^)]+\.(jpg|png)\)|src="(bilder|3dtwinhomat)/[^"]+"' README.md | sed -E 's/^\]\(//; s/\)$//; s/^src="//; s/"$//'); do
    [ -f "$bild" ] || melde "README.md: Bild $bild fehlt"
done

for datei in $(git ls-files); do
    case "$datei" in
        *.sh | *.yml | *.yaml | *.properties | */Dockerfile | .gitignore) ;;
        *) continue ;;
    esac
    [ -f "$datei" ] || continue
    head -n 5 "$datei" | grep -qF "$HINWEIS" || melde "Urheberhinweis fehlt: $datei"
done

if [ "$fehler" -eq 0 ]; then
    echo "Prüfung des Release-Kanals in Ordnung (Version $version)."
fi
exit "$fehler"
