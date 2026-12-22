---
name: fehleranalyse
description:
  Untersucht reproduzierbare Fehlfunktionen, grenzt Ursachen mit gezielten Tests
  ein und beschreibt einen Test, der ein erneutes Auftreten des Fehlers erkennt.
  Verwenden, wenn ein konkretes Istproblem lesend diagnostiziert werden soll.
---

# Fehleranalyse

## Zweck und Einsatz

Reproduzierbare Fehlfunktionen lesend eingrenzen.

## Benötigte Angaben

Sollverhalten und kleinster bekannter Auslöser.

## Arbeitsablauf

## Eingangslage

- beobachtbare Fehlfunktion und erwartetes Verhalten
- kleinster bekannter Auslöser samt Umgebung
- verfügbare Logs, Ausgaben und Eingaben
- betroffener Änderungsbereich, soweit bekannt

Fehlende Zusatzangaben als Unsicherheit festhalten. Nur dann nachfragen, wenn
ohne die Antwort keine sichere oder realistische Untersuchung möglich ist.

## Untersuchung

1. Projektregeln, zugesichertes Verhalten und vorhandene Prüfungen erfassen.
2. Einen kleinen Fall herstellen, der die Fehlfunktion zuverlässig zeigt.
3. Beobachtung, mögliche Erklärung und Gegenbeleg in getrennten Notizen führen.
4. Jede vermutete Ursache mit genau einem geeigneten Test überprüfen.
5. Beschreibe die kleinste Korrektur, verbleibende Risiken und einen Test, der
   ein erneutes Auftreten des Fehlers erkennt.
6. Ändere keine Dateien oder Dienste. Für die Umsetzung ist ein separater
   Auftrag erforderlich.

## Prüfkriterien

Trenne gesicherte Beobachtung und Vermutung.

## Grenzen und Abbruch

Keine Änderungen. Bei Datenrisiko den Versuch zum Nachstellen des Fehlers
abbrechen.

## Ergebnis

Ursache, Gegenbeleg und empfohlener Test.
