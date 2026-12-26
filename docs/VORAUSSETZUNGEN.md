# Was brauche ich?

| Ziel                      | Dafür brauchst du                               |
| ------------------------- | ----------------------------------------------- |
| Vorlage kennenlernen      | Einen Browser                                   |
| Haushaltsbuch öffnen      | Browser und entpackte Beispieldatei             |
| Idee besprechen           | Einen KI-Chat                                   |
| Basisprojekt fortsetzen   | Ordner und Editor oder KI mit Dateizugriff      |
| Dateien ändern und testen | KI mit Zugriff oder manuelle Hilfe              |
| Prüfskripte ausführen     | Bash und passende Systemwerkzeuge               |
| Eigenes GitHub-Projekt    | Konto, für Prüfungen auch Git und Ruby mit YAML |

[Beispieldatei entpacken](../EINSTEIGER.md#1-hol-dir-eine-eigene-kopie) ·
[Werkzeuge für den gewählten Modus](PRUEFUNGEN.md)

Du kannst hier aufhören, sobald du dein Ziel erreicht hast. Die Vorlage
installiert keine Programme. Kläre vor der Auswahl eines Assistenten, ob dein
Konto dafür genügt, was die Nutzung kostet und welche Daten übertragen werden.

## Projektordner ohne Terminal

Für ein Basisprojekt kannst du die Dateien mit der Endung `.md` in einem
Texteditor lesen und bearbeiten. Bewahre die Dateinamen und die Ordnerstruktur.
Prüfe nach dem Speichern, ob sich die Datei wieder öffnen lässt. Wenn dein
Assistent keine Dateien bearbeiten kann, nimm seinen Text zunächst im Chat
entgegen. Für eine einzelne Aufgabe kannst du dort bleiben.

Die folgenden Betriebssystemhinweise zu Bash betreffen nur die Prüfskripte.

## Windows

Entpacke das ZIP über „Alle extrahieren“. Zum Ausprobieren genügt der Browser.
Für die Skripte öffne eine bereits eingerichtete Linux-Umgebung wie Ubuntu in
WSL. In einem normalen PowerShell-Fenster laufen die gezeigten Bash-Befehle
nicht direkt. Fehlt WSL, prüfe zuerst die
[Voraussetzungen und Installationsschritte von Microsoft](https://learn.microsoft.com/de-de/windows/wsl/install).
Die Einrichtung kann Administratorrechte und einen Neustart erfordern. Öffne
danach die Linux-App. Ein Windows-Laufwerk wie C: findest du dort normalerweise
unter `/mnt/c`.

## Linux

Entpacke das ZIP im Dateimanager. Öffne im Projektordner über das Kontextmenü
ein Terminal, falls angeboten. Alternativ starte „Terminal“ über die
Anwendungssuche. Prüfe die Werkzeuge wie unten beschrieben. Lass dir für
fehlende Pakete die Schritte für deine Distribution zeigen.

## macOS

Entpacke das ZIP per Doppelklick. Öffne „Terminal“ über Spotlight oder unter
„Programme → Dienstprogramme“.
[Apple erklärt den Terminalstart](https://support.apple.com/de-de/guide/terminal/apd5265185d-f365-44cb-8b09-71a064a42125/mac).
Die Skripte verwenden Bash. Für Vorlagentests können zusätzliche GNU-Werkzeuge
wie `sha256sum` nötig sein. Lass die tatsächlich vorhandenen Befehle und ihre
Kompatibilität prüfen.

## Werkzeuge prüfen lassen

Kopiere diesen Auftrag in den Chat, wenn der Assistent auf deinen Rechner
zugreifen darf.

```text
Prüfe nur lesend, ob du im richtigen Projektordner bist und Bash sowie
die benötigten Werkzeuge verfügbar sind. Führe, wenn möglich,
bash scripts/doctor.sh --requirements aus. Trenne notwendige und optionale
Werkzeuge. Erkläre mir, welche für mein Ziel fehlen, woher ich sie bekomme
und wie wir die Installation prüfen. Installiere noch nichts.
```

Die Diagnose richtet sich nach dem aktuellen Zustand. Die unveränderte Vorlage
prüft auch Git, Python 3 und Ruby mit YAML für die vollständige Vorlagenprüfung.
Eine rein lokale Projektprüfung kommt ohne diese drei zusätzlichen Werkzeuge
aus, sofern dein eigenes Prüfskript sie nicht benötigt. Eine fehlende optionale
Komponente allein blockiert die Einrichtung nicht. Wiederhole die Prüfung nach
genehmigten Installationen. [Terminalhilfe](TERMINAL.md)

## Eigenes Projekt auf GitHub

Melde dich bei GitHub an. Wähle auf der Vorlagenseite **Use this template →
Create a new repository**. Prüfe Besitzer, Namen und Sichtbarkeit. Wähle für
persönliche Versuche ein privates Projekt. Erstelle es erst, wenn du es bei
GitHub speichern willst. Öffne danach dein eigenes Projekt und kopiere es über
die Klonfunktion deines Werkzeugs auf den Rechner. Ein ZIP enthält keine
Git-Historie. Prüfe vor dem Hochladen das Ziel.
[GitHub-Anleitung](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)

[Weiter zum Interview](../EINSTEIGER.md#3-starte-dein-eigenes-projekt)
