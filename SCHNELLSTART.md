# Schnellstart mit KI-Assistenten

[Beispiel kennenlernen](docs/examples/fotografie/README.md) ·
[Neu starten](EINSTEIGER.md) · [Bestehendes übernehmen](prompts/uebernahme.md) ·
[Fortsetzen](prompts/weiterarbeiten.md) · [Hilfe](docs/HILFE.md)

## Geführter Einstieg

Öffne eine [eigene Kopie](EINSTEIGER.md#1-hol-dir-eine-eigene-kopie).
Beschreibe dein Vorhaben frei oder sende den gemeinsamen Startauftrag.

```text
Lies prompts/einsteiger.md und führe mich durch den passenden Einstieg.
Stelle mir jeweils nur eine Frage. Ändere erst nach meiner ausdrücklichen
Bestätigung etwas.
```

[Ohne Dateizugriff den Auftrag selbst einfügen](prompts/einsteiger.md) ·
[Assistenten auswählen](docs/ASSISTENTEN.md)

Der [Projektablauf](docs/PROJEKTABLAUF.md) führt durch acht Phasen.
Du kannst bei der passenden Phase einsteigen.

1. **Einstieg** – Kläre, wo du stehst.
2. **Verstehen** – Beschreibe das Ziel und was erhalten bleiben muss.
3. **Planen** – Vereinbare ein erstes Ergebnis und die Abnahme.
4. **Einrichten** – Wähle eine passende Ablage und gib den Umfang frei.
5. **Umsetzen** – Erstelle gemeinsam mit der KI einen Entwurf.
6. **Prüfen** – Vergleiche ihn mit dem Ziel und entscheide über die Fassung.
7. **Sichern** – Halte den Stand fest und prüfe deine Sicherung.
8. **Abschließen** – Bestätige das Ergebnis oder vereinbare die Fortsetzung.

Eine einmalige Aufgabe kann ganz im Chat bleiben. Wiederhole für weitere
Etappen die Schritte 5 bis 7. Standardmäßig führt dich die KI durch jeden
Schritt. Du kannst sie auch **selbstständig** ein vereinbartes Arbeitspaket
oder **weitgehend autonom** mehrere Etappen bearbeiten lassen. Die Grenzen
deiner Freigabe bleiben bestehen.

## Wenn die Werkzeugwahl noch unklar ist

Beginne beim gewünschten Ergebnis. Für ein **Basisprojekt** reichen
Projektplan, Übergabe und eine fachliche Prüfung. Eine komplette Kopie
richtest du mit der [Anleitung zur Einrichtung](docs/INITIALISIERUNG.md)
ein. Dafür brauchst du im Basisprojekt weder Bash noch Git.

Für ein Projekt **mit Projektprüfungen** vereinbart ihr zusätzlich die
Werkzeuge, wiederholbare Tests und den Betrieb lokal oder auf GitHub.
Teste einen gültigen und einen absichtlich fehlerhaften Fall in getrennten
Kopien. Prüfe den Nachweis, bevor du den Abschluss der Einrichtung freigibst.
[Prüfanleitung](docs/PRUEFUNGEN.md) · [Glossar](docs/GLOSSAR.md)

In einer vollständigen Kopie prüfst du bei beiden Varianten die erste
Übergabe. Gib das Entfernen von `.template-state` erst nach den vereinbarten
Prüfungen gesondert frei. Prüfe danach erneut den eingerichteten Stand.

Die folgenden Beispiele ergänzen den Startauftrag. Ersetze die Details
durch deine eigenen. Ungeklärtes kann offenbleiben.

## Buchprojekt

„Ich schreibe einen Reiseführer für Familien. Plane eine erste Seite mit
einer kurzen Route und einer Alternative bei Regen. Prüfe mit mir, ob jemand
anhand des Texts Start, Ziel und beide Wege findet. Lass die übrigen Kapitel
noch offen.“

## Videoprojekt

„Ich möchte sechs Fotolektionen produzieren. Plane ein Drehbuch für eine
Minute. Vor dem Dreh will ich die Übung mit einer Testperson ausprobieren.
Erzeuge noch keine Medien.“

[Zum Drehbuch und der Übergabe](docs/examples/fotografie/README.md)

## Kombiniertes Projekt

„Zum Buch soll es kurze Videos und eine Webseite geben. Plane zuerst
eine gemeinsame Übung. Zeige mir, was im Buch schon feststehen muss, bevor
wir filmen. Prüfen wir anschließend gemeinsam, ob Text, Film und Webseite
dieselben Schritte zeigen.“

## C++-Projekt

„Plane ein lokales C++-Programm, das eine Textdatei einliest und Zeilen
zählt. Berücksichtige eine leere und eine fehlende Datei. Prüfe vorhandene
Compiler und schlage bei Bedarf einen C++-Standard, Buildsystem und
Testwerkzeuge vor. Installiere nichts.“

## Java-Projekt

„Plane eine lokale Aufgabenliste in Java. Die erste Version soll Aufgaben
anlegen und als erledigt markieren können. Prüfe, was mit einem leeren
Titel passiert. Kläre Java-Version, Buildsystem und Tests. Größere
Frameworks bleiben vorerst außen vor.“

## Webentwicklungs-Projekt

„Plane eine lokale Browserseite für Ausgaben. Nach zwei Eingaben soll
die Summe stimmen. Ein negativer Betrag darf sie nicht verändern.
Erkläre Datenhaltung und Tests. Noch kein Server und kein Benutzerkonto.“

[Zum Haushaltsbuch](docs/ERSTES-PROJEKT.md)

## Minimal-Modus

Dies ist ein **optionaler Bash-Versuch** vor der technischen Einrichtung.
Öffne ein [Terminal](docs/TERMINAL.md) im obersten Ordner der entpackten
Vorlage. Die Skripte müssen ausführbar sein.

```bash
./scripts/check.sh --minimal
```

Bei vorhandener `.template-state` prüft der Befehl die Grundstruktur,
Bash-Syntax und gegebenenfalls Git-Änderungen. Er startet keine Projekttests.
Ohne Option meldet `./scripts/check.sh` bis zum Abschluss der Einrichtung
einen Fehler. Lass die Kennzeichnung während des Versuchs bestehen.

## Direkt ausprobieren

Das [Bash-Beispiel](docs/examples/minimal/gruss.sh) soll Ada begrüßen und
bei einem fehlenden Namen mit Code 2 enden. Der
[Verhaltenstest](docs/examples/minimal/test.sh) prüft beide Fälle.

```bash
./docs/examples/minimal/gruss.sh Ada
./docs/examples/minimal/test.sh
```

Du erhältst „Hallo, Ada!“ und „Beide Fälle erfolgreich.“ Probiere separat
eine falsche Erwartung aus. Dieser Test muss mit Code 1 scheitern.

```bash
./docs/examples/minimal/test.sh "Hallo, Max!"
```

Die Meldung „Unerwartete Ausgabe: Hallo, Ada!“ ist beabsichtigt, denn der
Test erwartet Max. Die Beispiele verändern keine Projektdateien.

Bei der Weiterentwicklung der Vorlage prüfst du sie mit
`./scripts/check.sh --template`. Auch in einer entpackten Kopie ohne
Git-Historie brauchst du dafür unter anderem Git, Python 3 und Ruby mit YAML.
[Voraussetzungen](docs/VORAUSSETZUNGEN.md)
