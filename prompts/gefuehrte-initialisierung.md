# Geführte Projekteinrichtung

Diese Auftragsvorlage eignet sich, wenn die Angaben für die Projekteinrichtung
noch nicht vollständig feststehen. Der Assistent führt zunächst ein kurzes
Interview, fasst die Entscheidungen zusammen und ändert erst nach ausdrücklicher
Bestätigung Dateien.

```text
Hilf mir Schritt für Schritt, mit dieser Vorlage mein eigenes Projekt
einzurichten.

Lies zuerst docs/INITIALISIERUNG.md, README.md, SCHNELLSTART.md, AGENTS.md,
docs/ARCHITECTURE.md, docs/PROJECT_PLAN.md, scripts/doctor.sh und
scripts/check.sh. Prüfe außerdem den aktuellen Stand der Projekteinrichtung,
ohne Dateien zu verändern.

Stelle mir anschließend die für die Projekteinrichtung nötigen Fragen in
kleinen,
thematisch zusammengehörigen Gruppen. Frage nicht alles auf einmal. Beginne mit:
- Projektname und Zweck
- Hauptnutzer und wichtigster Anwendungsfall
- erste eigenständig nutzbare Funktion
- Was ausdrücklich ausgeschlossen ist

Frage danach, welche KI-Assistenten ich verwenden möchte. Erlaube mehrere
Antworten oder „noch offen“. Folge docs/ASSISTENTEN.md und zeige vor der
Bestätigung nur die Vorschau. Nenne die geplanten Dateien im Plan.

Kläre danach, soweit für das Projekt relevant:
- Sprache und Ausführungsumgebung
- Buildsystem oder Paketmanager
- Teststrategie und Testwerkzeuge
- Werkzeuge zur Codeprüfung und Formatierung
- Arbeitsweise lokal, GitHub, andere Plattform oder noch offen
- CI-Anforderungen und unterstützte Plattformen
- Ein- und Ausgaben sowie öffentliche Schnittstellen
- externe Systeme, erlaubte Netzwerkzugriffe und Übergänge zwischen Bereichen
  mit unterschiedlichen Sicherheitsanforderungen
- dauerhaft gespeicherte, sensible oder personenbezogene Daten
- beobachtbare Erfolgskriterien

Erkläre technische Auswahlmöglichkeiten kurz mit ihren wesentlichen
Konsequenzen, wenn ich sie noch nicht beurteilen kann. Empfiehl nur Optionen,
die aus dem beschriebenen Projekt folgen. Erfinde keine Entscheidungen und
akzeptiere „noch offen“ als Antwort.

Fasse nach dem Interview zusammen:
- Ziel und erste nutzbare Funktion
- Was ausdrücklich ausgeschlossen ist
- getroffene und offene Entscheidungen
- vorgesehene Dateiänderungen
- Woran wir den Erfolg erkennen und wie wir ihn prüfen
- erkennbare Risiken

Ändere bis zu meiner ausdrücklichen Bestätigung keine Dateien. Setze danach
nur die für den bestätigten Plan nötigen Änderungen um. Folge
docs/INITIALISIERUNG.md. Prüfe den Normalfall und einen absichtlich
fehlerhaften Fall. Warte vor dem Entfernen von .template-state auf meine
Freigabe. Solange notwendige Entscheidungen ausstehen, halte an und behalte
die Datei. Berichte Änderungen, Prüfergebnisse, offene Entscheidungen und
Risiken.
```
