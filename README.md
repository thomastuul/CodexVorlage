# Codex-Projektvorlage

[![CI](https://github.com/thomastuul/CodexVorlage/actions/workflows/ci.yml/badge.svg)](https://github.com/thomastuul/CodexVorlage/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/thomastuul/CodexVorlage)](LICENSE)
![Template](https://img.shields.io/badge/type-project%20template-blue)
![Docs](https://img.shields.io/badge/docs-deutsch-orange)

Mit dieser Vorlage kannst du ein Softwareprojekt mit Codex planen, umsetzen
und prüfen. Sprache, Framework und Werkzeuge wählst du selbst.

## Geführter Einstieg

Erstelle auf GitHub über **Use this template** ein eigenes Repository oder
kopiere die Vorlage lokal. Öffne deine Kopie in Codex und sende diesen Auftrag:

```text
Lies prompts/gefuehrte-initialisierung.md und führe mich durch das Interview.
Erkläre mir die Optionen und akzeptiere „noch offen“ als Antwort. Fasse den
Plan zusammen und ändere erst nach meiner ausdrücklichen Bestätigung Dateien.
```

Codex fragt zuerst nach Zweck, Zielgruppe und dem ersten nutzbaren Ablauf.
Wenn du deine Werkzeuge schon kennst, findest du im
[Schnellstart](SCHNELLSTART.md) ausgefüllte Aufträge für C++, Java, Web und Video.

**Nur ausprobieren?** Im [Minimal-Modus](SCHNELLSTART.md#minimal-modus)
kannst du mit einem lokalen Beispiel beginnen. Projektprüfungen, die automatische
Prüfung auf GitHub (CI) und die Projektdokumentation richtest du später ein.

## Prüfungen

Starte die Befehle im Hauptverzeichnis deiner Kopie.

- `./scripts/check.sh --minimal` prüft die Grundstruktur, den Git-Diff im
  Arbeitsbaum und die Bash-Syntax der Prüfskripte und von `examples/*.sh`.
- `./scripts/check.sh --template` prüft die Vorlage samt CI-Konfiguration.
  Diesen Befehl nutzt die mitgelieferte CI.
- `./scripts/check.sh --structure-only` genügt für reine Dokumentationsänderungen.
- `./scripts/doctor.sh` zeigt offene Einrichtungsschritte an und ändert nichts.
- `./scripts/check.sh` führt die Projektprüfung aus. Solange `.template-state`
  vorhanden ist, bricht sie absichtlich ab.

## Initialisierungscheckliste

Wenn du die Kopie selbst einrichtest, gehe diese Schritte einmal durch.

1. Lege Projektname, Zweck, Laufzeit, Werkzeuge und Abhängigkeiten fest.
   Passe die README und die Pfade für Code, Tests und Beispiele in
   [AGENTS.md](AGENTS.md) an.
2. Ersetze die Platzhalter `[…]` in [Architektur](docs/ARCHITECTURE.md) und
   [Projektplan](docs/PROJECT_PLAN.md). Ein [Muster](docs/examples/PROJECT_PLAN.example.md)
   zeigt den möglichen Umfang.
3. Richte den [Projektcheck](#projektcheck) ein.
4. Ergänze die benötigten Werkzeuge in [ci.yml](.github/workflows/ci.yml)
   und ersetze dort `./scripts/check.sh --template` durch `./scripts/check.sh`.
5. Führe `./scripts/doctor.sh` aus. Wenn nur noch `.template-state` offen ist,
   entferne diese Datei. Führe anschließend `./scripts/doctor.sh` und
   `./scripts/check.sh` aus. Beide müssen erfolgreich sein.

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

## Mit Codex arbeiten

[AGENTS.md](AGENTS.md) enthält die dauerhaften Regeln.
Für einzelne Aufträge kopierst du den passenden Textblock aus
[prompts/](prompts/) und ersetzt die Platzhalter in deiner Anfrage.
Die Vorlagen selbst bleiben wiederverwendbar.

- [Initialisierung in Teilschritten](prompts/initialisierung.md)
- [Neue Funktion](prompts/funktionsauftrag.md)
- [Fehleranalyse](prompts/fehleranalyse.md)
- [Strukturpflege](prompts/strukturpflege.md)
- [Prüfung ohne Änderungen](prompts/pruefung.md)

Weitere Hilfen findest du in den [Checklisten](docs/CHECKLISTS.md), den
[Codex-Arbeitsabläufen](.codex/skills/), den [Erweiterungen](ERWEITERUNGEN.md)
und den [Hinweisen zu MCP](MCP.md).

## Grenzen

Die Vorlage enthält keine fertige Anwendung. Die Prüfskripte benötigen Bash,
unter Windows etwa über WSL oder Git Bash. Die [lokale Konfiguration](.codex/config.toml)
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

This German-language project template provides Codex workflows and Bash checks.
Start with the [guided interview](prompts/gefuehrte-initialisierung.md) or
try a local example with `./scripts/check.sh --minimal`. Only the full
`./scripts/check.sh` runs your configured project checks.
