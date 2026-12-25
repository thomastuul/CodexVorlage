# Übergabe zur Vorlagenpflege

## Lokale Gitleaks-Prüfung

Auf `codex/gitleaks-docker` ist die Offline-Prüfung für Arbeitsverzeichnis und
lokale Git-Historie integriert. Der erste Scan mit Gitleaks 8.30.1 ergab keine
Treffer. Bei neuen Klonen die lokale Docker-Einstellung erneut setzen.
Vor einer Übernahme den Branch prüfen. Keine Veröffentlichung erfolgt.

## Stand am 25. Dezember 2026

Ausgangspunkt ist `master` bei `50d4aa8`. [PR 34](https://github.com/thomastuul/KI-Projektvorlage/pull/34)
regelt die automatische Pflege des Projektstands sowie die getrennte
Behandlung von Lizenz und Autorenschaft. Die Pflegenotizen liegen
getrennt von den Mustern und sind vom Git-Archiv ausgeschlossen.

Die leeren Muster gehören zum Download. Verwende für die Vorlagenpflege
nur die beiden Dateien in diesem Ordner. Die
[Projektseite](https://ki-projektvorlage.boersenfundament.de/) und ihre Filme
werden getrennt gepflegt. Die frühere GitHub-Pages-Weiterleitung ist abgeschaltet.

## Prüfen und fortsetzen

- Lies den [Plan](PROJEKTPLAN.md), die [Einrichtung](../INITIALISIERUNG.md)
  und die [Entscheidungen](../decisions/README.md).
- `./scripts/check.sh --template` war erfolgreich. Gitleaks war lokal
  nicht verfügbar. Im separaten Archivtest entsprach der exportierte
  Bestand der Kopierliste. Die leeren Muster waren unverändert und die
  beiden Pflegenotizen fehlten wie vorgesehen.
- Prüfe nach Änderungen an der Dateiauswahl auch den tatsächlichen
  ZIP-Download des Hauptbranches. Vergleiche Inhalt und Muster mit dem
  Merge-Commit. Ein lokaler Archivtest allein belegt die Auslieferung nicht.

## Neuer Chat

```text
Lies AGENTS.md und die beiden Dateien in docs/entwicklung/.
Vergleiche sie mit Git und den dokumentierten Entscheidungen. Prüfe die
Folgen für die deutsche und englische Einführung und die Projektseite.
Berichte zuerst über offene Punkte. Ändere noch nichts und übernimm
keine früheren Freigaben.
```
