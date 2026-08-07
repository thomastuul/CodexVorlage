---
name: code-review
description: Prüft einen lokalen Diff auf Korrektheit, Regressionen, Sicherheit, Datenschutz, Tests und Wartbarkeit.
---

# Code Review

1. Lies `AGENTS.md`, dann `git status --short` und den relevanten Diff.
2. Ermittle beabsichtigtes Verhalten und betroffene Verträge.
3. Prüfe in dieser Reihenfolge:
   - Korrektheit und Randfälle
   - Sicherheits- und Datenschutzrisiken
   - fehlende oder irreführende Tests
   - Fehlerbehandlung und Rückwärtskompatibilität
   - Wartbarkeit
4. Verifiziere jeden gemeldeten Befund am Code oder mit einem gezielten Test.
5. Führe `./scripts/check.sh` aus, wenn dies keine Daten verändert.

## Ausgabe

Sortiere Befunde nach Schweregrad. Jeder Befund nennt Fundstelle, konkrete
Auswirkung und knappe Abhilfe. Wenn keine belastbaren Befunde existieren, sage
das ausdrücklich und nenne verbleibende Testlücken. Ändere im Review-Modus keine
Dateien.
