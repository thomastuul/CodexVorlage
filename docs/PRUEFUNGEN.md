# Werkzeuge und Projektprüfungen

## Voraussetzungen und optionale Prüfungen

Nutze `./scripts/doctor.sh --requirements` zum Prüfen der Werkzeuge. Bash,
dirname, grep und cksum sind die Basis. Git und Ruby mit YAML sind für GitHub
und die Weiterentwicklung der Vorlage erforderlich. Die Tests benötigen
zusätzlich Standardwerkzeuge wie sed, cat, mktemp und sha256sum. Der lokale
Projektcheck benötigt weder Git noch Ruby.

Mit `./scripts/check.sh --secrets` prüft ein installiertes Gitleaks die lokale
Git-Historie und separat das Arbeitsverzeichnis. Unterstützt werden git und dir
sowie die ältere detect-Schnittstelle. Der Aufruf installiert nichts und
unterdrückt Funddetails. Status 1 bedeutet Treffer, Status 2 eine unvollständige
Prüfung, etwa bei fehlender Historie. Beachte lokale Scannerregeln und
Ausschlüsse. Die Vorlagenprüfung testet bei vorhandenem Scanner synthetische
Daten in einem temporären Repository.

`./scripts/check.sh --help` und `./scripts/doctor.sh --help` erklären Optionen
und Rückgabecodes. Verwende jeweils eine Option. Für technische Details zur
gewählten Arbeitsweise nutze `./scripts/doctor.sh --verbose`.

## Prüfungen

Starte die Befehle im Hauptverzeichnis deiner Kopie.

Die Grafik kürzt die Befehle um den Pfad `./scripts/` ab.

![Passender Befehl für jedes Prüfziel](assets/pruefungen.svg)

- `./scripts/check.sh --minimal` prüft die Grundstruktur, den die mit Git
  erfassten Änderungen (Diff) im Arbeitsbaum und die Bash-Syntax der Prüfskripte
  und von `examples/*.sh`.
- `./scripts/check.sh --template` prüft die Vorlage samt CI-Konfiguration.
  Diesen Befehl nutzt die mitgelieferte CI.
- `./scripts/check.sh --structure-only` genügt für reine
  Dokumentationsänderungen.
- `./scripts/doctor.sh` zeigt offene Einrichtungsschritte an und ändert nichts.
- `./scripts/check.sh` führt die Projektprüfung aus. Solange `.template-state`
  vorhanden ist, bricht sie absichtlich ab.

## Checkliste zur Projekteinrichtung

Folge dem [verbindlichen Ablauf](INITIALISIERUNG.md). Wähle lokalen Betrieb oder
GitHub. Für GitHub und die Vorlagenprüfung benötigst du zusätzlich Git und Ruby
mit YAML-Unterstützung. Der lokale Projektmodus benötigt keine
GitHub-Konfiguration.

### Projektcheck

Lege das ausführbare Skript `scripts/project-check.sh` an.

```bash
cp scripts/project-check.sh.example scripts/project-check.sh
chmod +x scripts/project-check.sh
```

Die Kopie bricht zunächst absichtlich ab. Ersetze ihren Inhalt durch die
Prüfbefehle deines Projekts. Das folgende Schema zeigt die Reihenfolge. Jede
Zeile mit `your-` steht für einen echten Befehl, den du einsetzen musst.

```bash
#!/usr/bin/env bash
set -euo pipefail

your-build-command
your-test-command
your-lint-command
your-format-check-command
```
