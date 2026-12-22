# Schnellstart mit KI-Assistenten

Zum ersten Mal hier? [Haushaltsbuch im Browser öffnen](EINSTEIGER.md) oder
[ein vorhandenes Projekt übernehmen](prompts/uebernahme.md). Der Minimal-Modus
ist für einen eigenen Versuch mit Bash gedacht.

Das [Glossar](docs/GLOSSAR.md) erklärt die Fachbegriffe in den Aufträgen.

Öffne eine eigene Kopie der Vorlage im KI-Assistenten deiner Wahl. Für ein neues
Projekt beginne mit dem Interview oder wähle weiter unten einen Projektauftrag
und ersetze die Platzhalter `[…]`. Für einen ersten Versuch reicht der
[Minimal-Modus](#minimal-modus).

[Assistenten einrichten](docs/ASSISTENTEN.md) erklärt die Mehrfachauswahl und
den Einstieg mit Codex, Claude Code, Gemini CLI, GitHub Copilot, Cursor,
OpenCode oder einem lokalen Modell.

![Beispiel, neues oder vorhandenes Projekt wählen](docs/assets/einstieg.svg)

## Geführter Einstieg

Dieser Weg eignet sich, wenn Projektumfang oder technische Entscheidungen noch
nicht vollständig feststehen. Der Assistent stellt die Fragen einzeln, erläutert
bei Bedarf Auswahlmöglichkeiten und fasst den geplanten Umfang zusammen. Bis zu
deiner Bestätigung werden keine Dateien geändert.

```text
Hilf mir Schritt für Schritt, mit dieser Vorlage mein eigenes Projekt
einzurichten.

Lies zuerst prompts/gefuehrte-initialisierung.md und folge der dort
beschriebenen Vorgehensweise. Prüfe zunächst den Stand der Projekteinrichtung
und stelle mir danach die nötigen Fragen einzeln in Alltagssprache.
Akzeptiere „noch offen“ als Antwort und erkläre
technische Auswahlmöglichkeiten kurz, wenn ich sie noch nicht beurteilen kann.

Fasse Ziel, bewusst ausgeschlossene Aufgaben, Entscheidungen, vorgesehene
Dateiänderungen, Kriterien für die erfolgreiche Umsetzung und Risiken
zusammen. Ändere keine Dateien, bevor ich diese Zusammenfassung ausdrücklich
bestätigt habe.
```

## Minimal-Modus

Du kannst eine Idee lokal ausprobieren, bevor du dich für ein Buildsystem
(Werkzeug zum Erstellen der Software) oder Testwerkzeug entscheidest. Sende zum
Beispiel diesen Auftrag an deinen Assistenten:

```text
Zeige mir im Minimal-Modus, wie ein kleines Bash-Skript einen Namen begrüßt.
Erstelle in examples/ ein neues Beispiel mit der Endung .sh. Überschreibe
keine Dateien. Lass .template-state, die automatischen Prüfungen (CI) und
Projektunterlagen unverändert. Führe ./scripts/check.sh --minimal aus. Starte
das Beispiel mit dem Namen Ada und prüfe, ob es genau „Hallo, Ada!“ ausgibt.
Berichte beide Ergebnisse.
```

`./scripts/check.sh --minimal` funktioniert auch dann, wenn die
Kennzeichnungsdatei `.template-state` noch vorhanden ist. Das Skript prüft
Struktur, die mit Git erfassten Änderungen (Diff) und Bash-Syntax. Die Beispiele
unter `examples/*.sh` werden dabei nur auf Syntax geprüft. Erst der separate
Aufruf zeigt, ob die Ausgabe stimmt.

Offene Punkte bei `./scripts/doctor.sh` und der Abbruch von `./scripts/check.sh`
sind in dieser Phase zu erwarten. Bevor du mit der Projektentwicklung beginnst,
folge der
[Checkliste zur Projekteinrichtung](README.md#checkliste-zur-projekteinrichtung).
Bei den folgenden Aufträgen steht CI für automatische Prüfungen. Ein
Testframework hilft dir, Tests zu schreiben und auszuführen. Ein Linter prüft
den Code auf mögliche Fehler.

## C++-Projekt

```text
Richte mein C++-Projekt gemäß docs/INITIALISIERUNG.md ein.
Arbeitsweise (lokal, GitHub, andere Plattform, offen): […]
Geräte und Betriebssysteme: […]
CI, externe Dienste und erlaubte Netzwerkzugriffe: […]
Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigster Anwendungsfall: […]
Erste eigenständig nutzbare Funktion: […]
C++-Standard: […]
Buildsystem: CMake oder noch offen: […]
Testframework: Catch2, GoogleTest oder noch offen: […]
Codeprüfung und Formatierung: clang-tidy, clang-format oder noch offen: […]
Externe Systeme oder sensible Daten: […]
Was ausdrücklich ausgeschlossen ist: […]

Verwende nur die ausgewählten Werkzeuge. Ohne echte Tests bleibt
.template-state erhalten. Prüfe, ob die Tests im Normalfall bestehen und
absichtliche Fehler erkennen. Entferne .template-state erst danach und mit
meiner ausdrücklichen Zustimmung. Halte an, solange notwendige Entscheidungen
ausstehen.
```

## Java-Projekt

```text
Richte mein Java-Projekt gemäß docs/INITIALISIERUNG.md ein.
Arbeitsweise (lokal, GitHub, andere Plattform, offen): […]
Geräte und Betriebssysteme: […]
CI, externe Dienste und erlaubte Netzwerkzugriffe: […]
Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigster Anwendungsfall: […]
Erste eigenständig nutzbare Funktion: […]
Java-Version: […]
Buildsystem: Maven, Gradle oder noch offen: […]
Testframework: JUnit oder noch offen: […]
Codeprüfung und Formatierung (Checkstyle, Spotless, Error Prone oder offen): […]
Externe Systeme oder sensible Daten: […]
Was ausdrücklich ausgeschlossen ist: […]

Füge Frameworks (Grundgerüste wie Spring) nur mit meiner Zustimmung hinzu.
Prüfe, ob die Tests im Normalfall bestehen und absichtliche Fehler erkennen.
Entferne .template-state erst danach und mit meiner ausdrücklichen Zustimmung.
Halte an, solange notwendige Entscheidungen ausstehen.
```

## Webentwicklungs-Projekt

```text
Richte mein Webentwicklungs-Projekt gemäß docs/INITIALISIERUNG.md ein.
Arbeitsweise (lokal, GitHub, andere Plattform, offen): […]
Geräte und Betriebssysteme: […]
CI, externe Dienste und erlaubte Netzwerkzugriffe: […]
Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigster Anwendungsfall: […]
Erste eigenständig nutzbare Funktion: […]
Frontend, Backend oder Fullstack: […]
Sprache und Umgebung (TypeScript, JavaScript, Python, Java oder offen): […]
Frameworks: […]
Paketmanager und Buildsystem: npm, pnpm, uv, Maven oder noch offen: […]
Testarten: Unit, Integration, End-to-End oder noch offen: […]
Codeprüfung und Formatierung: […]
Browser- oder API-Prüfungen: […]
Externe Systeme, Authentifizierung oder sensible Daten: […]
Was ausdrücklich ausgeschlossen ist: […]

Dokumentiere Übergänge zwischen Bereichen mit unterschiedlichen
Sicherheitsanforderungen, Schnittstellen und sensible Daten in
docs/ARCHITECTURE.md. Lege für offene Werkzeugfragen keine Dateien an. Prüfe,
ob die Tests im Normalfall bestehen und absichtliche Fehler erkennen. Entferne
.template-state erst danach und mit meiner ausdrücklichen Zustimmung. Halte
an, solange notwendige Entscheidungen ausstehen.
```

## Videoprojekt

```text
Richte mein Videoprojekt gemäß docs/INITIALISIERUNG.md ein.
Arbeitsweise (lokal, GitHub, andere Plattform, offen): […]
Geräte und Betriebssysteme: […]
CI, externe Dienste und erlaubte Netzwerkzugriffe: […]
Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigster Anwendungsfall: […]
Erste eigenständig nutzbare Funktion: […]
Art des Projekts: Videopipeline, Schnittautomation, Rendering,
  Lernvideo oder noch offen: […]
Sprache und Umgebung (Python, Node.js, C++, Shell oder offen): […]
Wichtige Werkzeuge: ffmpeg, Blender, Manim, MoviePy oder noch offen: […]
Ein- und Ausgaben: […]
Testbare Qualitätskriterien: Dateiformat, Dauer, Auflösung, Tonspur
  oder noch offen: […]
Umgang mit großen Mediendateien und erzeugten Dateien: […]
Externe Systeme oder sensible Daten: […]
Was ausdrücklich ausgeschlossen ist: […]

Erzeuge keine Beispielmedien oder großen Binärdateien. Dokumentiere Ein- und
Ausgaben sowie erzeugte Dateien in Architektur und Projektplan. Prüfe mit
kleinen reproduzierbaren Fällen ohne große Mediendateien. Prüfe, ob die Tests
im Normalfall bestehen und absichtliche Fehler erkennen. Entferne
.template-state erst danach und mit meiner ausdrücklichen Zustimmung. Halte
an, solange notwendige Entscheidungen ausstehen.
```

## Wenn die Werkzeugwahl noch unklar ist

```text
Hilf mir, diese KI-Projektvorlage für ein neues Projekt vorzubereiten, ohne
sie schon vollständig einzurichten.

Projektidee: […]
Zielnutzer: […]
Wahrscheinlich verwendete Sprache oder Ausführungsumgebung: […]
Noch unklare Werkzeugentscheidung: […]
Besondere Risiken oder Grenzen: […]

Lies README.md, SCHNELLSTART.md, AGENTS.md, docs/ARCHITECTURE.md,
docs/PROJECT_PLAN.md und scripts/check.sh. Schlage eine kurze Reihenfolge für
die Einrichtung vor und nenne die Entscheidungen, die vor dem Entfernen von
.template-state getroffen werden müssen. Bearbeite keine Dateien, außer ich
bestätige den vorgeschlagenen Umfang.
```

## Direkt ausprobieren

Die Anforderung lautet, Ada zu begrüßen und fehlende Namen mit Code 2
abzuweisen. Das [Bash-Beispiel](docs/examples/minimal/gruss.sh) und der
[Verhaltenstest](docs/examples/minimal/test.sh) zeigen eine mögliche Umsetzung.
Dein Assistent kann das Beispiel für dich starten. Alternativ öffne ein
[Terminal](docs/TERMINAL.md) im obersten Projektordner und verwende Bash.

```bash
./docs/examples/minimal/gruss.sh Ada
./docs/examples/minimal/test.sh
```

Du erhältst „Hallo, Ada!“ und „Beide Fälle erfolgreich.“ Probiere separat eine
falsche Erwartung aus. Dieser Test muss mit Code 1 scheitern.

```bash
./docs/examples/minimal/test.sh "Hallo, Max!"
```

Die Meldung „Unerwartete Ausgabe: Hallo, Ada!“ ist hier beabsichtigt, denn der
Test erwartet Max.

Die komplette Vorlage prüfst du mit `./scripts/check.sh --template`.
