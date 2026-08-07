# Codex-Projektvorlage

Diese Vorlage ist ein kleiner, sprachneutraler Ausgangspunkt für kontrollierte
Codex-Workflows. Sie legt Arbeitsregeln, Planung, Tests, Review und CI fest,
ohne eine Programmiersprache, ein Buildsystem oder ein Framework vorzugeben.

## Vorlage verwenden

1. Repository kopieren und projektspezifischen Namen sowie Zweck eintragen.
2. Laufzeit, Buildsystem und Abhängigkeiten des Projekts festlegen.
3. Anwendungscode unter `src/`, Verhaltenstests unter `tests/` und kleine
   nachvollziehbare Beispiele unter `examples/` ablegen. Abweichende, in der
   gewählten Sprache übliche Verzeichnisse sind möglich und werden dann in
   `AGENTS.md` dokumentiert.
4. Die projektspezifischen Prüfungen in `scripts/project-check.sh` anlegen.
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

Für die Pflege der noch nicht initialisierten Vorlage und für reine
Dokumentationsänderungen stehen eingeschränkte Prüfmodi bereit:

```bash
./scripts/check.sh --template       # vollständige Prüfung der Vorlage
./scripts/check.sh --structure-only # Struktur- und Diff-Prüfung, etwa für Doku
```

Der Vorlagenmodus wird durch die mitgelieferte CI verwendet. Nach der
Initialisierung muss die CI auf den normalen Projektcheck umgestellt werden.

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

1. [`AGENTS.md`](AGENTS.md) lesen; Codex berücksichtigt die Regeln automatisch.
2. Für wiederkehrende Aufgaben einen Skill unter `.codex/skills/` verwenden.
3. Einen Auftrag aus `prompts/` kopieren und die Platzhalter ersetzen.
4. Nach Änderungen den passenden Prüfmodus ausführen und den Diff prüfen:
   `./scripts/check.sh --template` bei der Pflege dieser Vorlage,
   `./scripts/check.sh` im initialisierten Projekt oder
   `./scripts/check.sh --structure-only` bei reinen Dokumentationsänderungen.

## Struktur

```text
.
├── .codex/                     # lokale Codex-Konfiguration und Skills
├── .github/                    # CI sowie automatisch erkannte GitHub-Vorlagen
├── .template-state             # Marker der noch nicht initialisierten Vorlage
├── AGENTS.md                   # dauerhafte Projektregeln
├── docs/                       # Architektur, Planung und Checklisten
├── examples/                   # Beispiele oder projekttypische Alternative
├── prompts/                    # Auftragsschablonen
├── scripts/check.sh            # einheitlicher Prüfpunkt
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
