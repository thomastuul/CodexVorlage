# Vom Muster zum eigenen Projekt

![Von der Vorlage über die Diagnose zum geprüften Projekt](assets/initialisierung.svg)

## 1. Vorlage

Arbeite in einer eigenen Kopie. Prüfe Arbeitsbaum, Branch und Ziel von
`origin` lokal. Ändere das Remote nur mit Auftrag. Verwende für einen
ersten Versuch `./scripts/check.sh --minimal`. Die Vorlagenpflege verwendet
`./scripts/check.sh --template` mit Git und Ruby samt YAML-Standardbibliothek.

## 2. In Vorbereitung

Berücksichtige die [Assistentenauswahl](ASSISTENTEN.md). Zeige die Vorschau
vor der Bestätigung und richte danach nur bestätigte Assistenten ein. Bei
offener Auswahl bleibt die Einrichtung unverändert.

Kläre Zweck, Nutzer, ersten Ablauf, Nicht-Ziele, Werkzeuge, Daten und
Erfolgskriterien. Bestätige den Umfang vor der Umsetzung. Solange eine
Entscheidung echte Tests verhindert, behalte `.template-state` und beschreibe
den nächsten Schritt. Die Diagnose erkennt die Vorbereitung unter anderem an ausgefüllten
Dokumenten, Projektcheck oder lokalem Marker.

![Lokale Prüfungen und GitHub Actions im Vergleich](assets/betriebsart.svg)

1. Passe README, Badges, Links, Projektregeln und Pfade an. Erhalte
   Herkunft und Lizenzhinweise. Ersetze beide Dokumentvorlagen in `docs/`
   für Architektur und Projektplan durch konkrete Inhalte.
2. Wähle den Betrieb. Lokal verschiebst du die mitgelieferte
   `.github/workflows/ci.yml` nach `docs/ci.yml.example` ohne etwas zu
   überschreiben und legst im Projektstamm die Datei `.local-only` an.
   GitHub verwendet die aktive Workflowdatei ohne lokalen Marker.
   Im lokalen Modus dürfen keine YAML-Workflows aktiv bleiben.
   Für optionale GitHub Actions verwende das GitHub-Profil.
   Andere Plattformen verwenden zunächst lokale Prüfungen.
3. Für GitHub benötigst du Ruby mit YAML-Unterstützung lokal und im Runner.
   Behalte die Ereignisse push und pull_request und den verpflichtenden
   Job verify. Behalte genau einen Checkout mit vollständiger Historie
   (fetch-depth 0) vor der Prüfung. Lasse ref, repository, path und
   sparse-checkout ungesetzt. Behalte den Aufruf von `bash scripts/ci-diff.sh`
   mit PR_BASE und PUSH_BEFORE zwischen
   Checkout und Verify. Ersetze den Verify-Befehl durch
   `./scripts/check.sh` in einem eigenen unbedingten run-Schritt ohne
   Fehlertoleranz. Verwende ungefilterte Ereignisse, keine run-Defaults
   und weder abweichendes Arbeitsverzeichnis noch eigene Shell außer bash.
   Prüfe Warnungen zu Checkout, Rechten und Zeitlimit und dokumentiere
   begründete Ausnahmen im Projektplan.
   Der Parser unterstützt direkte Aufrufe, keine Wrapper.
   Die statische Prüfung ersetzt keinen erfolgreichen CI-Lauf.
4. Richte eine ausführbare Bash-Datei `scripts/project-check.sh` mit echten
   Prüfungen ein. Verwende `set -euo pipefail` und reiche Fehler weiter.
   Der Projektcheck startet das Skript mit Bash, errexit und pipefail.
   Teste es direkt mit einem gültigen Fall und in einer
   isolierten Kopie mit einer gezielt verletzten Erwartung. Nur der zweite
   Aufruf darf scheitern. Inhalt und Syntax allein belegen keine Testwirkung.
   Bei ausbleibendem Fehler stoppe mit Marker und korrigiere den Test.
   Erstelle erst nach erfolgreicher Gegenprobe `docs/PRUEFNACHWEIS.md`.
   Beschreibe je Zeile den tatsächlichen Aufruf, Fall und Rückgabecode.
   Ersetze 1 durch den tatsächlichen Fehlercode von 1 bis 255.
   Die automatische Kontrolle prüft die Form, nicht die Wahrheit der Angaben.

   ```text
   Positiv: […] Code 0
   Negativ: […] Code 1
   Prüfsumme: […]
   ```

   Verwende jede Zeile genau einmal ohne Einrückung. Übernimm für
   die Prüfsumme die Ausgabe von `cksum < scripts/project-check.sh`.
   Wiederhole beide Tests nach Skriptänderungen und erneuere den Nachweis.
   Die Prüfsumme dient ausschließlich dem Erkennen veralteter Nachweise.

5. Führe `./scripts/doctor.sh` aus. Kläre offene Punkte außer dem Marker.
   Prüfe auch die Zieladresse, bevor du veröffentlichst.

## 3. Abschluss

Entferne den Marker erst nach erfolgreicher Gegenprobe und Freigabe.
Führe `./scripts/doctor.sh` und `./scripts/check.sh` erneut aus.
Nur bei Erfolg beider Befehle ist die Einrichtung abgeschlossen.
Ohne Marker und mit offenen Punkten lautet der Status „Unvollständig“.
Ein lokaler Marker mit aktiven Workflows ergibt „Ungültig“.
Bei Fehlern berichte den konkreten Hinderungsgrund und setze die
Einrichtung fort. Ein fehlender Marker allein belegt keinen Erfolg.
