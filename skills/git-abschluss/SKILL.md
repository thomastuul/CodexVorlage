---
name: git-abschluss
description: Änderungen vor Commit oder Veröffentlichung kontrollieren.
---

# Git-Abschluss

## Zweck und Einsatz

Änderungen vor Commit oder Veröffentlichung kontrollieren.

## Benötigte Angaben

Auftrag, Basisbranch, Entwicklungsbranch und Zielrepository.

## Arbeitsablauf

1. Prüfe den Stand der Arbeitskopie, Branch, Ziel, Submodule und vorgemerkte
   Pfade getrennt.
2. Vergleiche den Diff mit dem Auftrag und führe die passenden Prüfungen aus.
3. Melde fremde Änderungen und offene Risiken. Commit und Veröffentlichung nur
   im beauftragten Umfang.

## Prüfkriterien

Vergleiche lokale und entfernte Branches, alle Änderungen seit der gemeinsamen
Basis und getrennte Worktrees. Bei beauftragtem PR prüfe CI für den aktuellen
Commit und Merge-Voraussetzungen. Bestätige nach Merge den synchronisierten
Hauptbranch. Bereinige nur freigegebene, nachweislich integrierte Branches ohne
fremde Arbeit.

## Grenzen und Abbruch

Abweichende Commits, fehlende Freigaben oder rote CI stoppen die
Veröffentlichung.

## Ergebnis

Branch, Commit, Prüfergebnisse, PR und verbleibende Änderungen.
