# Beispielplan für einen Kurs mit Buch, Film und App

Diese fiktive Planung zeigt, wie die Teile eines Kurses zusammenhängen.
Die genannten Fassungen und Entscheidungen sind Beispieldaten. Der Kurs
ist ein eigenes Vorhaben, unabhängig von der [Fotodemo](fotografie/README.md).

## Ziel und Abnahme

- Ziel: Kursteilnehmer können eine einfache Route auf einer Karte planen.
- Erstes Ergebnis: Eine Buchseite, die den Weg vom Bahnhof zum Museum zeigt.
- Abnahme: Eine Testperson findet ohne Hilfe den Start, das Ziel und alle
  drei Abzweigungen. Die Kursleitung bestätigt jede Fassung einzeln.
  Beim gemeinsamen Test müssen Text, Film und App dieselbe Route zeigen.

Die Kursleitung liefert die eigene Karte und prüft das Ergebnis. Die KI
darf in der Arbeitskopie Entwürfe und Tests erstellen. Die Entwürfe bleiben
lokal. Kosten, Veröffentlichung und die Nutzung echter Standortdaten sind
ausgeschlossen. Für die App gelten zusätzlich die
[technischen Prüfungen](../PRUEFUNGEN.md).

## Aufgaben und Abhängigkeiten

| Nr. | Ergebnis            | Voraussetzung | Status      |
| --- | ------------------- | ------------- | ----------- |
| 1   | Karte A             | Keine         | Abgenommen  |
| 2   | Buchseite B2        | 1             | Zur Prüfung |
| 3   | Drehbuch C1         | 1             | In Arbeit   |
| 4   | Film                | 2 und 3       | Blockiert   |
| 5   | Routenprüfung D1    | 1             | In Arbeit   |
| 6   | Gemeinsamer Versuch | 2, 4 und 5    | Geplant     |

Die Kursleitung hat Karte A am 8. Mai im Beispielprotokoll freigegeben.
Die Buchseite darf die KI zur Prüfung vorlegen. Der Dreh beginnt erst nach
der Abnahme von Buchseite und Drehbuch. Die App kann parallel entstehen.
Sie soll einen richtigen Weg erkennen und einen Weg mit vertauschten
Abzweigungen zurückweisen.

## Übung für den nächsten Chat

Die Buchseite führt nach der Brücke nach links. Im Drehbuch biegt die
Person vor der Brücke ab. Der Test der App zählt bisher nur die Abzweigungen.
Die Karte selbst liegt diesem Beispiel nicht bei.

> Welche Aufgabe kann die KI jetzt erledigen? Was muss ich selbst klären?
> Darf der Film schon gedreht werden? Ändere zunächst nichts.

Eine gute Antwort benennt den Widerspruch und fordert die freigegebene Karte
oder eine eindeutige Auskunft an. Aus den beiden Beschreibungen lässt sich
die richtige Route nicht ableiten. Die KI kann bereits einen Test entwerfen,
bei dem zwei Wege gleich viele Abzweigungen in unterschiedlicher Reihenfolge
haben. Die Kursleitung klärt den Verlauf vor der Abnahme. Der Dreh wartet.

## Änderung, Pause und späterer Betrieb

- **Neue Idee** – Eine zweite Route bei Regen bleibt zurückgestellt.
  Vor der Aufnahme in den Plan Aufwand und betroffene Fassungen vergleichen.
- **Änderung** – Ändert sich die Karte, die alte Freigabe mit Bezug auf A
  erhalten. Alle davon abhängigen Fassungen erneut prüfen.
- **Pause** – In der Übergabe die ungeklärte Abzweigung und die fehlende
  Karte festhalten. Beim Neustart zuerst den maßgeblichen Stand prüfen.
- **Betrieb** – Vor jedem neuen Kurs kontrolliert die Kursleitung die Route
  und entscheidet über nötige Korrekturen. Eine Veröffentlichung braucht
  eine eigene Freigabe.

[Auftrag für den Vergleich](../../prompts/dokumentation.md) ·
[Zurück zum Projektablauf](../PROJEKTABLAUF.md)
