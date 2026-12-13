# Fremdkomponenten

Freigaben des Inhabers: three.js, Kotlin, kotlinx.serialization wie in Wuselwupp (2026-11-15); Ktor, slf4j-simple,
SQLite-JDBC, Playwright, Docker-Basisimage eclipse-temurin (2026-12-04, D5). Weitere Komponenten nur nach Rückfrage
(B2.1). Die Tabelle nennt, was tatsächlich eingebunden ist.

| Komponente | Version | Herkunft | Lizenz | Verwendung |
|---|---|---|---|---|
| three.js (mit den Zusätzen aus `examples/jsm/`: `controls/OrbitControls`, `objects/Sky`, `postprocessing/EffectComposer`, `RenderPass`, `GTAOPass`, `UnrealBloomPass`, `OutputPass` samt ihren Shadern) | 0.187.0 | npm `three` | MIT | 3D-Darstellung, Himmel und Nachbearbeitung im Browser, im ausgelieferten Bündel `web/3dtwinhomat.js` |
| Kotlin Standardbibliothek (JVM, JS) | 2.4.21 | JetBrains | Apache-2.0 | Server und Browser |
| kotlinx.serialization (core, json) | 1.13.0 | JetBrains | Apache-2.0 | Profilformat und Protokoll |
| kotlinx.coroutines | 1.11.0 | JetBrains | Apache-2.0 | Server (über Ktor), Tests |
| Ktor (server-core, server-cio, server-websockets, client-cio, client-websockets; test-host nur in Tests) | 3.6.1 | JetBrains | Apache-2.0 | HTTP- und WebSocket-Server, Verbindung zu Home Assistant |
| SQLite JDBC (enthält SQLite, gemeinfrei) | 3.54.1.0 | Maven `org.xerial:sqlite-jdbc` | Apache-2.0 | Benutzer, Sitzungen und Audit-Protokoll (`3dtwinhomat.db`) |
| SLF4J simple | 2.0.19 | QOS.ch | MIT | Protokollausgabe des Servers |
| Playwright (`@playwright/test`) | 1.65.2 | Microsoft | Apache-2.0 | nur Browsertests unter `browsertest/`, nicht ausgeliefert |

Werkzeuge nur beim Bau (nicht ausgeliefert): Gradle, Kotlin/JS-Werkzeugkette mit Node.js, webpack und Mocha.
Das Bündel `3dtwinhomat.js.LICENSE.txt` enthält die von webpack gesammelten Lizenzkopfzeilen.

Alle Formen, Texturen (Putz, Dachsteine, Rasen, Pflaster) und Farben sind eigene Werke und entstehen im Code.

---
© 2026 Oliver Tesch · T3SCH.digital
