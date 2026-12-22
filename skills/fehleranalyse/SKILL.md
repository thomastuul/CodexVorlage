---
name: fehleranalyse
description: Untersucht reproduzierbare Fehlfunktionen, grenzt Ursachen mit Gegenproben ein und beschreibt einen Regressionstest. Verwenden, wenn ein konkretes Istproblem lesend diagnostiziert werden soll.
---

# Fehleranalyse

## Zweck und Einsatz

Reproduzierbare Fehlfunktionen lesend eingrenzen.

## Benötigte Angaben

Sollverhalten und kleinster bekannter Auslöser.

## Arbeitsablauf

## Eingangslage

- beobachtbare Fehlfunktion und erwarteter Nutzervertrag
- kleinster bekannter Auslöser samt Umgebung
- verfügbare Logs, Ausgaben und Eingaben
- betroffener Änderungsbereich, soweit bekannt

Fehlende Zusatzangaben als Unsicherheit festhalten. Nur dann nachfragen, wenn
ohne die Antwort keine sichere oder realistische Untersuchung möglich ist.

## Untersuchung

1. Projektregeln, betroffene Verträge und vorhandene Prüfungen erfassen.
2. Einen kleinen Fall herstellen, der die Fehlfunktion zuverlässig zeigt.
3. Beobachtung, mögliche Erklärung und Gegenbeleg in getrennten Notizen führen.
4. Jede Erklärung mit genau einer geeigneten Gegenprobe eingrenzen.
5. Beschreibe einen Regressionstest, die kleinste Korrektur und Restrisiken.
6. Ändere keine Dateien oder Dienste. Für die Umsetzung ist ein separater
   Auftrag erforderlich.

## Prüfkriterien

Trenne gesicherte Beobachtung und Vermutung.

## Grenzen und Abbruch

Keine Änderungen. Bei Datenrisiko die Reproduktion abbrechen.

## Ergebnis

Ursache, Gegenbeleg und empfohlener Test.
