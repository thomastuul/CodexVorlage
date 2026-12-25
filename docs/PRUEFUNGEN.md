# Werkzeuge und Projektprüfungen

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](../EINSTEIGER.md#4-prüfe-den-plan)

[Werkzeuge für dein Betriebssystem](VORAUSSETZUNGEN.md) ·
[Befehle ausführen](TERMINAL.md)

Die Diagnose zeigt bei einer frischen Vorlage offene Aufgaben. Das ist normal.
Mit `./scripts/doctor.sh --verbose` erhältst du technische Details.
[Hilfe zu Meldungen](HILFE.md)

## Voraussetzungen und optionale Prüfungen

Nutze `./scripts/doctor.sh --requirements` zum Prüfen der Werkzeuge. Bash,
dirname, grep und cksum sind die Basis. Git und Ruby mit YAML sind für GitHub
und die Weiterentwicklung der Vorlage erforderlich. Die Tests benötigen
zusätzlich Standardwerkzeuge wie sed, cat, mktemp und sha256sum. Die lokale
Projektprüfung benötigt weder Git noch Ruby.

## Lokale Prüfung auf Zugangsdaten

Mit `git config --local checks.gitleaksDocker true` aktivierst du für dieses
Repository das lokale Docker-Image `ki-projekte-gitleaks:8.30.1`. Es benötigt
Git und Gitleaks 8.30.1 als Einstiegspunkt. Die Einstellung gilt für alle
Arbeitskopien desselben Git-Repositorys. Ein neuer Klon benötigt sie erneut.

Für die Vorlage führt `./scripts/check.sh --template` den Scan aus.
Im eingerichteten Projekt führt `./scripts/check.sh` dann
`./scripts/check.sh --secrets` automatisch mit aus. Der Container liest das
Projekt ohne Netzwerkzugriff und beendet sich selbst. Fehlt das lokale Image,
schlägt die Prüfung fehl. Sie lädt nichts nach.

Geprüft werden das Arbeitsverzeichnis und die Historie aller lokal verfügbaren
Git-Referenzen einschließlich der lokal bekannten Remote-Branches. Ein flacher
Klon genügt nicht. Die Ausgabe enthält keine Funddetails. Status 0 bedeutet
keine Treffer nach den verwendeten Regeln, 1 bedeutet Treffer und 2 eine
unvollständige Prüfung. Ein sauberer Scan schließt übersehene Geheimnisse
nicht aus.

Ohne lokale Docker-Aktivierung nutzt der Einzelaufruf ein installiertes
Gitleaks mit `git` und `dir` oder der älteren Schnittstelle `detect`.
Die Scanner-Abnahme verwendet nur erfundene Daten in einem temporären
Repository.

`./scripts/check.sh --help` und `./scripts/doctor.sh --help` erklären Optionen
und die [Rückgabecodes](GLOSSAR.md#prüfen-und-bereitstellen). Verwende jeweils
eine Option. Für technische Details zur gewählten Arbeitsweise nutze
`./scripts/doctor.sh --verbose`.

## Prüfungen

Starte die Befehle im Hauptverzeichnis deiner Kopie.

Die Grafik kürzt die Befehle um den Pfad `./scripts/` ab.

![Passender Befehl für jedes Prüfziel](assets/pruefungen.svg)

- `./scripts/check.sh --minimal` prüft die Grundstruktur, die mit Git erfassten
  Änderungen (Diff) in der Arbeitskopie und die Bash-Syntax der Prüfskripte und
  von `examples/*.sh`.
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

### Projektprüfung

Eine ausführbare Datei darf direkt als Programm gestartet werden. Lass deinen
Assistenten den folgenden Schritt nach Freigabe ausführen. Die Beispielbefehle
setzen voraus, dass noch keine eigene Datei existiert.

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

## Schutz des Vorlagen-Downloads

Bei `./scripts/check.sh --template` werden Dateinamen und ausgewählte
Signaturen im Arbeitsbaum und im Git-ZIP geprüft. Videodateien, Untertitel
und typische Statistikskripte gehören nicht zum Vorlagen-Download. Bilder
sind weiterhin erlaubt. Die Endung `.ts` ist auch bei TypeScript üblich und
wird wegen ihrer Verwendung für Videodateien geprüft.

Eine notwendige Ausnahme steht mit vollständigem relativen Pfad und
Begründung in `scripts/download-check-exceptions.json`. Wildcards und leere
Begründungen sind nicht zulässig. Solche Änderungen müssen sorgfältig geprüft
werden. Die Regeln erkennen nicht jedes Format oder verschleiertes Skript.
