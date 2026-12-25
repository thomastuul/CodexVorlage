# Vom Muster zum eigenen Projekt

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](../EINSTEIGER.md#4-prüfe-den-plan)

![Von der Vorlage über die Diagnose zum geprüften Projekt](assets/initialisierung.svg)

## 1. Vorlage

Arbeite in einer eigenen Kopie. Bei einem ZIP ohne Git-Historie gibt es noch
keinen Branch und kein `origin`. Halte das fest und kläre vor Git-Schritten, ob
eine Versionsverwaltung eingerichtet werden soll. Prüfe bei einem vorhandenen
[Git-Projekt](GLOSSAR.md#änderungen-gemeinsam-bearbeiten) den aktuellen Stand.
Prüfe dabei die Arbeitskopie, den Entwicklungszweig (Branch) und die Adresse des
entfernten Repositorys `origin` lokal. Ändere die Adresse des entfernten
Repositorys nur mit Auftrag. Verwende für einen ersten Versuch
`./scripts/check.sh --minimal`. Für die Weiterentwicklung der Vorlage brauchst
du `./scripts/check.sh --template` mit Git und Ruby samt
YAML-Standardbibliothek.

Die Datei `.template-state` zeigt an, dass die Einrichtung noch offen ist. Mit
`.local-only` wählst du lokale Prüfungen. Ein Workflow ist ein automatischer
Ablauf, etwa für Tests auf GitHub.

### Entwicklungsnotizen der Vorlage

Bei einer Git-Kopie können unter `docs/entwicklung/` der Projektplan und
die Übergabe zur Vorlagenpflege liegen. Sie gehören nicht zum eigenen
Projektstand. Verwende dafür `docs/PROJECT_PLAN.md` und `docs/UEBERGABE.md`.
Übernimm beim Kopieren nur die Dateien aus `scripts/template-files.txt`.
Beim Einrichten direkt im Klon kläre die Entfernung der beiden
Pflegenotizen und der zugehörigen Exportregeln vorab. Lösche keine
eigenen Inhalte. Git-Archive schließen die beiden Notizen bereits aus.

## 2. In Vorbereitung

Berücksichtige die [Assistentenauswahl](ASSISTENTEN.md). Zeige die Vorschau vor
der Bestätigung und richte danach nur bestätigte Assistenten ein. Bei offener
Auswahl bleibt die Einrichtung unverändert.

Kläre Zweck, Nutzer, ersten Ablauf, bewusst ausgeschlossene Aufgaben, Werkzeuge,
Daten und Erfolgskriterien. Lass den Umfang vor der Umsetzung bestätigen.
Solange eine Entscheidung echte Tests verhindert, behalte `.template-state` und
beschreibe den nächsten Schritt. Die Diagnose erkennt die Vorbereitung unter
anderem an ausgefüllten Dokumenten, Projektprüfung oder `.local-only`.

### Herkunft der Vorlage und eigene Angaben

Kläre Nutzung und Weitergabe, Lizenzwahl und Namensnennung getrennt. Erkläre
passende Optionen, auch für private und kommerzielle Nutzung. Halte offene
Fragen im Projektplan fest. Lizenzwahl und Namensnennung dürfen für die lokale
Einrichtung offenbleiben. Zeige die folgenden Schritte im Plan und führe sie
erst nach Bestätigung in der Projektkopie aus.

1. Prüfe, ob `LICENSE` und `AUTOR.md` noch die Vorlagenangaben enthalten.
   Erhalte vorhandene Projektangaben. Überschreibe keine Ziele. Prüfe bei
   Wiederaufnahme bereits verschobene Dateien und kläre Konflikte zuerst.
2. Verschiebe die Apache-Lizenz unverändert nach
   `LICENSES/KI-Projektvorlage-Apache-2.0.txt`. Überführe die bisherigen
   Herkunftsangaben aus `AUTOR.md` nach `docs/HERKUNFT.md`. Nenne dort die
   KI-Projektvorlage, ihre Quelle, die übernommenen Bestandteile und den
   relativen Pfad zum Lizenztext. Ordne die bisherigen Namen ausdrücklich nur
   der Vorlage zu.
3. Lege eine eigene `LICENSE` nur für eine ausdrücklich gewählte Projektlizenz
   an. Bei offener Wahl vermerke in der README „Für die eigenen Inhalte wurde
   noch keine Lizenz festgelegt.“ Erstelle eine eigene `AUTOR.md` nur auf Wunsch
   mit bestätigter Rolle und Schreibweise. Übernimm keine Namen aus der Vorlage,
   dem Betriebssystem oder der Git-Konfiguration.
4. Verlinke in der Projekt-README die Herkunft und die Vorlagenlizenz getrennt
   von eigenen Angaben. Entferne irreführende Statusanzeigen der Vorlage. Prüfe
   auch bestehende Links in weiteren übernommenen Dokumenten.

### Betrieb und Prüfungen

![Lokale Prüfungen und GitHub Actions im Vergleich](assets/betriebsart.svg)

1. Passe README, Projektregeln und Pfade an. Ersetze beide Dokumentvorlagen in
   `docs/` für Architektur und Projektplan durch konkrete Inhalte.
2. Wähle den Betrieb. Lokal verschiebst du die mitgelieferte
   `.github/workflows/ci.yml` nach `docs/ci.yml.example` ohne etwas zu
   überschreiben und legst im obersten Projektordner die Datei `.local-only` an.
   GitHub verwendet die aktive Workflowdatei ohne `.local-only`. Im lokalen
   Modus dürfen keine YAML-Workflows aktiv bleiben. Für optionale GitHub Actions
   verwende das GitHub-Profil. Andere Plattformen verwenden zunächst lokale
   Prüfungen.
3. Für GitHub benötigst du Ruby mit YAML-Unterstützung lokal und im Runner.
   Behalte die Ereignisse push und pull_request und den verpflichtenden Job
   verify. Behalte genau einen Checkout mit vollständiger Historie
   (fetch-depth 0) vor der Prüfung. Lasse ref, repository, path und
   sparse-checkout ungesetzt. Behalte den Aufruf von `bash scripts/ci-diff.sh`
   mit PR_BASE und PUSH_BEFORE zwischen Checkout und Verify. Ersetze den
   Verify-Befehl durch `./scripts/check.sh` in einem eigenen unbedingten
   run-Schritt ohne Fehlertoleranz. Verwende ungefilterte Ereignisse, keine
   run-Defaults und weder abweichendes Arbeitsverzeichnis noch eigene Shell
   außer bash. Prüfe Warnungen zu Checkout, Rechten und Zeitlimit und
   dokumentiere begründete Ausnahmen im Projektplan. Der Parser unterstützt
   direkte Aufrufe, keine Wrapper. Die statische Prüfung ersetzt keinen
   erfolgreichen CI-Lauf.
4. Richte eine ausführbare Bash-Datei `scripts/project-check.sh` mit echten
   Prüfungen ein. Verwende `set -euo pipefail` und reiche Fehler weiter. Die
   Projektprüfung startet das Skript mit Bash, errexit und pipefail. Teste es
   direkt mit einem gültigen Fall und in einer isolierten Kopie mit einer
   gezielt verletzten Erwartung. Nur der zweite Aufruf darf scheitern. Auch ein
   formal korrekter Test kann Fehler übersehen. Prüfe deshalb, ob er den
   absichtlich eingebauten Fehler erkennt. Erkennt der Test den Fehler nicht,
   halte an, behalte `.template-state` und korrigiere den Test. Erstelle erst
   nach dem erwarteten Ergebnis beider Tests `docs/PRUEFNACHWEIS.md`. Beschreibe
   je Zeile den tatsächlichen Aufruf, Fall und Rückgabecode. Ersetze 1 durch den
   tatsächlichen Fehlercode von 1 bis 255. Die automatische Kontrolle prüft die
   Form, nicht die Wahrheit der Angaben.

   ```text
   Positiv: […] Code 0
   Negativ: […] Code 1
   Prüfsumme: […]
   ```

   Verwende jede Zeile genau einmal ohne Einrückung. Übernimm für die Prüfsumme
   die Ausgabe von `cksum < scripts/project-check.sh`. Wiederhole beide Tests
   nach Skriptänderungen und erneuere den Nachweis. Die Prüfsumme dient
   ausschließlich dem Erkennen veralteter Nachweise.

5. Führe `./scripts/doctor.sh` aus. Kläre offene Punkte bis auf die noch
   vorhandene Datei `.template-state`. Prüfe auch die Adresse des
   Zielrepositorys, bevor du veröffentlichst.

## 3. Abschluss

Entferne `.template-state` erst nach dem erwarteten Ergebnis beider Tests und
Freigabe. Führe `./scripts/doctor.sh` und `./scripts/check.sh` erneut aus. Nur
bei Erfolg beider Befehle ist die Einrichtung abgeschlossen. Ohne
`.template-state` und mit offenen Punkten lautet der Status „Unvollständig“.
`.local-only` mit aktiven Workflows ergibt „Ungültig“. Bei Fehlern berichte den
konkreten Hinderungsgrund und setze die Einrichtung fort. Das Fehlen von
`.template-state` allein belegt keinen Erfolg.

Halte den erreichten Stand, die tatsächlichen Prüfergebnisse und offene
Entscheidungen in `docs/UEBERGABE.md` fest. Prüfe vor jeder Weitergabe mit dem
[Veröffentlichungsauftrag](../prompts/veroeffentlichung.md), welche Rechte und
Hinweise für die enthaltenen Dateien gelten.
