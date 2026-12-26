# Wegweiser

[English guide](English.md) · [Zur Übersicht](../README.md)

## Wie fange ich an?

- [Kennenlernen](examples/fotografie/README.md) mit einem Fotoprojekt im
  zweiten Chat
- [Neu starten](../EINSTEIGER.md) mit einer eigenen Kopie
- [Ein vorhandenes Projekt übernehmen](../prompts/uebernahme.md)
- [An einem gespeicherten Stand weiterarbeiten](../prompts/weiterarbeiten.md)
- [Hilfe bei Problemen](HILFE.md)

Wenn du unsicher bist, nutze den [gemeinsamen Startauftrag](../prompts/einsteiger.md).
Der [Projektablauf](PROJEKTABLAUF.md) zeigt, wie aus einer Idee ein
prüfbares Ergebnis wird. Das [Glossar](GLOSSAR.md) erklärt Fachbegriffe.

## Was möchtest du tun?

- [Beispiele ausprobieren](examples/README.md) oder
  [das Haushaltsbuch erweitern](ERSTES-PROJEKT.md)
- [Das Projekt einrichten](INITIALISIERUNG.md) und
  [passende Prüfungen finden](PRUEFUNGEN.md)
- [Den Plan festhalten](PROJECT_PLAN.md) und
  [Entscheidungen begründen](decisions/README.md)
- [Eine Funktion planen](../prompts/funktionsauftrag.md) oder
  [Fehler eingrenzen](../prompts/fehleranalyse.md)
- [Eine Übergabe vorbereiten](../prompts/uebergabe.md) oder
  [das Projekt abschließen](../prompts/abschluss.md)
- [Checklisten nutzen](CHECKLISTS.md) oder
  [eine neue Vorlagenversion übernehmen](RELEASE.md)

## Was gehört ins eigene Projekt?

Für eine einmalige Frage reicht der Chat. Für mehrere Sitzungen hältst du
in `docs/PROJECT_PLAN.md` das Ziel und in `docs/UEBERGABE.md` den Stand
fest. Lege auch das eigentliche Ergebnis ab, etwa ein Kapitel oder einen
Film. Für ein **Basisprojekt** prüfst du selbst, ob es zum Ziel passt.

Für die Arbeit **mit Projektprüfungen** ergänzt du
[Architektur](ARCHITECTURE.md), Werkzeuge und Tests.
[AGENTS.md](../AGENTS.md) enthält Regeln für die KI.
[Aufträge](../prompts/README.md) beschreiben einzelne Aufgaben,
[Arbeitsabläufe](../skills/README.md) die passenden Schritte.

In einer vollständigen Vorlagenkopie bleiben Herkunft und Lizenz der
übernommenen Bestandteile erhalten. Kläre vor dem Aufräumen, welche
Dateien noch gebraucht werden. Für die Vorlagenprüfung gilt die
[Dateiliste](../scripts/template-files.txt).

## Unterstützte KI-Assistenten

Die [Anleitung für Assistenten](ASSISTENTEN.md) erklärt den Zugriff mit
Codex, Claude Code, Gemini CLI, GitHub Copilot, Cursor, OpenCode und lokalen
Modellen. Wähle nur die [Erweiterungen](../ERWEITERUNGEN.md) und
[Verbindungen zu anderen Werkzeugen](../MCP.md), die du brauchst.

## Häufige Fragen

### Brauche ich Programmiererfahrung oder ein Abo?

Du kannst mit einer Idee beginnen und technische Fragen offenlassen.
Die Vorlage ist kostenlos. Für deinen KI-Dienst können Kosten entstehen.

### Geht das ohne GitHub und mit lokalen Modellen?

Ja. Öffne deine lokale Kopie und gib dem Modell bei Bedarf die relevanten
Texte. Prüfe, welche Daten durch die gewählten Dienste und Werkzeuge den
Rechner verlassen. Teile keine Zugangsdaten oder privaten Protokolle.

### Was passiert bei einem neuen Chat?

Die KI braucht Zugriff auf den tatsächlichen Stand. Öffne den Arbeitsordner
und nutze den [Starttext in der Übergabe](UEBERGABE.md).
Ohne Zugriff übergibst du selbst die bereinigten Notizen und Arbeitsproben.
Eine geprüfte Sicherung schützt zusätzlich vor dem Verlust deiner Dateien.

### Welche Systeme kommen infrage?

Zum Lesen und Schreiben genügt ein Texteditor. Für das
[Haushaltsbuch](../EINSTEIGER.md#2-probiere-das-haushaltsbuch-aus)
brauchst du einen Browser. Nur für die Prüfskripte brauchst du Bash und
weitere [Werkzeuge](VORAUSSETZUNGEN.md). [Terminalhilfe](TERMINAL.md)
