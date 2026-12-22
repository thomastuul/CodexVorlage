---
name: architekturpruefung
description: Komponenten und Abhängigkeiten lesend bewerten.
---

# Architekturprüfung

## Zweck und Einsatz

Komponenten und Abhängigkeiten lesend bewerten.

## Benötigte Angaben

Nutzerablauf, dokumentierte Zusagen zum Verhalten und betroffene Komponenten.

## Arbeitsablauf

1. Verfolge einen Nutzerablauf über die beteiligten Schnittstellen.
2. Vergleiche Verantwortlichkeiten, Datenhaltung und Fehlerübergänge mit
   docs/ARCHITECTURE.md.
3. Belege Abweichungen an konkreten Pfaden und priorisiere nach Nutzerfolge.

## Prüfkriterien

Prüfe Abhängigkeitsrichtung, Zustandswechsel und Fehlerweitergabe auch bei
Teilausfällen.

## Grenzen und Abbruch

Nur lesen. Ohne reproduzierbaren Pfad als offene Frage kennzeichnen.

## Ergebnis

Ablauf, betroffene Schnittstelle, Beleg und Nutzerfolge.
