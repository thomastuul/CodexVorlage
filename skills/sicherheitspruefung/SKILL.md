---
name: sicherheitspruefung
description: Berechtigungen und sensible Datenwege lesend prüfen.
---

# Sicherheitsprüfung

## Zweck und Einsatz

Berechtigungen und sensible Datenwege lesend prüfen.

## Benötigte Angaben

Datenarten, Rollen, Betriebsumgebung und vorgesehene Empfänger.

## Arbeitsablauf

1. Erfasse Eingaben, Speicherorte, Empfänger und Übergänge zwischen Bereichen
   mit unterschiedlichen Sicherheitsanforderungen.
2. Vergleiche angeforderte Rechte mit den tatsächlich benötigten. Prüfe Logs und
   Fehlerpfade ohne Geheimwerte auszugeben.
3. Melde Beleg, mögliche Folge und kleinste Schutzmaßnahme je Befund.

## Prüfkriterien

Prüfe Zugangsdaten, Berechtigungen, personenbezogene Daten, Logs, Abhängigkeiten
und externe Schnittstellen. Vergleiche Entwicklungsumgebung, Produktion und CI.
Prüfe Belege für Sicherung und Wiederherstellung ohne produktiven Restore.

## Grenzen und Abbruch

Bleibe lesend. Bei benötigtem Zugriff auf Geheimwerte benenne die Prüflücke und
stoppe diesen Teil.

## Ergebnis

Priorität nach Auswirkung, Belegqualität, Fundort und Schutzmaßnahme.
