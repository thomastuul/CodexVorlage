---
name: debugging
description: Reproduziert einen gemeldeten Fehler, prüft Hypothesen und sichert einen minimalen Fix mit einem Regressionstest ab.
---

# Debugging

## Benötigter Kontext

- Soll- und Istverhalten
- vollständige Fehlermeldung oder Stacktrace
- reproduzierbarer Aufruf und Eingabedaten
- relevante letzte Änderungen, sofern bekannt

Fehlt nicht-kritischer Kontext, markiere Annahmen. Frage nur nach Informationen,
ohne die keine sichere Reproduktion möglich ist.

## Ablauf

1. Lies `AGENTS.md` und die betroffenen Dateien.
2. Reproduziere den Fehler mit dem kleinsten realistischen Beispiel.
3. Halte bestätigte Befunde getrennt von Hypothesen fest.
4. Prüfe Hypothesen einzeln; ändere noch keinen Code.
5. Schreibe einen fehlschlagenden Regressionstest.
6. Implementiere den kleinsten ursächlichen Fix.
7. Führe zuerst den Regressionstest, dann `./scripts/check.sh` aus.
8. Berichte Ursache, Diff, Testnachweis und verbleibende Unsicherheit.

Ändere niemals einen Test nur, damit eine unbegründete Implementierung besteht.
