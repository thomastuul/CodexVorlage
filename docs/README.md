# Wegweiser

## Wie fange ich an?

[Probiere ein Beispiel aus](../EINSTEIGER.md#2-probiere-das-haushaltsbuch-aus),
[starte dein erstes Projekt](ERSTES-PROJEKT.md) oder
[übernimm ein bestehendes](../prompts/uebernahme.md).

[Werkzeuge](VORAUSSETZUNGEN.md) · [Terminal](TERMINAL.md) · [Hilfe](HILFE.md) ·
[Schnellstart](../SCHNELLSTART.md)

Das [Glossar](GLOSSAR.md) erklärt die Fachbegriffe.

## Unterstützte KI-Assistenten

| Assistent      | Einbindung                                                |
| -------------- | --------------------------------------------------------- |
| OpenAI Codex   | Findet Arbeitsanleitungen (Skills) über `.agents/skills`. |
| Claude Code    | Importiert die Projektregeln über `CLAUDE.md`.            |
| Gemini CLI     | Importiert die Projektregeln über `GEMINI.md`.            |
| GitHub Copilot | Liest den Verweis in `.github/copilot-instructions.md`.   |
| Cursor         | Nutzt `AGENTS.md` direkt.                                 |
| OpenCode       | Nutzt `AGENTS.md` direkt.                                 |
| Lokale Modelle | Du übergibst die Regeln und Anleitungen manuell.          |

Du kannst [einen oder mehrere Assistenten einrichten](ASSISTENTEN.md) und später
zwischen ihnen wechseln.

## Was möchtest du tun?

- [Ein Projekt starten](../SCHNELLSTART.md) oder
  [ein bestehendes übernehmen](../prompts/uebernahme.md)
- [Die Vorlage einrichten](INITIALISIERUNG.md) und
  [Prüfungen konfigurieren](PRUEFUNGEN.md)
- [Eine Funktion planen](../prompts/funktionsauftrag.md) oder
  [Fehler eingrenzen](../prompts/fehleranalyse.md)
- [Den Assistenten wechseln](../prompts/uebergabe.md) und
  [die Arbeit fortsetzen](../prompts/bestand.md)
- [Erweiterungen auswählen](../ERWEITERUNGEN.md) oder
  [MCP einrichten](../MCP.md)
- [Checklisten nutzen](CHECKLISTS.md) oder
  [eine neue Vorlagenversion übernehmen](RELEASE.md)

## Was gehört ins eigene Projekt?

![Wie Regeln, Skills und Prompts die Umsetzung steuern](assets/projektbestandteile.svg)

**Projekt.** Fülle [Plan](PROJECT_PLAN.md) und [Architektur](ARCHITECTURE.md)
aus. Halte Entscheidungen in [decisions](decisions/README.md) fest.
[AGENTS.md](../AGENTS.md) beschreibt dauerhafte Regeln.
[Prompts](../prompts/README.md) sind Aufträge an die KI.
[Skills](../skills/README.md) sind wiederverwendbare Arbeitsanleitungen. Die
Skripte prüfen das Ergebnis.

**Optional.** Wähle nur benötigte Assistenten und Integrationen. Prüfe deren
Berechtigungen vor der Nutzung.

**Vorlage.** Grafiken, Demonstrationen und die englische Einführung dienen dem
Einstieg. Übernimm sie nur bei Bedarf in deine eigene README. Die
Vorlagenprüfung benötigt die Dateien aus
[scripts/template-files.txt](../scripts/template-files.txt). Prüfe vor dem
Aufräumen Verweise und Lizenzhinweise und bestätige Löschungen einzeln.

## Häufige Fragen

### Brauche ich Programmiererfahrung oder ein Abo?

Du kannst mit einer Idee beginnen und technische Fragen offenlassen. Für die
abschließende Prüfung solltest du das Ergebnis testen können. Die Vorlage selbst
verlangt kein Abo. Für den gewählten Dienst können Kosten entstehen.

### Geht das ohne GitHub und mit lokalen Modellen?

Ja. Wähle den lokalen Betrieb und gib dem Modell die relevanten Dateien manuell.
Welche Daten den Rechner verlassen, hängt von Modell, Werkzeugen und Diensten
ab. Teile keine Zugangsdaten oder privaten Protokolle.

### Was passiert bei einem neuen Chat?

Öffne denselben Ordner und frage „Wo stehen wir und wie geht es weiter?“ Die
Projektregeln sehen vor, dass die KI nach wesentlichen Arbeiten den Stand
festhält und ihn beim nächsten Start mit den Dateien abgleicht. Falls sie die
Regeln nicht automatisch liest, nutze den [Starttext](UEBERGABE.md#neuer-chat).
Eine [ausführliche Übergabe](../prompts/uebergabe.md) ist optional.

### Welche Systeme kommen infrage?

Die Prüfskripte benötigen Bash und Unix-Werkzeuge. Prüfe die Umgebung mit
`./scripts/doctor.sh --requirements`, unter Windows etwa in WSL.
