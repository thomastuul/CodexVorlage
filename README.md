# KI-Projektvorlage

**Von der ersten Idee zum geprüften Softwareprojekt.**

Dein KI-Assistent fragt nach, bevor er programmiert. Gemeinsam haltet ihr Ziele,
Entscheidungen und Tests im Projekt fest. So kann auch ein anderer Assistent im
nächsten Chat die Arbeit fortsetzen.

[Projekt starten](#projekt-starten) · [Beispiele](#beispiele) ·
[Dokumentation](docs/README.md) · [Glossar](docs/GLOSSAR.md) ·
[English](docs/English.md)

![Vom Interview über den Projektplan und die Umsetzung zum Test](docs/assets/ablauf.svg)

Für Codex, Claude Code, Gemini CLI, GitHub Copilot, Cursor, OpenCode und lokale
Modelle. [Assistenten einrichten](docs/ASSISTENTEN.md)

## Projekt starten

1. Erstelle über **Use this template** ein Repository (Projektordner mit
   Versionsverwaltung) oder arbeite in einer lokalen Kopie.
2. Öffne die Kopie in deinem KI-Assistenten und sende diesen Auftrag.

```text
Lies prompts/gefuehrte-initialisierung.md und führe mich durch das Interview.
Erkläre mir die Optionen und akzeptiere „noch offen“ als Antwort. Fasse den
Plan zusammen und ändere erst nach meiner ausdrücklichen Bestätigung Dateien.
```

Prüfe den Plan und entscheide, was umgesetzt werden soll.

**Eingesetzte Technologien schon bekannt?** Im [Schnellstart](SCHNELLSTART.md)
findest du Aufträge für C++, Java, Web und Video sowie einen Minimal-Modus.

## Beispiele

> **Du** · Ich möchte meine Ausgaben erfassen.
>
> **KI** · Was möchtest du direkt nach dem ersten Eintrag sehen?
>
> **Du** · Die Gesamtsumme. Speichern kann später kommen.

[Haushaltsbuch](docs/examples/README.md#haushaltsbuch) ·
[Dateien sortieren](docs/examples/README.md#dateien-sortieren) ·
[Aufgaben über eine Schnittstelle (API) abrufen](docs/examples/README.md#aufgaben-api)

[Ausführbares Bash-Beispiel](SCHNELLSTART.md#direkt-ausprobieren) zum
Ausprobieren. Du siehst, wie ein erfolgreicher Test aussieht und wie der Test
auf eine absichtlich falsche Erwartung reagiert.

## Checkliste zur Projekteinrichtung

- [Projekt planen und zwischen lokalen Prüfungen und GitHub wählen](docs/INITIALISIERUNG.md)
- [Werkzeuge und Projektprüfungen einrichten](docs/PRUEFUNGEN.md)
- [Auftrag auswählen](prompts/README.md) und
  [Arbeitsablauf prüfen](skills/README.md)

`./scripts/check.sh --minimal` prüft die Grundstruktur. Erst
`./scripts/check.sh` führt deine Projektprüfungen aus. Solange `.template-state`
vorhanden ist, bricht dieser Aufruf absichtlich ab.

## Grenzen und Sicherheit

Die Vorlage enthält keine fertige Anwendung. Die Skripte benötigen Bash. Teile
keine Geheimnisse oder personenbezogenen Daten mit dem Assistenten. Die lokale
Codex-Konfiguration deaktiviert Netzwerkzugriffe in der abgeschirmten
Arbeitsumgebung (Sandbox). Änderungen an externen Systemen erfordern einen
ausdrücklichen Auftrag.

[Häufige Fragen](docs/README.md#häufige-fragen) · [Mitmachen](CONTRIBUTING.md) ·
[Änderungen](CHANGELOG.md) · [Umstieg auf eine neue Version](docs/RELEASE.md)

## Lizenz

Diese Vorlage steht unter der [Apache License 2.0](LICENSE).

Die Nutzung der Vorlage legt die Lizenz eines daraus entstehenden Projekts nicht
fest. Übernommene Bestandteile der Vorlage unterliegen weiterhin der Apache
License 2.0 und den darin genannten Hinweispflichten.

Ein abgeleitetes Projekt kann eine eigene Lizenz wählen. In diesem Fall sollte
die Projektlizenz klar von den übernommenen Vorlagenbestandteilen getrennt
werden, zum Beispiel durch einen zusätzlichen Hinweis in der eigenen README oder
in einer separaten `NOTICE`-Datei. Du kannst die Hinweise in
[AUTOR.md](AUTOR.md) ergänzen. Die Herkunft der Vorlage sollte nachvollziehbar
bleiben.

[![CI](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml/badge.svg)](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/thomastuul/KI-Projektvorlage)](LICENSE)
