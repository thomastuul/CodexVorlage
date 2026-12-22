---
name: aenderungspruefung
description: Bewertet lokale Änderungen auf nachweisbare Vertragsverletzungen, Datenrisiken, unbehandelte Fehler und fehlende Verhaltensprüfungen. Verwenden für Prüfungen von Arbeitsbaum oder lokalem Diff ohne Dateiänderungen.
---

# Änderungsprüfung

## Zweck und Einsatz

Lokale Änderungen auf Vertragsverletzungen und Datenrisiken prüfen.

## Benötigte Angaben

Auftrag, Vergleichsbasis und betroffene Nutzerverträge.

## Arbeitsablauf

1. Projektregeln, Arbeitsbaumstatus und den tatsächlich zu prüfenden
   Änderungssatz erfassen.
2. Für jede betroffene Schnittstelle den bisherigen und den beabsichtigten
   Nutzervertrag bestimmen.
3. Konkrete Gegenbeispiele für falsche Ergebnisse, Grenzwerte, Ausfälle und
   Kompatibilitätsbrüche suchen.
4. Danach Berechtigungen, sensible Informationen und externe Datenwege prüfen.
5. Vorhandene Tests den geänderten Verträgen zuordnen und relevante Lücken
   benennen.
6. Jeden Kandidaten am Quelltext, mit einem kleinen Aufruf oder einem gezielten
   Test bestätigen; unbestätigte Punkte als offene Frage behandeln.
7. `./scripts/check.sh` ausführen, sofern der Aufruf keine Daten verändert.

## Ausgabe

Zuerst Probleme mit der größten Nutzer- oder Sicherheitsfolge nennen. Jeder
Eintrag enthält Priorität, Ort, beobachtbare Folge, Nachweis und eine begrenzte
Korrekturmöglichkeit. Ohne bestätigten Treffer ausdrücklich ein leeres Ergebnis
melden und verbleibende Prüflücken nennen. Bei der Prüfung keine Dateien bearbeiten.

## Prüfkriterien

Prüfe den gesamten vereinbarten Umfang einschließlich neuer Dateien.

## Grenzen und Abbruch

Nur lesen. Bei unklarer Basis den geprüften Umfang einschränken und
benennen.

## Ergebnis

Priorisierte Funde und Grenzen der Prüfung.
