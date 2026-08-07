# AGENTS.md

## Ziel

Pflege dieses Repository als kleines, verständliches Projekt mit kontrollierten
Codex-Workflows. Korrektheit, Nachvollziehbarkeit und kleine Diffs haben Vorrang
vor zusätzlichen Funktionen.

## Orientierung

- Anwendungscode: `src/` oder die dokumentierte, sprachübliche Alternative
- Verhaltenstests: `tests/` oder die dokumentierte, sprachübliche Alternative
- ausführbare Beispiele: `examples/` oder die dokumentierte, sprachübliche Alternative
- Architektur und Entscheidungen: `docs/`
- wiederverwendbare Codex-Workflows: `.codex/skills/`
- manuelle Auftragsschablonen: `prompts/`

## Arbeitsweise

1. Ziel, betroffene Dateien, Nicht-Ziele und Akzeptanzkriterien klären.
2. Vor Änderungen vorhandenen Code, Konfiguration und Tests lesen.
3. Bei mehr als einer kleinen Änderung einen kurzen Plan erstellen.
4. Den kleinstmöglichen zusammenhängenden Diff implementieren.
5. Öffentliches Verhalten testen, nicht private Implementierungsdetails.
6. Zuerst gezielte Tests, danach `./scripts/check.sh` ausführen.
7. Ergebnis mit Änderungen, Testnachweis und Restrisiken zusammenfassen.

## Regeln

- Etablierte Konventionen und Werkzeuge der gewählten Sprache verwenden.
- Öffentliche Schnittstellen erhalten die im Ökosystem üblichen Typ- und
  Dokumentationsangaben.
- Zusätzliche Abhängigkeiten nur mit erkennbarem Nutzen einführen.
- Funktionale Änderungen und Refactorings nicht im selben Schritt mischen.
- Fehlerursachen nicht raten: Befund, Hypothese und Nachweis trennen.
- Jeden Bugfix mit einem Regressionstest absichern.
- Dokumentation nur für tatsächlich vorhandenes Verhalten schreiben.
- Keine Secrets, Tokens, echten Kundendaten oder `.env`-Dateien einchecken.
- Keine Netzwerkzugriffe oder destruktiven Befehle ohne ausdrücklichen Auftrag.
- Automatisierungen zuerst im Vorschau- oder Nur-Lese-Modus entwerfen.

## Verifikation

Pflicht vor Abschluss:

```bash
./scripts/check.sh
```

Solange `.template-state` existiert, wird stattdessen die Vorlage selbst mit
`./scripts/check.sh --template` geprüft. Für reine Dokumentationsänderungen ohne
Auswirkung auf ausführbares Verhalten genügt `./scripts/check.sh
--structure-only`.

Die projektspezifischen Build-, Test-, Lint- und Formatprüfungen werden in
`scripts/project-check.sh` gebündelt. Änderungen an öffentlichem Verhalten
benötigen zusätzlich mindestens einen gezielten Test oder realen Aufruf im
dokumentierten Beispielverzeichnis.

## Review-Ausgabe

Melde echte Defekte und Risiken zuerst. Nenne Datei, Wirkung und einen
konkreten Nachweis. Kennzeichne Vermutungen als solche. Stilpräferenzen sind
keine Defekte.
