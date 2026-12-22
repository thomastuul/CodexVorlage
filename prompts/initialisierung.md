# Initialisierung aus der Vorlage

Diese Auftragsschablonen helfen dabei, ein frisch kopiertes Repository mit Codex
kontrolliert an ein konkretes Projekt anzupassen. Kopiere den passenden
Textblock in deine Codex-Anfrage und ersetze die Platzhalter `[…]` durch echte
Angaben. Unbekannte Punkte dürfen als „noch offen“ markiert werden.

## 1. Gesamte Vorlage initialisieren

```text
Folge docs/INITIALISIERUNG.md. Initialisiere dieses Repository aus der
Codex-Projektvorlage für folgendes
Projekt:

Projektname: […]
Zweck in einem Satz: […]
Hauptnutzer und wichtigste Nutzungssituation: […]
Erster eigenständig nutzbarer Ablauf: […]
Sprache/Laufzeit: […]
Buildsystem oder Paketmanager: […]
Testframework: […]
Lint- und Formatwerkzeuge: […]
Betrieb lokal oder GitHub und CI-Anforderungen: […]
Externe Systeme oder sensible Daten: […]
Nicht-Ziele: […]

Passe nur die für die Initialisierung nötigen Dateien an:
- README.md
- AGENTS.md
- docs/ARCHITECTURE.md
- docs/PROJECT_PLAN.md
- scripts/project-check.sh
- .github/workflows/ci.yml oder .local-only und docs/ci.yml.example
- gegebenenfalls .gitignore und .env.example

Erfinde keine Projektarchitektur, Abhängigkeiten oder Prüfwerkzeuge, die aus den
Angaben nicht folgen. Markiere offene Entscheidungen ausdrücklich. Bei offenen
Pflichtentscheidungen stoppe mit Marker. Sonst entferne
.template-state erst als letzten Initialisierungsschritt. Führe danach
./scripts/doctor.sh und ./scripts/check.sh aus. Berichte geänderte Dateien,
Prüfergebnisse und verbleibende offene Punkte.
```

## 2. Projektcheck einrichten

```text
Richte scripts/project-check.sh für dieses Projekt ein.

Verwendete Werkzeuge:
- Build: […]
- Tests: […]
- Lint: […]
- Formatprüfung: […]
- Zusätzliche projektkritische Prüfung: […]

Der Check darf nicht nur erfolgreich enden, sondern muss echte projektbezogene
Prüfungen ausführen. Nutze Bash mit set -euo pipefail, halte die Befehle knapp
und nachvollziehbar und führe keine externen Schreibaktionen aus. Mache die
Datei
ausführbar. Führe danach ./scripts/doctor.sh und ./scripts/check.sh aus und
berichte die Ergebnisse.
```

## 3. Architektur und Projektplan konkretisieren

```text
Fülle docs/ARCHITECTURE.md und docs/PROJECT_PLAN.md anhand dieser Angaben aus:

Projektzweck: […]
Nutzerrollen: […]
Wichtigster Nutzerablauf: […]
Eingaben und Ausgaben: […]
Externe Systeme und Vertrauensgrenzen: […]
Dauerhaft gespeicherte Daten: […]
Sensible oder personenbezogene Daten: […]
Nicht-Ziele: […]
Erfolgskriterien: […]
Erster Lieferabschnitt: […]
Offene Entscheidungen: […]

Ersetze alle Platzhalter […]. Dokumentiere nur, was aus den Angaben ableitbar
ist. Wenn eine wichtige Information fehlt, schreibe sie als offene Entscheidung
statt sie zu erfinden. Führe anschließend ./scripts/doctor.sh aus und berichte,
ob noch Initialisierungsschritte offen sind.
```

## 4. Bestehende Initialisierung prüfen und abschließen

```text
Prüfe, ob dieses Repository vollständig aus der Vorlage initialisiert wurde.

Führe aus:
- ./scripts/doctor.sh
- ./scripts/check.sh

Wenn etwas fehlschlägt, behebe nur die Initialisierungsprobleme. Bei offenen
Pflichtentscheidungen stoppe mit Marker. Sonst entferne
.template-state nur dann, wenn alle fachlichen Platzhalter ersetzt, der
gewählte Betriebsmodus eingerichtet und scripts/project-check.sh mit echten
Prüfungen
angelegt wurde. Berichte anschließend:
- offene oder erledigte Initialisierungsschritte
- geänderte Dateien
- Prüfergebnisse
- verbleibende Risiken oder offene Entscheidungen
```

## 5. Minimalauftrag bei noch unklarer Werkzeugwahl

```text
Hilf mir, diese Codex-Projektvorlage für ein neues Projekt vorzubereiten, ohne
sie schon vollständig zu initialisieren.

Bekannt ist:
- Projektidee: […]
- Zielnutzer: […]
- wahrscheinlich verwendete Sprache oder Laufzeit: […]
- noch unklare Werkzeugentscheidung: […]

Lies README.md, AGENTS.md, docs/ARCHITECTURE.md, docs/PROJECT_PLAN.md und
scripts/check.sh. Schlage danach eine kurze Initialisierungsreihenfolge vor und
nenne die Entscheidungen, die ich vor dem Entfernen von .template-state treffen
muss. Bearbeite keine Dateien, außer ich bestätige den vorgeschlagenen Umfang.
```
