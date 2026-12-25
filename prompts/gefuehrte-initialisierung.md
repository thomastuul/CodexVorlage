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

Frage mich in Alltagssprache jeweils nur nach einem noch ungeklärten Punkt.
Überspringe bereits beantwortete Fragen. Beginne mit meinem Alltag.

- Was möchtest du erreichen und wie soll das Projekt heißen?
- Wer soll das Programm benutzen?
- Auf welchem Gerät soll es laufen?
- Was soll zuerst funktionieren und was schließen wir ausdrücklich aus?
- Welche Daten sollen gespeichert werden?
- Braucht das Programm eine Internetverbindung?
- Was darf auf keinen Fall passieren?
- An welchem Beispiel erkennst du, dass es funktioniert?

Frage auch einzeln:
- Wie möchtest du dein Projekt nutzen oder weitergeben? Zum Beispiel privat,
  innerhalb einer Organisation, öffentlich und frei verfügbar, kommerziell
  oder noch offen. Mehrere Antworten sind möglich.
- Wer soll als Autor oder Herausgeber genannt werden? Ich selbst, mehrere
  Personen, eine Organisation, ein Pseudonym oder vorläufig niemand?

Kläre bei gewünschter Nennung die Rolle und den genauen Wortlaut. Erkläre
geeignete Lizenzmöglichkeiten und frage nach meiner Wahl. Leite aus der
Nutzung keine Lizenz ab. Offene Angaben hindern die lokale Arbeit nicht.
Zeige im Plan, wohin die bisherigen Vorlagenhinweise kommen und welche
Angaben für mein Projekt vorgesehen sind.

Frage danach, welche KI-Assistenten ich verwenden möchte. Erlaube mehrere
Antworten oder „noch offen“. Folge docs/ASSISTENTEN.md und zeige vor der
Bestätigung nur die Vorschau. Nenne die geplanten Dateien im Plan.

Erarbeite aus meinen Antworten selbst eine technische Empfehlung.
Die folgende Liste ist für dich, kein Fragebogen für mich. Frage nur nach,
wenn eine Entscheidung von mir nötig ist. Beschreibe Nutzen, Nachteile,
Kosten, Datenwege und nötige Installationen. Kläre für das Projekt:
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
