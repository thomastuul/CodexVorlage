# Projekteinrichtung aus der Vorlage

Diese Auftragsvorlagen helfen dabei, ein frisch kopiertes Repository mit
KI-Unterstützung kontrolliert an ein konkretes Projekt anzupassen. Kopiere den
passenden Textblock in deine Anfrage und ersetze die Platzhalter `[…]` durch
echte Angaben. Unbekannte Punkte dürfen als „noch offen“ markiert werden.

## 1. Eigenes Projekt einrichten

```text
Folge docs/INITIALISIERUNG.md. Richte mit dieser Vorlage folgendes Projekt
ein:

KI-Assistenten (Mehrfachauswahl oder offen): […]
Projektname: […]
Nutzung und Weitergabe: […]
Eigene Lizenz oder noch offen: […]
Autor oder Herausgeber mit Rolle und gewünschtem Wortlaut oder keine Angabe: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigster Anwendungsfall: […]
Erste eigenständig nutzbare Funktion: […]
Sprache/Ausführungsumgebung: […]
Buildsystem oder Paketmanager: […]
Testframework: […]
Codeprüfung und Formatierung: […]
Arbeitsweise (lokal, GitHub, andere Plattform, offen): […]
Geräte und Betriebssysteme, CI und erlaubte Netzwerkzugriffe: […]
Externe Systeme oder sensible Daten: […]
Was ausdrücklich ausgeschlossen ist: […]

Passe nur die für die Projekteinrichtung nötigen Dateien an:
- README.md, docs/UEBERGABE.md und betroffene Links etwa in docs/English.md
- Vorlagenhinweise nach docs/HERKUNFT.md und
  LICENSES/KI-Projektvorlage-Apache-2.0.txt gemäß docs/INITIALISIERUNG.md
- eigene LICENSE und AUTOR.md nur nach bestätigter Wahl
- AGENTS.md
- docs/ARCHITECTURE.md
- docs/PROJECT_PLAN.md
- scripts/project-check.sh und docs/PRUEFNACHWEIS.md
- .github/workflows/ci.yml oder .local-only und docs/ci.yml.example
- gegebenenfalls .gitignore und .env.example

Erfinde keine Projektarchitektur, Abhängigkeiten oder Prüfwerkzeuge, die aus
den Angaben nicht folgen. Markiere offene Entscheidungen ausdrücklich. Solange
notwendige Entscheidungen ausstehen, halte an und behalte .template-state.
Entferne .template-state erst am Ende, wenn beide Testfälle das erwartete
Ergebnis liefern und ich zugestimmt habe. Führe danach ./scripts/doctor.sh und
./scripts/check.sh aus. Berichte geänderte Dateien, Prüfergebnisse und
verbleibende offene Punkte.
```

## 2. Projektprüfung einrichten

```text
Folge docs/INITIALISIERUNG.md für die Projektprüfung.

Verwendete Werkzeuge:
- Build: […]
- Tests: […]
- Lint: […]
- Formatprüfung: […]
- Zusätzliche projektkritische Prüfung: […]

Der Check darf nicht nur erfolgreich enden, sondern muss echte projektbezogene
Prüfungen ausführen. Nutze Bash mit set -euo pipefail, halte die Befehle knapp
und nachvollziehbar und ändere nichts an externen Systemen. Mache die Datei
ausführbar. Prüfe sie direkt mit einem gültigen und einem absichtlich
fehlerhaften Fall und dokumentiere beide Ergebnisse. Führe ./scripts/doctor.sh
aus. Nutze ./scripts/check.sh erst nach abgeschlossener Einrichtung ohne
.template-state.
```

## 3. Architektur und Projektplan konkretisieren

```text
Fülle docs/ARCHITECTURE.md und docs/PROJECT_PLAN.md anhand dieser Angaben aus:

Projektzweck: […]
Nutzerrollen: […]
Wichtigster Nutzerablauf: […]
Eingaben und Ausgaben: […]
Externe Systeme und Übergänge zwischen Bereichen mit unterschiedlichen
Sicherheitsanforderungen: […]
Dauerhaft gespeicherte Daten: […]
Sensible oder personenbezogene Daten: […]
Was ausdrücklich ausgeschlossen ist: […]
Erfolgskriterien: […]
Erster Umsetzungsschritt: […]
Offene Entscheidungen: […]

Ersetze alle Platzhalter […]. Dokumentiere nur, was aus den Angaben ableitbar
ist. Wenn eine wichtige Information fehlt, schreibe sie als offene Entscheidung
statt sie zu erfinden. Führe anschließend ./scripts/doctor.sh aus und berichte,
ob noch Schritte zur Einrichtung offen sind.
```

## 4. Bestehende Projekteinrichtung prüfen und abschließen

```text
Prüfe, ob dieses Repository vollständig aus der Vorlage eingerichtet wurde.

Folge docs/INITIALISIERUNG.md ab der Diagnose. Behebe ausschließlich
Einrichtungsprobleme. Teste den Normalfall und einen absichtlich fehlerhaften
Fall. Warte vor dem Entfernen von .template-state auf meine Freigabe. Berichte
offene Punkte, geänderte Dateien, Prüfergebnisse und verbleibende Risiken.
```

## 5. Minimalauftrag bei noch unklarer Werkzeugwahl

```text
Hilf mir, diese KI-Projektvorlage für ein neues Projekt vorzubereiten, ohne
sie schon vollständig einzurichten.

Bekannt ist:
- Projektidee: […]
- Zielnutzer: […]
- wahrscheinlich verwendete Sprache oder Ausführungsumgebung: […]
- noch unklare Werkzeugentscheidung: […]

Lies README.md, AGENTS.md, docs/ARCHITECTURE.md, docs/PROJECT_PLAN.md und
scripts/check.sh. Schlage danach eine kurze Reihenfolge für die Einrichtung
vor und nenne die Entscheidungen, die ich vor dem Entfernen von
.template-state treffen muss. Bearbeite keine Dateien, außer ich bestätige den
vorgeschlagenen Umfang.
```
