# Checklisten

## Bei der Initialisierung aus dieser Vorlage

- Projektname, Zweck, Laufzeit und Buildsystem festgelegt
- sprachübliche Code-, Test- und Beispielpfade in `AGENTS.md` dokumentiert
- `scripts/project-check.sh` angelegt und ausführbar gemacht
- CI vom Vorlagenmodus auf `./scripts/check.sh` umgestellt
- Platzhalter in Architektur und Projektplan ersetzt
- `.template-state` als letzten Schritt entfernt
- `./scripts/check.sh` erfolgreich ausgeführt

## Vor der Implementierung

- Ziel, Nutzer und Nicht-Ziele festgehalten
- Akzeptanzkriterien überprüfbar formuliert
- Abhängigkeiten und Risiken benannt
- betroffene Dateien und Verträge identifiziert
- kleinste sinnvolle Version gewählt

## Vor dem Review

- Diff klein und thematisch zusammenhängend
- funktionale und strukturelle Änderungen getrennt
- Normal-, Rand-, Fehler- und Regressionstests berücksichtigt
- Fehlermeldungen und Datenschutz geprüft
- Dokumentation aktualisiert

## Vor einem Deployment

- reproduzierbarer Build und vollständiger Testnachweis
- Secrets, Berechtigungen und externe Datenflüsse geprüft
- Konfiguration und Migrationen dokumentiert
- Rollback-Weg getestet
- Logs, Monitoring und Verantwortlichkeit geklärt
- menschliche Freigabe erfolgt
