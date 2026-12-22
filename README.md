# KI-Projektvorlage

[![CI](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml/badge.svg)](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/thomastuul/KI-Projektvorlage)](LICENSE)
![Template](https://img.shields.io/badge/type-project%20template-blue)
![Docs](https://img.shields.io/badge/docs-deutsch-orange)

Mit dieser Vorlage kannst du ein Softwareprojekt mit einem KI-Assistenten planen,
umsetzen und prüfen. Sprache, Framework und Werkzeuge wählst du selbst.

## Unterstützte KI-Assistenten

| Assistent      | Einbindung                                              |
| -------------- | ------------------------------------------------------- |
| OpenAI Codex   | Erkennt Skills über `.agents/skills`.                   |
| Claude Code    | Importiert die Projektregeln über `CLAUDE.md`.          |
| Gemini CLI     | Importiert die Projektregeln über `GEMINI.md`.          |
| GitHub Copilot | Liest den Verweis in `.github/copilot-instructions.md`. |
| Cursor         | Nutzt `AGENTS.md` direkt.                               |
| OpenCode       | Nutzt `AGENTS.md` direkt.                               |
| Lokale Modelle | Du übergibst die Regeln und Anleitungen manuell.        |

Du kannst [einen oder mehrere Assistenten einrichten](docs/ASSISTENTEN.md)
und später zwischen ihnen wechseln.

## Geführter Einstieg

Erstelle auf GitHub über **Use this template** ein eigenes Repository oder
kopiere die Vorlage lokal. Öffne deine Kopie im KI-Assistenten deiner Wahl
und sende diesen Auftrag:

```text
Lies prompts/gefuehrte-initialisierung.md und führe mich durch das Interview.
Erkläre mir die Optionen und akzeptiere „noch offen“ als Antwort. Fasse den
Plan zusammen und ändere erst nach meiner ausdrücklichen Bestätigung Dateien.
```

Der Assistent fragt zuerst nach Zweck, Zielgruppe und dem ersten nutzbaren Ablauf.
Wenn du deine Werkzeuge schon kennst, findest du im
[Schnellstart](SCHNELLSTART.md) Auftragsschablonen für C++, Java, Web und Video.

**Nur ausprobieren?** Im [Minimal-Modus](SCHNELLSTART.md#minimal-modus)
kannst du mit einem lokalen Beispiel beginnen. Projektprüfungen, die
automatische
Prüfung auf GitHub (CI) und die Projektdokumentation richtest du später ein.

[Änderungsprotokoll](CHANGELOG.md) · [Versionierung und Migration](docs/RELEASE.md)

## Voraussetzungen und optionale Prüfungen

Nutze `./scripts/doctor.sh --requirements` zum Prüfen der Werkzeuge.
Bash, dirname, grep und cksum sind die Basis. Git und Ruby mit YAML
sind für GitHub und die Vorlagenpflege erforderlich. Die Tests benötigen
zusätzlich Standardwerkzeuge wie sed, cat, mktemp und sha256sum.
Der lokale Projektcheck benötigt weder Git noch Ruby.

Mit `./scripts/check.sh --secrets` prüft ein installiertes Gitleaks die
lokale Git-Historie und separat das Arbeitsverzeichnis. Unterstützt werden
git und dir sowie die ältere detect-Schnittstelle. Der Aufruf installiert
nichts und unterdrückt Funddetails. Status 1 bedeutet Treffer, Status 2
eine unvollständige Prüfung, etwa bei fehlender Historie. Beachte lokale
Scannerregeln und Ausschlüsse. Die Vorlagenprüfung testet bei vorhandenem
Scanner synthetische Daten in einem temporären Repository.

`./scripts/check.sh --help` und `./scripts/doctor.sh --help` erklären
Optionen und Rückgabecodes. Verwende jeweils eine Option. Für technische
Details zur Betriebsart nutze `./scripts/doctor.sh --verbose`.

## Prüfungen

Starte die Befehle im Hauptverzeichnis deiner Kopie.

- `./scripts/check.sh --minimal` prüft die Grundstruktur, den Git-Diff im
  Arbeitsbaum und die Bash-Syntax der Prüfskripte und von `examples/*.sh`.
- `./scripts/check.sh --template` prüft die Vorlage samt CI-Konfiguration.
  Diesen Befehl nutzt die mitgelieferte CI.
- `./scripts/check.sh --structure-only` genügt für reine
  Dokumentationsänderungen.
- `./scripts/doctor.sh` zeigt offene Einrichtungsschritte an und ändert nichts.
- `./scripts/check.sh` führt die Projektprüfung aus. Solange `.template-state`
  vorhanden ist, bricht sie absichtlich ab.

## Initialisierungscheckliste

Folge dem [verbindlichen Ablauf](docs/INITIALISIERUNG.md).
Wähle lokalen Betrieb oder GitHub. Für GitHub und die Vorlagenprüfung
benötigst du zusätzlich Git und Ruby mit YAML-Unterstützung.
Der lokale Projektmodus benötigt keine GitHub-Konfiguration.

### Projektcheck

Lege das ausführbare Skript `scripts/project-check.sh` an.

```bash
cp scripts/project-check.sh.example scripts/project-check.sh
chmod +x scripts/project-check.sh
```

Die Kopie bricht zunächst absichtlich ab. Ersetze ihren Inhalt durch die
Prüfbefehle deines Projekts. Das folgende Schema zeigt die Reihenfolge.
Jede Zeile mit `your-` steht für einen echten Befehl, den du einsetzen musst.

```bash
#!/usr/bin/env bash
set -euo pipefail

your-build-command
your-test-command
your-lint-command
your-format-check-command
```

## Mit KI-Assistenten arbeiten

Entferne vor dem Teilen von Logs und Prompts Schlüssel, Tokens, Passwörter,
personenbezogene Angaben und Kundendaten. Optional kannst du vor der
Veröffentlichung den lokalen Secret-Check verwenden.
Ein [ausführbares Beispiel](SCHNELLSTART.md#direkt-ausprobieren) zeigt den Einstieg.

[AGENTS.md](AGENTS.md) enthält die dauerhaften Regeln.
Für einzelne Aufträge kopierst du den passenden Textblock aus
[prompts/](prompts/) und ersetzt die Platzhalter in deiner Anfrage.
Die Vorlagen selbst bleiben wiederverwendbar.

- [Initialisierung in Teilschritten](prompts/initialisierung.md)
- [Neue Funktion](prompts/funktionsauftrag.md)
- [Fehleranalyse](prompts/fehleranalyse.md)
- [Fehlerbehebung](prompts/fehlerbehebung.md)
- [Bestand](prompts/bestand.md) und [Übernahme](prompts/uebernahme.md)
- [Architektur](prompts/architektur.md) und [Sicherheit](prompts/sicherheit.md)
- [Dokumentation](prompts/dokumentation.md) und [Abhängigkeiten](prompts/abhaengigkeiten.md)
- [Übergabe](prompts/uebergabe.md) und [Veröffentlichung](prompts/veroeffentlichung.md)
- [Strukturpflege](prompts/strukturpflege.md)
- [Prüfung ohne Änderungen](prompts/pruefung.md)

Weitere Hilfen findest du in den [Checklisten](docs/CHECKLISTS.md), den
[Arbeitsabläufen](skills/README.md), den [Erweiterungen](ERWEITERUNGEN.md)
und den [Hinweisen zu MCP](MCP.md).

## Grenzen

Die Vorlage enthält keine fertige Anwendung. Die Prüfskripte benötigen Bash,
unter Windows etwa über WSL oder Git Bash. Die [lokale Codex-Konfiguration](.codex/config.toml)
deaktiviert den Netzwerkzugriff in der Sandbox. Für GitHub gelten die Regeln
in [AGENTS.md](AGENTS.md). Externe Schreibaktionen erfordern einen ausdrücklichen
Auftrag.

## Lizenz

Diese Vorlage steht unter der [Apache License 2.0](LICENSE).

Die Nutzung der Vorlage legt die Lizenz eines daraus entstehenden Projekts
nicht fest. Übernommene Bestandteile der Vorlage unterliegen weiterhin der
Apache License 2.0 und den darin genannten Hinweispflichten.

Ein abgeleitetes Projekt kann eine eigene Lizenz wählen. In diesem Fall sollte
die Projektlizenz klar von den übernommenen Vorlagenbestandteilen getrennt
werden, zum Beispiel durch einen zusätzlichen Hinweis in der eigenen README oder
in einer separaten `NOTICE`-Datei. Du kannst die Hinweise in [AUTOR.md](AUTOR.md)
ergänzen. Die Herkunft der Vorlage sollte nachvollziehbar bleiben.

## English short summary

This German-language project template provides shared AI workflows and Bash checks.
Start with the [guided interview](prompts/gefuehrte-initialisierung.md) or
try a local example with `./scripts/check.sh --minimal`. Only the full
`./scripts/check.sh` runs your configured project checks.
