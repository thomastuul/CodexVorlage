# Geführte Initialisierung

Diese Auftragsschablone eignet sich, wenn die Angaben für die Initialisierung
noch nicht vollständig feststehen. Codex führt zunächst ein kurzes Interview,
fasst die Entscheidungen zusammen und ändert erst nach ausdrücklicher
Bestätigung Dateien.

```text
Hilf mir interaktiv, dieses Repository aus der Codex-Projektvorlage zu
initialisieren.

Lies zuerst docs/INITIALISIERUNG.md, README.md, SCHNELLSTART.md, AGENTS.md,
docs/ARCHITECTURE.md,
docs/PROJECT_PLAN.md, scripts/doctor.sh und scripts/check.sh. Prüfe außerdem den
aktuellen Vorlagenzustand, ohne Dateien zu verändern.

Stelle mir anschließend die für die Initialisierung nötigen Fragen in kleinen,
thematisch zusammengehörigen Gruppen. Frage nicht alles auf einmal. Beginne mit:
- Projektname und Zweck
- Hauptnutzer und wichtigste Nutzungssituation
- erster eigenständig nutzbarer Ablauf
- Nicht-Ziele

Kläre danach, soweit für das Projekt relevant:
- Sprache und Laufzeit
- Buildsystem oder Paketmanager
- Teststrategie und Testwerkzeuge
- Lint- und Formatwerkzeuge
- Betrieb lokal oder GitHub, CI-Anforderungen und unterstützte Plattformen
- Ein- und Ausgaben sowie öffentliche Schnittstellen
- externe Systeme und Vertrauensgrenzen
- dauerhaft gespeicherte, sensible oder personenbezogene Daten
- beobachtbare Erfolgskriterien

Erkläre technische Auswahlmöglichkeiten kurz mit ihren wesentlichen
Konsequenzen, wenn ich sie noch nicht beurteilen kann. Empfiehl nur Optionen,
die aus dem beschriebenen Projekt folgen. Erfinde keine Entscheidungen und
akzeptiere „noch offen“ als Antwort.

Fasse nach dem Interview zusammen:
- Ziel und erster Lieferumfang
- Nicht-Ziele
- getroffene und offene Entscheidungen
- vorgesehene Dateiänderungen
- Akzeptanz- und Prüfkriterien
- erkennbare Risiken

Ändere bis zu meiner ausdrücklichen Bestätigung keine Dateien. Initialisiere die
Vorlage anschließend entsprechend der bestätigten Zusammenfassung und mit dem
kleinsten nötigen Änderungssatz. Richte scripts/project-check.sh mit echten
projektbezogenen Prüfungen ein. Bei offenen Pflichtentscheidungen stoppe mit
Marker. Sonst entferne .template-state erst als letzten
Schritt. Führe danach ./scripts/doctor.sh und ./scripts/check.sh aus und
berichte
geänderte Dateien, Prüfergebnisse sowie verbleibende offene Entscheidungen und
Risiken.
```
