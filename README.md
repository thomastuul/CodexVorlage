# KI-Projektvorlage

**Neuer Chat. Gleiches Projekt.** Dein Projektordner hält fest, was du
erreichen willst, was schon funktioniert und was als Nächstes ansteht.
So kannst du mit einer KI einen Brief entwerfen, ein Buch schreiben, eine
Videoreihe planen oder eine Lernplattform mit Videos und Software entwickeln.

[English](docs/English.md) ·
[Projektwebseite][site] ·
[Video ansehen · 1:24 Min.][video]

## Was möchtest du tun?

1. **[Kennenlernen](docs/examples/fotografie/README.md)** – Probiere einen
   Chatwechsel mit einem fertigen Drehbuchentwurf aus.
2. **[Neu starten](EINSTEIGER.md)** – Von der eigenen Idee zum ersten Ergebnis.
3. **[Ein Projekt übernehmen](prompts/uebernahme.md)** – Vergleiche die Vorlage
   mit deinem bisherigen Ordner, bevor du etwas änderst.
4. **[Fortsetzen](prompts/weiterarbeiten.md)** – Finde den letzten bestätigten
   Stand und den nächsten Schritt.
5. **[Hilfe bekommen](docs/HILFE.md)** – Grenze ein Problem ein.

## Projekt starten

Für einen kurzen Versuch genügt ein Satz im Chat. „Schlage mir zwei
Überschriften für ein Kapitel über Fotografie vor.“ Wähle eine aus und
du bist fertig.

Für mehrere Sitzungen öffne
[deine entpackte Kopie](EINSTEIGER.md#1-hol-dir-eine-eigene-kopie)
im KI-Assistenten. Beschreibe dein Anliegen in eigenen Worten oder kopiere
diesen Auftrag. Er funktioniert für alle fünf Wege.

```text
Lies prompts/einsteiger.md und führe mich durch den passenden Einstieg.
Stelle mir jeweils nur eine Frage. Ändere erst nach meiner ausdrücklichen
Bestätigung etwas.
```

Ohne Dateizugriff kopierst du den [Startauftrag](prompts/einsteiger.md)
in den Chat und speicherst die Ergebnisse selbst. Ein **Basisprojekt**
beginnt ohne Installation, Bash oder Git.

### Beispielgespräch zur Planung einer Videoreihe

**Du** – Ich möchte sechs kurze Fotolektionen erstellen.

**KI** – Wer soll sie sehen?

**Du** – Menschen mit ihrer ersten Kamera.

**KI** – Was sollen sie nach der ersten Minute selbst ausprobieren können?

[So wird aus der Idee ein Drehbuch](docs/examples/fotografie/PILOT.md)

### Neuer Chat oder anderer Assistent?

Öffne denselben Ordner und frage „Wo stehen wir und wie geht es weiter?“
Die KI soll Plan, Übergabe und Entscheidungen mit den tatsächlichen Dateien
vergleichen. [So prüfst du die Antwort](docs/examples/fotografie/README.md).

## Was macht diese Vorlage besonders?

Du beginnst **geführt**. Auf Wunsch arbeitet die KI **selbstständig** oder
**weitgehend autonom** innerhalb deiner Freigabe. Für eine einmalige Aufgabe
genügen wenige Notizen. Bei einem laufenden Projekt kannst du jede Etappe
einzeln prüfen, sichern und abschließen. [Der Projektablauf](docs/PROJEKTABLAUF.md)

## Beispiele

[![Im neuen Chat fragt die KI, welches Projekt gemeint ist.][standbild]][video]

[site]: https://ki-projektvorlage.boersenfundament.de/#utm_source=github&utm_campaign=release_2_0_0&utm_content=de_readme
[video]: https://ki-projektvorlage.boersenfundament.de/#anchor=video&utm_source=github&utm_campaign=release_2_0_0&utm_content=de_readme
[standbild]: docs/assets/video.jpg

[Haushaltsbuch im Browser ausprobieren](EINSTEIGER.md#2-probiere-das-haushaltsbuch-aus)
· [Erste eigene Anwendung](docs/ERSTES-PROJEKT.md) ·
[Weitere Beispiele](docs/examples/README.md)

## Für erfahrene Benutzer

[Schnellstart](SCHNELLSTART.md) · [Assistenten](docs/ASSISTENTEN.md) ·
[Dokumentation](docs/README.md) · [Erweiterungen](ERWEITERUNGEN.md) ·
[MCP](MCP.md) · [Versionswechsel](docs/RELEASE.md)

## Checkliste zur Projekteinrichtung

- [Projektart, Umfang und Arbeitsweise vereinbaren](docs/PROJEKTABLAUF.md).
- [Einrichtung als Basisprojekt oder mit Projektprüfungen wählen](docs/INITIALISIERUNG.md).
- [Ergebnis prüfen](docs/PRUEFUNGEN.md) und [Stand festhalten](docs/UEBERGABE.md).
- In einer vollständigen Kopie das Entfernen von `.template-state` erst
  nach den [Prüfungen gesondert freigeben](docs/INITIALISIERUNG.md#3-abschluss).

## Grenzen und Sicherheit

Die Vorlage ist kostenlos. KI-Dienste können Geld kosten und Daten übertragen.
[Schütze vertrauliche Angaben](EINSTEIGER.md#was-darf-ich-weitergeben).
Installationen, Veröffentlichungen und andere externe Änderungen benötigen
deine ausdrückliche Zustimmung.

[Häufige Fragen](docs/README.md#häufige-fragen) · [Mitmachen](CONTRIBUTING.md) ·
[Änderungen](CHANGELOG.md)

## Lizenz

Die [Apache License 2.0](LICENSE) gilt für die Vorlage und übernommene
Bestandteile. Bei der [Einrichtung](docs/INITIALISIERUNG.md) erhält die
Vorlagenlizenz in der Kopie den eigenen Platz
`LICENSES/KI-Projektvorlage-Apache-2.0.txt`. Die [Herkunftsangaben](AUTOR.md)
stehen dann in `docs/HERKUNFT.md`. Über Lizenz und Namensnennung für deine
eigenen Inhalte entscheidest du getrennt. Beides kann offenbleiben.

[![CI](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml/badge.svg)](https://github.com/thomastuul/KI-Projektvorlage/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/thomastuul/KI-Projektvorlage)](LICENSE)

Die Projektwebseite, ihre Filme und die Reichweitenanalyse werden getrennt
gepflegt. Der ZIP-Download auf GitHub enthält die Vorlage aus dem Hauptbranch.
