# Checklisten

## Bei der Projekteinrichtung aus dieser Vorlage

Folge der [Projekteinrichtung](INITIALISIERUNG.md) und prüfe, ob die Tests auch
einen absichtlich eingebauten Fehler erkennen.

## Vor der Implementierung

- beobachtbaren Nutzen und betroffene Personen beschrieben
- ausgeschlossenen Umfang ausdrücklich notiert
- festgelegt, woran der Erfolg zu erkennen ist
- betroffene Schnittstellen und deren zugesichertes Verhalten, Dateien und
  Abhängigkeiten erfasst
- kleinsten vollständig nutzbaren Umfang festgelegt

## Vor der Prüfung

- Änderungen auf ein begründbares Thema begrenzt
- geprüft, dass die verbesserte Codestruktur das Verhalten unverändert lässt
- wichtige Nutzerabläufe, Grenzübergänge und Fehlbedienungen geprüft
- Tests ergänzt, die ein erneutes Auftreten behobener Fehler erkennen
- Ausfälle, sensible Informationen und Datenwege untersucht
- Dokumentation mit dem vorhandenen Verhalten abgeglichen

## Vor der Bereitstellung (Deployment)

- Softwarepaket oder Ausgabedatei reproduzierbar erstellt und Prüfergebnisse
  archiviert
- Zugriffsrechte, geheime Werte und ausgehende Datenwege kontrolliert
- Betriebsparameter und Zustandsänderungen nachvollziehbar beschrieben
- Rückkehr zum letzten stabilen Stand praktisch erprobt
- Signale für Fehler sowie zuständige Personen festgelegt
- Veröffentlichung ausdrücklich freigegeben
