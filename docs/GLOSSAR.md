# Glossar

Du kannst beim [Schnellstart](../SCHNELLSTART.md) technische Fragen mit „noch
offen“ beantworten. Bitte den Assistenten dann, die Möglichkeiten an deinem
Projekt zu erklären.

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

## Änderungen gemeinsam bearbeiten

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
