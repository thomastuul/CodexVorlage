---
name: fehleranalyse
description: Untersucht reproduzierbare Fehlfunktionen, grenzt Ursachen mit Gegenproben ein und belegt eine kleine Korrektur durch einen zuvor scheiternden Verhaltenstest. Verwenden, wenn ein konkretes Istproblem diagnostiziert und behoben werden soll.
---

# Fehleranalyse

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
5. Den reproduzierbaren Fall als scheiternde Verhaltensprüfung festhalten.
6. Ausschließlich die belegte Ursache mit dem kleinsten zusammenhängenden Diff
   korrigieren.
7. Die neue Prüfung, angrenzende Tests und anschließend `./scripts/check.sh`
   ausführen.
8. Auslöser, Ursache, Korrektur, Prüfergebnisse und Restunsicherheit berichten.

Eine Erwartung nur ändern, wenn der öffentliche Vertrag nachweislich falsch
beschrieben war; eine Implementierung darf nicht durch passend gemachte Tests
legitimiert werden.
