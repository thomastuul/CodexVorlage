# Glossar

Du kannst beim [Schnellstart](../SCHNELLSTART.md) technische Fragen mit „noch
offen“ beantworten. Bitte den Assistenten dann, die Möglichkeiten an deinem
Projekt zu erklären.

[Grundlagen](#grundlagen) · [Werkzeuge](#werkzeuge-und-dateien) ·
[Git](#änderungen-gemeinsam-bearbeiten) · [Software](#software-entwickeln) ·
[Tests](#prüfen-und-bereitstellen)

## Grundlagen

- **Meilenstein** – Ein prüfbares Zwischenergebnis, etwa die erste druckreife
  Fassung eines Kapitels.
- **Abnahme** – Die zuständige Person bestätigt, dass eine bestimmte Fassung
  die vereinbarten Kriterien erfüllt.
- **Übergabe** – Der festgehaltene Arbeitsstand mit dem nächsten Schritt.
  Eine Sicherung der eigentlichen Dateien kommt bei Bedarf hinzu.
- **Lokal** – Auf deinem eigenen Computer.
- **Benutzeroberfläche** – Was du siehst und bedienst, etwa das Eingabefeld für
  den Betrag.
- **Prototyp** – Eine frühe Version, mit der du eine Idee ausprobieren kannst.
- **Platzhalter** – Text wie `[…]`, den du durch eigene Angaben ersetzt.
- **Projektstamm** – Der oberste Projektordner. Hier liegen `README.md` und der
  Ordner `docs`.
- **Pfad** – Die Adresse einer Datei oder eines Ordners, etwa
  `docs/examples/haushalt.html`.
- **Dateiendung** – Der letzte Teil eines Dateinamens, zum Beispiel `.html`.
- **README** – Die zentrale Beschreibung eines Projekts mit Hinweisen zum Start.
- **Markdown** – Ein Textformat für Überschriften, Listen und Links. Diese Datei
  ist in Markdown geschrieben.

## Werkzeuge und Dateien

- **Terminal** – Ein Fenster für Textbefehle. [Erste Schritte](TERMINAL.md)
- **Bash** – Ein Programm, das Befehle und Skripte ausführt.
- **Skript** – Eine Datei mit Anweisungen, die ein Programm wie Bash ausführt.
- **WSL** – Eine Linux-Umgebung unter Windows.
- **YAML** – Ein Textformat für Einstellungen und Abläufe. Einrückungen
  bestimmen die Zuordnung.
- **MCP** – Ein Standard, über den KI-Assistenten auf angebundene Werkzeuge und
  Datenquellen zugreifen können.

## Projekt einrichten

- **Repository** – Ein Projektordner mit Versionsverwaltung. Git hält fest, wie
  sich die Dateien im Laufe der Zeit verändern.
- **Prompt** – Eine Frage oder ein Auftrag an die KI. Die
  [Auftragsvorlagen](../prompts/README.md) kannst du kopieren und anpassen.
- **Skill** – Eine wiederverwendbare Arbeitsanleitung für die KI, etwa zur
  [Fehleranalyse](../skills/fehleranalyse/SKILL.md).
- **Sandbox** – Eine abgeschirmte Umgebung, in der ein Programm nur bestimmte
  Dateien oder Netzwerkdienste erreichen darf.
- **`.template-state`** – Diese Datei zeigt an, dass die Einrichtung noch offen
  ist. Entferne sie erst nach den
  [vorgesehenen Prüfungen und der Freigabe](INITIALISIERUNG.md#3-abschluss).
- **`.local-only`** – Mit dieser Datei wählst du lokale Prüfungen. Aktive
  GitHub-Workflows widersprechen dieser Einstellung. Die Datei selbst sperrt
  keine Netzwerkverbindungen.
- **`.basisprojekt`** – Kennzeichnet eine vollständige Kopie, in der du das
  Ergebnis fachlich beurteilst. Dafür brauchst du keine Prüfskripte.
  Zusammen mit `.local-only`, einer technischen Projektprüfung oder aktiven
  GitHub-Workflows ergibt sich ein Konflikt.

## Änderungen gemeinsam bearbeiten

- **Git** – Ein Werkzeug, das Änderungen am Projekt speichert und vergleichbar
  macht.
- **GitHub** – Eine Plattform, auf der Menschen Git-Projekte speichern und
  gemeinsam bearbeiten können.

- **Branch** – Ein Entwicklungszweig. Darin kannst du Änderungen ausprobieren,
  während der Hauptzweig unverändert bleibt.
- **Commit** – Ein in Git gespeicherter Projektstand mit einer Beschreibung der
  Änderungen.
- **Diff** – Ein Vergleich zweier Stände, der hinzugefügte und entfernte Zeilen
  zeigt.
- **Pull Request (PR)** – Ein Vorschlag, Änderungen aus einem Branch zu prüfen
  und in einen anderen zu übernehmen.
- **Merge** – Das Zusammenführen zweier Entwicklungszweige, etwa nach einem
  geprüften Pull Request.

## Software entwickeln

- **Quellcode** – Text, der beschreibt, was ein Programm tun soll.
- **Programmiersprache** – Eine Sprache mit festen Regeln für diesen Text, zum
  Beispiel Python.
- **Abhängigkeit** – Zusätzliche Software, die das Projekt benötigt.
- **Bibliothek** – Eine Sammlung von Funktionen, die andere Programme verwenden
  können.
- **Datenbank** – Ein System, das Daten geordnet speichert und gezieltes Suchen
  ermöglicht.
- **Server** – Ein Programm oder Rechner, der Dienste bereitstellt, etwa eine
  Webseite.
- **Frontend** – Der Teil der Anwendung, mit dem du direkt arbeitest.
- **Backend** – Der Teil im Hintergrund, der beispielsweise Eingaben verarbeitet
  und speichert.

- **API** – Eine Schnittstelle, über die Programme Daten austauschen oder
  Funktionen aufrufen. Im [Aufgabenbeispiel](examples/README.md#aufgaben-api)
  liefert sie eine Liste von Aufgaben.
- **Ausführungsumgebung (Laufzeitumgebung)** – Die Software, die ein Programm
  zum Ausführen braucht, etwa Node.js für ein JavaScript-Programm.
- **Buildsystem** – Ein Werkzeug, das die Schritte zum Erstellen der Software
  steuert, etwa CMake für ein C++-Projekt.
- **Framework** – Ein vorgegebenes Grundgerüst für die Entwicklung. Ein
  Testframework hilft zum Beispiel, Tests zu schreiben und auszuführen.
- **Paketmanager** – Ein Werkzeug, das benötigte Softwarepakete installiert und
  ihre Versionen verwaltet.

## Prüfen und bereitstellen

- **Automatischer Test** – Ein Programm vergleicht ein tatsächliches Ergebnis
  mit dem erwarteten Wert.
- **Fehlermeldung** – Ein Hinweis darauf, was nicht wie vorgesehen funktioniert
  hat.
- **Protokoll (Log)** – Eine Aufzeichnung von Ereignissen und Meldungen. Sie
  kann private Daten enthalten.
- **Prüfsumme** – Ein berechneter Wert, mit dem sich Änderungen einer Datei
  erkennen lassen.

- **CI (Continuous Integration)** – Automatische Prüfungen, die beispielsweise
  beim Hochladen von Änderungen starten.
- **Workflow** – Ein festgelegter Arbeitsablauf. Bei GitHub Actions legt eine
  Datei fest, wann welche Schritte automatisch laufen.
- **Linter** – Ein Werkzeug, das Quellcode auf mögliche Fehler oder Verstöße
  gegen vereinbarte Regeln prüft.
- **Gegenprobe** – Bei der Einrichtung prüfst du, ob ein Test einen
  absichtlichen Fehler erkennt. Bei der Fehlersuche prüfst du mit einem
  zusätzlichen Versuch, ob die vermutete Ursache zutrifft.
- **Regressionstest** – Ein Test, der meldet, wenn ein bereits behobener Fehler
  erneut auftritt.
- **Rückgabecode** – Eine Zahl, die ein Programm beim Beenden zurückgibt. Bei
  den Prüfskripten bedeutet `0` Erfolg. Bei einem absichtlich fehlerhaften Test
  erwartest du einen Wert ungleich `0`.
- **Deployment** – Die Bereitstellung einer Software für den Einsatz, etwa auf
  einem Webserver.

[Zurück zur Übersicht](README.md) · [Prüfungen im Projekt](PRUEFUNGEN.md)
