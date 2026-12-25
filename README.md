# KI-Projektvorlage

**Neuer Chat. Gleiches Projekt.**

Plane mit KI eine Videoreihe, schreibe ein Buch oder entwickle Software.
Auch bei umfangreichen Projekten behältst du den Überblick. Ziele,
Entscheidungen und nächste Schritte stehen im Projektordner – über viele
Chats und KI-Assistenten hinweg.

**Kostenlos und Open Source** · Für KI-Dienste können Kosten anfallen.

[**Projektwebseite**](https://thomastuul.github.io/KI-Projektvorlage/) ·
[Eigenes Projekt starten](#projekt-starten) · [English](docs/English.md)

[**▶ Video ansehen · 1:24 Min.**][video]

[![Im neuen Chat fragt die KI, welches Projekt gemeint ist.][standbild]][video]

Am Beispiel einer Videoreihe siehst du, wie du deinen Plan im Projektordner
festhältst und im nächsten Chat mit der Übergabe weiterarbeitest.

[video]: https://thomastuul.github.io/KI-Projektvorlage/#video
[standbild]: docs/assets/video.jpg

## Was macht diese Vorlage besonders?

- **Einfach anfangen.** Beschreibe deine Idee in eigenen Worten.
- **In deinem Tempo planen.** Lass Entscheidungen offen, bis du mehr weißt.
- **Selbst entscheiden.** Der Startauftrag fordert die KI auf, vor Änderungen
  auf deine Zustimmung zu warten.
- **Projektwissen bewahren.** Halte Ziele, Entscheidungen und offene Aufgaben im
  Projektordner fest.
- **KI-Assistenten wechseln.** Der gespeicherte Projektstand hilft auch beim
  Wechsel von Codex zu Claude Code.
- **Ergebnisse überprüfen.** Prüfe nach jeder Etappe, ob du das vereinbarte Ziel
  erreicht hast.

[Hilfe](docs/HILFE.md) · [Glossar](docs/GLOSSAR.md) ·
[Technischer Schnellstart](SCHNELLSTART.md)

## Was möchtest du tun?

1. [Ein Beispiel ausprobieren](#beispiele) – im Browser, ohne Terminal.
2. [Mein erstes Projekt starten](#projekt-starten) – mit einem geführten
   Gespräch.
3. [Bestehendes Projekt übernehmen](prompts/uebernahme.md) – zuerst nur
   vergleichen.

![Drei Wege zum Einstieg](docs/assets/einstieg.svg)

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

### Beispielgespräch zur Planung einer Videoreihe

**Du** – Ich möchte sechs Lernvideos zur Fotografie produzieren.

**KI** – Für wen ist die Reihe gedacht?

**Du** – Für Menschen, die ihre erste Kamera gekauft haben.

**KI** – Dann könnten wir mit einer Pilotfolge zum Scharfstellen beginnen.
Was sollen die Zuschauer danach selbst ausprobieren können?

**Du** – Sie sollen eine Person vor einem unscharfen Hintergrund fotografieren.

Halte dieses Ziel im Projektordner fest. Prüfe nach dem ersten Schnitt, ob
die Anleitung zum Nachmachen reicht. Übernimm den Aufbau erst danach für
die übrigen fünf Folgen.

### Neuer Chat oder anderer Assistent?

Öffne denselben Projektordner und frage **„Wo stehen wir und wie geht es
weiter?“** Ein Assistent mit Dateizugriff, der die Projektregeln befolgt, liest
den [Projektstand](docs/UEBERGABE.md) und vergleicht ihn mit den Dateien. Nach
wesentlichen Arbeiten aktualisiert er den Stand selbstständig.

Eine [ausführliche Übergabe](prompts/uebergabe.md) kannst du zusätzlich
anfordern. Ohne Dateizugriff gibst du den bereinigten Text selbst weiter.

![Vom ersten Chat über den Projektordner zum nächsten Chat](docs/assets/chatwechsel.svg)

## Beispiele

[Eine Videoreihe planen](SCHNELLSTART.md#videoprojekt) – kläre Zielgruppe,
Drehbuch und Produktion, bevor du die erste Folge erstellst.

**Mini-Beispiel Haushaltsbuch** – hier übst du nur einen Schritt der
Projektarbeit. Prüfe, ob das Ergebnis deiner Erwartung entspricht.

[Entpacke deine Kopie](EINSTEIGER.md#1-hol-dir-eine-eigene-kopie). Öffne
`docs/examples/haushalt.html` per Doppelklick im Browser. Gib `12,50` und `0,10`
nacheinander ein und klicke jeweils auf **Eintragen**. Siehst du **12,60 €**?
Beim Neuladen beginnt die Summe wieder bei null.

[Erweitere das Haushaltsbuch mit einer KI](docs/ERSTES-PROJEKT.md) ·
[Weitere Beispiele](docs/examples/README.md)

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

Bei der [Einrichtung](docs/INITIALISIERUNG.md) zieht der Lizenztext der Vorlage
in der Projektkopie nach `LICENSES/KI-Projektvorlage-Apache-2.0.txt` um. Die
[Angaben zur Herkunft der Vorlage](AUTOR.md) stehen dann in `docs/HERKUNFT.md`.
Du entscheidest unabhängig davon, welche Lizenz deine eigenen Inhalte erhalten
und wer genannt wird. Beides kann zunächst offenbleiben.

[![CI](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml/badge.svg)](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/thomastuul/KI-Projektvorlage)](LICENSE)

Die Projektwebseite und ihre Videos werden getrennt von dieser Vorlage gepflegt.
Der ZIP-Download auf GitHub enthält die Vorlage aus dem Hauptbranch.
Die Reichweitenanalyse wird separat verwaltet.
