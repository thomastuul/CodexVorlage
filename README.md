# Codex-Projektvorlage

Diese Vorlage ist ein kleiner, sprachneutraler Ausgangspunkt für kontrollierte
Codex-Arbeitsabläufe. Sie legt Arbeitsregeln, Planung, Tests, Prüfung und CI
fest, ohne eine Programmiersprache, ein Buildsystem oder ein Framework
vorzugeben.

Informationen zur Entstehung der Vorlage stehen unter
[`AUTOR.md`](AUTOR.md).

## Vorlage verwenden

1. Repository kopieren und projektspezifischen Namen sowie Zweck eintragen.
2. Laufzeit, Buildsystem und Abhängigkeiten des Projekts festlegen.
3. Anwendungscode unter `src/`, Verhaltenstests unter `tests/` und kleine
   nachvollziehbare Beispiele unter `examples/` ablegen. Abweichende, in der
   gewählten Sprache übliche Verzeichnisse sind möglich und werden dann in
   `AGENTS.md` dokumentiert.
4. Die projektspezifischen Prüfungen in `scripts/project-check.sh` anlegen.
   `scripts/project-check.sh.example` zeigt einen sicheren Ausgangspunkt, der
   ohne projektspezifische Befehle absichtlich fehlschlägt.
5. Laufzeit und Werkzeuge in `.github/workflows/ci.yml` ergänzen und dort
   `./scripts/check.sh --template` durch `./scripts/check.sh` ersetzen.
6. Architektur, Akzeptanzkriterien und Risiken unter `docs/` konkretisieren und
   alle Platzhalter `[…]` in `docs/ARCHITECTURE.md` und `docs/PROJECT_PLAN.md`
   ersetzen.
7. Die Datei `.template-state` als letzten Initialisierungsschritt entfernen.
8. `./scripts/check.sh` ausführen und erst bei erfolgreichem Ergebnis mit der
   Implementierung beginnen.

## Einheitlicher Prüfpunkt

```bash
./scripts/check.sh
```

Das Skript prüft immer grundlegende Repository-Eigenschaften. Im normalen
Projektmodus stellt es zusätzlich sicher, dass die Initialisierung abgeschlossen
ist: `.template-state` muss entfernt, die Platzhalter in Architektur und
Projektplan müssen ersetzt und die CI muss auf den Projektmodus umgestellt sein.
Anschließend ruft es über das ausführbare `scripts/project-check.sh` die
projektspezifischen Build-, Test-, Lint- und Formatprüfungen auf. Solange eine
dieser Voraussetzungen fehlt, endet die Prüfung mit einer verständlichen
Fehlermeldung. So kann eine noch nicht konfigurierte Vorlage nicht versehentlich
als fachlich geprüft gelten.

Die Initialisierung gilt erst dann als abgeschlossen, wenn alle folgenden
Bedingungen erfüllt sind:

- `.template-state` wurde entfernt.
- In `docs/ARCHITECTURE.md` und `docs/PROJECT_PLAN.md` steht kein Platzhalter
  `[…]` mehr.
- `.github/workflows/ci.yml` ruft `./scripts/check.sh` statt
  `./scripts/check.sh --template` auf.
- `scripts/project-check.sh` existiert, ist ausführbar und enthält die echten
  Build-, Test-, Lint- und Formatprüfungen des Projekts.

Für die Pflege der noch nicht initialisierten Vorlage und für reine
Dokumentationsänderungen stehen eingeschränkte Prüfmodi bereit:

```bash
./scripts/check.sh --template       # vollständige Prüfung der Vorlage
./scripts/check.sh --structure-only # Struktur-, Diff- und Skript-Syntaxprüfung
```

Der Vorlagenmodus wird durch die mitgelieferte CI verwendet. Nach der
Initialisierung muss die CI auf den normalen Projektcheck umgestellt werden.

Die lokale Codex-Konfiguration startet bewusst ohne Netzwerkzugriff. Aktiviere
Netzwerk nur projekt- oder auftragsbezogen, wenn Paketmanager, Dokumentation,
GitHub-Zugriffe oder andere externe Dienste wirklich benötigt werden.
Lesezugriffe auf GitHub über `gh` sind in `AGENTS.md` geregelt; schreibende
externe Aktionen brauchen weiterhin einen ausdrücklichen Auftrag.

Ein möglicher Hook sieht beispielsweise so aus:

```bash
#!/usr/bin/env bash
set -euo pipefail

# Durch die Befehle des gewählten Ökosystems ersetzen:
your-build-command
your-test-command
your-lint-command
your-format-check-command
```

## Mit Codex arbeiten

Codex erhält Informationen aus mehreren Quellen, die unterschiedliche Aufgaben
haben:

- [`AGENTS.md`](AGENTS.md) enthält die dauerhaften Arbeitsregeln des Projekts.
  Codex liest diese Datei automatisch, bevor es mit einer Aufgabe beginnt.
- `docs/` enthält tatsächliches Projektwissen wie Architektur, Planung und
  Entscheidungen. Diese Dateien werden bei Bedarf als fachlicher Kontext
  gelesen.
- `.codex/skills/` enthält wiederverwendbare Arbeitsabläufe, beispielsweise für
  Fehleranalyse, Testplanung oder Änderungsprüfung. Ein Arbeitsablauf ergänzt
  den konkreten Auftrag, ersetzt ihn aber nicht.
- `prompts/` enthält manuelle Auftragsschablonen. Codex liest diese Dateien nicht
  automatisch. Du wählst eine passende Vorlage aus, füllst sie aus und sendest
  den ausgefüllten Text als deine Anfrage an Codex.

### Einen Auftrag vorbereiten

1. Wähle die Vorlage, die am besten zu deiner Aufgabe passt:
   - `prompts/funktionsauftrag.md` für eine neue Funktion,
   - `prompts/fehleranalyse.md` für einen reproduzierbaren Fehler,
   - `prompts/strukturpflege.md` für eine Strukturverbesserung ohne neues
     Verhalten,
   - `prompts/pruefung.md` für eine Prüfung ohne Dateiänderungen.
2. Öffne die Datei und kopiere den Inhalt des Textblocks in deine Anfrage an
   Codex.
3. Ersetze jeden Platzhalter `[…]` durch konkrete Angaben. Unbekannte Angaben
   dürfen als „noch offen“ markiert werden; wichtige Fehlermeldungen und
   Reproduktionsschritte sollten vollständig sein.
4. Entferne Punkte, die nachweislich nicht zur Aufgabe gehören, oder führe sie
   ausdrücklich als Nicht-Ziele auf. So bleibt der Auftrag klein und eindeutig.
5. Sende den ausgefüllten Auftrag. Codex kombiniert ihn mit den Regeln aus
   `AGENTS.md`, dem vorhandenen Code, den Tests und gegebenenfalls einem
   passenden Arbeitsablauf.

Ein kurzer ausgefüllter Funktionsauftrag kann so aussehen:

```text
Gewünschte Veränderung im Nutzerablauf: CSV-Berichte lassen sich als UTF-8 laden
Heutiger Zustand: Umlaute werden in einigen Tabellenprogrammen beschädigt
Betroffene Rollen: Mitarbeitende im Controlling
Beobachtbarer Erfolgsnachweis: Der Export enthält „München“ unverändert
Unveränderliche Leitplanken: Der PDF-Export bleibt unverändert
Bekannter technischer Kontext: src/export/ und tests/export/
Prüfweg: ./scripts/check.sh
```

Die Platzhalter in `prompts/` bleiben bei der Initialisierung dieser Vorlage
absichtlich erhalten, damit die Dateien für jeden neuen Auftrag wiederverwendet
werden können. Dauerhafte Regeln gehören stattdessen in `AGENTS.md` und
projektspezifisches Wissen in `docs/`.

Nach einer Änderung führst du den passenden Prüfmodus aus und prüfst den Diff:

- `./scripts/check.sh --template` bei der Pflege dieser Vorlage,
- `./scripts/check.sh` im initialisierten Projekt,
- `./scripts/check.sh --structure-only` bei reinen Dokumentationsänderungen.

## Struktur

```text
.
├── .codex/                     # lokale Codex-Konfiguration und Arbeitsabläufe
├── .github/                    # CI sowie automatisch erkannte GitHub-Vorlagen
├── .template-state             # Marker der noch nicht initialisierten Vorlage
├── AGENTS.md                   # dauerhafte Projektregeln
├── AUTOR.md                    # Herkunft und Autorenschaft der Vorlage
├── docs/                       # Architektur, Planung, Entscheidungen, Checklisten
├── ERWEITERUNGEN.md            # empfohlene Codex-Erweiterungen
├── examples/                   # Beispiele oder projekttypische Alternative
├── prompts/                    # Auftragsschablonen
├── scripts/check.sh            # einheitlicher Prüfpunkt
├── scripts/project-check.sh.example # Beispiel für projektspezifische Prüfungen
├── src/                        # Anwendungscode oder projekttypische Alternative
└── tests/                      # Verhaltenstests oder projekttypische Alternative
```

## Bewusste Grenzen

Die Vorlage liefert weder Beispielanwendung noch vorgetäuschte Standardbefehle.
Welche Compiler, Paketmanager, Testwerkzeuge und Qualitätsprüfungen richtig
sind, hängt vom konkreten Projekt ab und muss bei dessen Initialisierung
festgelegt werden.

„Sprachneutral“ bedeutet hier nicht „plattformneutral“: Der einheitliche
Prüfpunkt ist ein Bash-Skript und setzt eine Unix-artige Umgebung oder unter
Windows beispielsweise WSL beziehungsweise Git Bash voraus.

## Lizenz

Diese Vorlage steht unter der [Apache License 2.0](LICENSE).

Die Nutzung der Vorlage legt die Lizenz eines daraus entstehenden Projekts
nicht fest. Übernommene Bestandteile der Vorlage unterliegen weiterhin der
Apache License 2.0 und den darin genannten Hinweispflichten.
