# Schnellstart mit Codex

Diese Anleitung zeigt zwei Wege, wie Codex die Vorlage für ein konkretes Projekt
initialisieren kann: ein geführtes Interview für noch unklare Entscheidungen und
fertige Textblöcke für bereits bekannte Projektangaben.

Die Beispiele sind bewusst Startpunkte. Codex soll daraus keine Architektur,
Abhängigkeiten oder Prüfwerkzeuge erfinden, die nicht aus deinen Angaben folgen.
Wenn eine Entscheidung noch fehlt, soll Codex sie als offen markieren.

## Vorgehen

1. Repository aus dieser Vorlage kopieren.
2. Den geführten Einstieg oder ein passendes Projektbeispiel unten auswählen.
3. Den Textblock an Codex senden; bei einem Projektbeispiel zuvor die Platzhalter
   ausfüllen oder ausdrücklich als „noch offen“ markieren.
4. Beim geführten Einstieg erst die Zusammenfassung prüfen und dann die
   Dateiänderungen bestätigen.
5. Erst nach erfolgreichem `./scripts/doctor.sh` und `./scripts/check.sh` mit der
   fachlichen Implementierung beginnen.

## Geführter Einstieg

Dieser Weg eignet sich, wenn Projektumfang oder technische Entscheidungen noch
nicht vollständig feststehen. Codex stellt die Fragen in kleinen Gruppen,
erläutert bei Bedarf Auswahlmöglichkeiten und fasst den geplanten Umfang
zusammen. Bis zu deiner Bestätigung werden keine Dateien geändert.

```text
Hilf mir interaktiv, dieses Repository aus der Codex-Projektvorlage zu
initialisieren.

Lies zuerst prompts/gefuehrte-initialisierung.md und folge der dort beschriebenen
Vorgehensweise. Prüfe zunächst den Vorlagenzustand und stelle mir danach die
nötigen Fragen in kleinen, thematisch zusammengehörigen Gruppen. Akzeptiere
„noch offen“ als Antwort und erkläre technische Auswahlmöglichkeiten kurz, wenn
ich sie noch nicht beurteilen kann.

Fasse Ziel, Nicht-Ziele, Entscheidungen, vorgesehene Dateiänderungen,
Akzeptanzkriterien und Risiken zusammen. Ändere keine Dateien, bevor ich diese
Zusammenfassung ausdrücklich bestätigt habe.
```

Wenn die wesentlichen Projektangaben bereits bekannt sind, kann stattdessen
direkt eines der folgenden Beispiele verwendet werden.

## C++-Projekt

```text
Initialisiere dieses Repository aus der Codex-Projektvorlage für ein C++-Projekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
C++-Standard: […]
Buildsystem: CMake oder noch offen: […]
Testframework: Catch2, GoogleTest oder noch offen: […]
Lint- und Formatwerkzeuge: clang-tidy, clang-format oder noch offen: […]
CI-Anforderungen: Linux, weitere Plattformen oder noch offen: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe nur die für die Initialisierung nötigen Dateien an. Richte
scripts/project-check.sh so ein, dass es echte projektbezogene Prüfungen ausführt
und ohne passende Werkzeugentscheidung nicht fälschlich grün wird. Entferne
.template-state erst als letzten Schritt. Führe danach ./scripts/doctor.sh und
./scripts/check.sh aus und berichte geänderte Dateien, Prüfergebnisse und offene
Entscheidungen.
```

## Java-Projekt

```text
Initialisiere dieses Repository aus der Codex-Projektvorlage für ein Java-Projekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
Java-Version: […]
Buildsystem: Maven, Gradle oder noch offen: […]
Testframework: JUnit oder noch offen: […]
Lint- und Formatwerkzeuge: Checkstyle, Spotless, Error Prone oder noch offen: […]
CI-Anforderungen: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe README.md, AGENTS.md, docs/ARCHITECTURE.md, docs/PROJECT_PLAN.md,
scripts/project-check.sh und .github/workflows/ci.yml nur so weit an, wie es für
die Initialisierung nötig ist. Erfinde keine Frameworks wie Spring, wenn sie nicht
angegeben sind. Entferne .template-state erst als letzten Schritt. Führe danach
./scripts/doctor.sh und ./scripts/check.sh aus.
```

## Webentwicklungs-Projekt

```text
Initialisiere dieses Repository aus der Codex-Projektvorlage für ein
Webentwicklungs-Projekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
Frontend, Backend oder Fullstack: […]
Sprache und Laufzeit: TypeScript, JavaScript, Python, Java oder noch offen: […]
Frameworks: […]
Paketmanager und Buildsystem: npm, pnpm, uv, Maven oder noch offen: […]
Testarten: Unit, Integration, End-to-End oder noch offen: […]
Lint- und Formatwerkzeuge: […]
Browser- oder API-Prüfungen: […]
Externe Systeme, Authentifizierung oder sensible Daten: […]
Nicht-Ziele: […]

Initialisiere die Vorlage kontrolliert. Dokumentiere Vertrauensgrenzen,
öffentliche Schnittstellen und sensible Daten in docs/ARCHITECTURE.md. Richte
scripts/project-check.sh mit echten Prüfungen ein. Wenn Framework oder Testwerkzeug
noch offen sind, markiere diese Punkte als offene Entscheidung statt Dateien dafür
anzulegen. Entferne .template-state erst als letzten Schritt und führe danach
./scripts/doctor.sh sowie ./scripts/check.sh aus.
```

## Videoprojekt

```text
Initialisiere dieses Repository aus der Codex-Projektvorlage für ein Videoprojekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
Art des Projekts: Videopipeline, Schnittautomation, Rendering, Lernvideo oder noch offen: […]
Sprache und Laufzeit: Python, Node.js, C++, Shell oder noch offen: […]
Wichtige Werkzeuge: ffmpeg, Blender, Manim, MoviePy oder noch offen: […]
Ein- und Ausgaben: […]
Testbare Qualitätskriterien: Dateiformat, Dauer, Auflösung, Tonspur oder noch offen: […]
Umgang mit großen Mediendateien und Artefakten: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe die Vorlage an dieses Videoprojekt an, ohne Beispielmedien oder große
Binärdateien anzulegen. Dokumentiere Eingaben, Ausgaben, Artefakte und Grenzen in
docs/ARCHITECTURE.md und docs/PROJECT_PLAN.md. Richte scripts/project-check.sh mit
kleinen, reproduzierbaren Prüfungen ein, die ohne große Mediendateien laufen.
Entferne .template-state erst als letzten Schritt. Führe danach ./scripts/doctor.sh
und ./scripts/check.sh aus.
```

## Wenn die Werkzeugwahl noch unklar ist

```text
Hilf mir, diese Codex-Projektvorlage für ein neues Projekt vorzubereiten, ohne
sie schon vollständig zu initialisieren.

Projektidee: […]
Zielnutzer: […]
Wahrscheinlich verwendete Sprache oder Laufzeit: […]
Noch unklare Werkzeugentscheidung: […]
Besondere Risiken oder Grenzen: […]

Lies README.md, SCHNELLSTART.md, AGENTS.md, docs/ARCHITECTURE.md,
docs/PROJECT_PLAN.md und scripts/check.sh. Schlage eine kurze
Initialisierungsreihenfolge vor und nenne die Entscheidungen, die vor dem
Entfernen von .template-state getroffen werden müssen. Bearbeite keine Dateien,
außer ich bestätige den vorgeschlagenen Umfang.
```
