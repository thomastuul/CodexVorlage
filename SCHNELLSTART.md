# Schnellstart mit Codex

Öffne eine eigene Kopie der Vorlage in Codex. Für ein neues Projekt beginne
mit dem Interview oder wähle weiter unten einen Projektauftrag und ersetze
die Platzhalter `[…]`. Für einen ersten Versuch reicht der
[Minimal-Modus](#minimal-modus).

## Geführter Einstieg

Dieser Weg eignet sich, wenn Projektumfang oder technische Entscheidungen noch
nicht vollständig feststehen. Codex stellt die Fragen in kleinen Gruppen,
erläutert bei Bedarf Auswahlmöglichkeiten und fasst den geplanten Umfang
zusammen. Bis zu deiner Bestätigung werden keine Dateien geändert.

```text
Hilf mir interaktiv, dieses Repository aus der Codex-Projektvorlage zu
initialisieren.

Lies zuerst prompts/gefuehrte-initialisierung.md und folge der dort
beschriebenen
Vorgehensweise. Prüfe zunächst den Vorlagenzustand und stelle mir danach die
nötigen Fragen in kleinen, thematisch zusammengehörigen Gruppen. Akzeptiere
„noch offen“ als Antwort und erkläre technische Auswahlmöglichkeiten kurz, wenn
ich sie noch nicht beurteilen kann.

Fasse Ziel, Nicht-Ziele, Entscheidungen, vorgesehene Dateiänderungen,
Akzeptanzkriterien und Risiken zusammen. Ändere keine Dateien, bevor ich diese
Zusammenfassung ausdrücklich bestätigt habe.
```

## Minimal-Modus

Du kannst eine Idee lokal ausprobieren, bevor du dich für ein Buildsystem
oder Testwerkzeug entscheidest. Sende zum Beispiel diesen Auftrag an Codex:

```text
Zeige mir im Minimal-Modus, wie ein kleines Bash-Skript einen Namen begrüßt.
Erstelle in examples/ ein neues Beispiel mit der Endung .sh. Überschreibe
keine Dateien. Lass .template-state, CI und Projektunterlagen unverändert.
Führe ./scripts/check.sh --minimal aus. Starte das Beispiel mit dem Namen
Ada und prüfe, ob es genau „Hallo, Ada!“ ausgibt. Berichte beide Ergebnisse.
```

`./scripts/check.sh --minimal` funktioniert mit vorhandenem Vorlagenmarker.
Es prüft Struktur, Git-Diff und Bash-Syntax. Die Beispiele unter
`examples/*.sh` werden dabei nur auf Syntax geprüft. Erst der separate
Aufruf zeigt, ob die Ausgabe stimmt.

Offene Punkte bei `./scripts/doctor.sh` und der Abbruch von
`./scripts/check.sh` sind in dieser Phase zu erwarten. Bevor du mit der
Projektentwicklung beginnst, folge der
[Initialisierungscheckliste](README.md#initialisierungscheckliste).
Die folgenden Aufträge helfen dir dabei.

## C++-Projekt

```text
Folge docs/INITIALISIERUNG.md. Initialisiere dieses Repository aus der
Codex-Projektvorlage für ein C++-Projekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
C++-Standard: […]
Buildsystem: CMake oder noch offen: […]
Testframework: Catch2, GoogleTest oder noch offen: […]
Lint- und Formatwerkzeuge: clang-tidy, clang-format oder noch offen: […]
Betrieb lokal oder GitHub und CI-Anforderungen: Linux, weitere Plattformen
oder noch offen: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe nur die für die Initialisierung nötigen Dateien an. Richte
scripts/project-check.sh so ein, dass es echte projektbezogene Prüfungen
ausführt
und ohne passende Werkzeugentscheidung nicht fälschlich grün wird. Bei offenen
Pflichtentscheidungen stoppe mit Marker. Sonst entferne
.template-state erst als letzten Schritt. Führe danach ./scripts/doctor.sh und
./scripts/check.sh aus und berichte geänderte Dateien, Prüfergebnisse und offene
Entscheidungen.
```

## Java-Projekt

```text
Folge docs/INITIALISIERUNG.md. Initialisiere dieses Repository aus der
Codex-Projektvorlage für ein Java-Projekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
Java-Version: […]
Buildsystem: Maven, Gradle oder noch offen: […]
Testframework: JUnit oder noch offen: […]
Lint- und Formatwerkzeuge: Checkstyle, Spotless, Error Prone oder noch offen:
[…]
Betrieb lokal oder GitHub und CI-Anforderungen: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe README.md, AGENTS.md, docs/ARCHITECTURE.md, docs/PROJECT_PLAN.md,
scripts/project-check.sh und .github/workflows/ci.yml nur so weit an, wie es für
die Initialisierung nötig ist. Erfinde keine Frameworks wie Spring, wenn sie
nicht
angegeben sind. Bei offenen Pflichtentscheidungen stoppe mit Marker. Sonst
entferne .template-state erst als letzten Schritt. Führe danach
./scripts/doctor.sh und ./scripts/check.sh aus.
```

## Webentwicklungs-Projekt

```text
Folge docs/INITIALISIERUNG.md. Initialisiere dieses Repository aus der
Codex-Projektvorlage für ein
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
scripts/project-check.sh mit echten Prüfungen ein. Wenn Framework oder
Testwerkzeug
noch offen sind, markiere diese Punkte als offene Entscheidung statt Dateien
dafür
anzulegen. Bei offenen Pflichtentscheidungen stoppe mit Marker. Sonst entferne
.template-state erst als letzten Schritt und führe danach
./scripts/doctor.sh sowie ./scripts/check.sh aus.
```

## Videoprojekt

```text
Folge docs/INITIALISIERUNG.md. Initialisiere dieses Repository aus der
Codex-Projektvorlage für ein Videoprojekt.

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
Art des Projekts: Videopipeline, Schnittautomation, Rendering,
  Lernvideo oder noch offen: […]
Sprache und Laufzeit: Python, Node.js, C++, Shell oder noch offen: […]
Wichtige Werkzeuge: ffmpeg, Blender, Manim, MoviePy oder noch offen: […]
Ein- und Ausgaben: […]
Testbare Qualitätskriterien: Dateiformat, Dauer, Auflösung, Tonspur
  oder noch offen: […]
Umgang mit großen Mediendateien und Artefakten: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe die Vorlage an dieses Videoprojekt an, ohne Beispielmedien oder große
Binärdateien anzulegen. Dokumentiere Eingaben, Ausgaben, Artefakte und Grenzen
in
docs/ARCHITECTURE.md und docs/PROJECT_PLAN.md. Richte scripts/project-check.sh
mit
kleinen, reproduzierbaren Prüfungen ein, die ohne große Mediendateien laufen.
Bei offenen Pflichtentscheidungen stoppe mit Marker. Sonst entferne
.template-state erst als letzten Schritt. Führe danach ./scripts/doctor.sh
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

## Direkt ausprobieren

Die Anforderung lautet, Ada zu begrüßen und fehlende Namen mit Code 2
abzuweisen. Das [Bash-Beispiel](docs/examples/minimal/gruss.sh) und der
[Verhaltenstest](docs/examples/minimal/test.sh) zeigen eine mögliche
Codex-Umsetzung. Starte im Projektstamm mit Bash.

```bash
./docs/examples/minimal/gruss.sh Ada
./docs/examples/minimal/test.sh
```

Du erhältst „Hallo, Ada!“ und „Beide Fälle erfolgreich.“ Probiere separat
eine falsche Erwartung aus. Dieser Test muss mit Code 1 scheitern.

```bash
./docs/examples/minimal/test.sh "Hallo, Max!"
```

Die komplette Vorlage prüfst du mit `./scripts/check.sh --template`.
