# KI-Projektvorlage

**Von der ersten Idee zum geprüften Softwareprojekt.**

[Projektwebseite mit Live-Demo](https://thomastuul.github.io/KI-Projektvorlage/)

Dein KI-Assistent fragt nach, bevor er programmiert. Gemeinsam haltet ihr Ziele,
Entscheidungen und Tests im Projekt fest. So kann auch ein anderer Assistent im
nächsten Chat die Arbeit fortsetzen.

**Noch nie programmiert?** Beschreibe deine Idee in eigenen Worten. Du kannst
direkt mit einem Beispiel beginnen. Die Wahl der Werkzeuge darf warten.

[Schritt für Schritt zum ersten eigenen Programm](EINSTEIGER.md) ·
[Hilfe](docs/HILFE.md) · [Glossar](docs/GLOSSAR.md) · [English](docs/English.md)

## Was möchtest du tun?

1. [Ein Beispiel ausprobieren](#beispiele) – im Browser, ohne Terminal.
2. [Mein erstes Projekt starten](#projekt-starten) – mit einem geführten
   Gespräch.
3. [Bestehendes Projekt übernehmen](prompts/uebernahme.md) – zuerst nur
   vergleichen.

![Drei Wege zum Einstieg](docs/assets/einstieg.svg)

## Beispiele

**Haushaltsbuch** –
[Entpacke deine Kopie](EINSTEIGER.md#1-hol-dir-eine-eigene-kopie). Öffne
`docs/examples/haushalt.html` per Doppelklick im Browser. Gib `12,50` und `0,10`
nacheinander ein und klicke jeweils auf **Eintragen**. Siehst du **12,60 €**?
Beim Neuladen beginnt die Summe wieder bei null.

[Erweitere das Haushaltsbuch mit einer KI](docs/ERSTES-PROJEKT.md) ·
[Weitere Beispiele](docs/examples/README.md)

## Projekt starten

Öffne [deine Kopie](EINSTEIGER.md) im [KI-Assistenten](docs/ASSISTENTEN.md).
Kopiere den Auftrag in den Chat und ergänze deine Idee.

```text
Lies prompts/einsteiger.md und führe mich durch das Interview.
Stelle jeweils eine Frage und akzeptiere „noch offen“.
Fasse den Plan zusammen. Ändere erst nach meiner ausdrücklichen
Bestätigung Dateien. Meine Idee ist […]
```

Prüfe, was du anschließend ausprobieren kannst und was mit deinen Daten
passiert.

![Vom Interview über den Projektplan und die Umsetzung zum Test](docs/assets/ablauf.svg)

## Für erfahrene Benutzer

**Eingesetzte Technologien schon bekannt?** Der [Schnellstart](SCHNELLSTART.md)
enthält Aufträge für C++, Java, Web und Video sowie den Minimal-Modus und ein
[Bash-Beispiel](SCHNELLSTART.md#direkt-ausprobieren).

[Dokumentation](docs/README.md) · [Erweiterungen](ERWEITERUNGEN.md) ·
[MCP](MCP.md) · [GitHub und Versionswechsel](docs/RELEASE.md)

Für Codex, Claude Code, Gemini CLI, GitHub Copilot, Cursor, OpenCode und lokale
Modelle. [Assistenten einrichten](docs/ASSISTENTEN.md)

## Checkliste zur Projekteinrichtung

- [Projekt planen und zwischen lokalen Prüfungen und GitHub wählen](docs/INITIALISIERUNG.md)
- [Werkzeuge und Projektprüfungen einrichten](docs/PRUEFUNGEN.md)
- [Auftrag auswählen](prompts/README.md) und
  [Arbeitsablauf prüfen](skills/README.md)

`./scripts/check.sh --minimal` prüft die Grundstruktur. Erst
`./scripts/check.sh` führt deine Projektprüfungen aus. Solange `.template-state`
vorhanden ist, bricht dieser Aufruf absichtlich ab.

## Grenzen und Sicherheit

Die Vorlage enthält Beispiele.
[So schützt du deine Daten](EINSTEIGER.md#was-darf-ich-weitergeben). Die Skripte
benötigen Bash. Teile keine Geheimnisse oder personenbezogenen Daten mit dem
Assistenten. Die lokale Codex-Konfiguration deaktiviert Netzwerkzugriffe in der
abgeschirmten Arbeitsumgebung (Sandbox). Änderungen an externen Systemen
erfordern einen ausdrücklichen Auftrag.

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
