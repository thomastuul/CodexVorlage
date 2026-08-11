# Checklisten

## Bei der Initialisierung aus dieser Vorlage

- Projektname, Zweck, Laufzeit und Buildsystem festgelegt
- sprachübliche Code-, Test- und Beispielpfade in `AGENTS.md` dokumentiert
- `scripts/project-check.sh` angelegt und ausführbar gemacht
- CI vom Vorlagenmodus auf `./scripts/check.sh` umgestellt
- Platzhalter in Architektur und Projektplan ersetzt
- optional `./scripts/doctor.sh` ausgeführt und offene Punkte abgearbeitet
- `.template-state` als letzten Schritt entfernt
- `./scripts/check.sh` erfolgreich ausgeführt

## Vor der Implementierung

- beobachtbaren Nutzen und betroffene Personen beschrieben
- ausgeschlossenen Umfang ausdrücklich notiert
- Erfolg anhand sichtbarer Ergebnisse entscheidbar gemacht
- berührte Verträge, Dateien und Abhängigkeiten erfasst
- kleinsten vollständig nutzbaren Umfang festgelegt

## Vor der Prüfung

- Änderungssatz auf ein begründbares Thema begrenzt
- Strukturpflege ohne fachliche Nebenwirkung gehalten
- wichtige Nutzerabläufe, Grenzübergänge und Fehlbedienungen geprüft
- erneutes Auftreten behobener Defekte erkennbar gemacht
- Ausfälle, sensible Informationen und Datenwege untersucht
- Dokumentation mit dem vorhandenen Verhalten abgeglichen

## Vor einem Deployment

- Artefakt reproduzierbar erstellt und Prüfergebnisse archiviert
- Zugriffsrechte, geheime Werte und ausgehende Datenwege kontrolliert
- Betriebsparameter und Zustandsänderungen nachvollziehbar beschrieben
- Rückkehr zum letzten stabilen Stand praktisch erprobt
- Signale für Fehler sowie zuständige Personen festgelegt
- Veröffentlichung ausdrücklich freigegeben
