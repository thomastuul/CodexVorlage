# Vom Muster zum eigenen Projekt

Diese Anleitung richtet sich an die KI, die eine vollständige Kopie der
Vorlage einrichtet. Der [Projektablauf](PROJEKTABLAUF.md) erklärt, was ihr
vorher vereinbart. Für eine einzelne Aufgabe im Chat genügt ein kurzes
Gespräch. Ein vorhandenes Projekt beginnt mit der
[Bestandsaufnahme](../prompts/uebernahme.md). Respektiere dort die gewählten
Teile und die vorhandene Ordnung.

## 1. Vorlage

Öffne eine eigene Kopie. Prüfe zuerst lesend den Ordner, die verfügbaren
Rechte, eigene Inhalte und den aktuellen Stand. Eine ZIP-Kopie ohne eigenes
Git hat keinen eigenen Branch und kein `origin`. Verwende auch kein zufällig
übergeordnetes Repository. Kläre vor Git-Schritten, ob Versionsverwaltung
gewünscht ist. Prüfe bei vorhandenem Git die Arbeitskopie, den Branch und die
Adresse von `origin` lokal. Ändere das Ziel nur mit Auftrag.

`.template-state` bedeutet, dass die Einrichtung offen ist. Vereinbare nur
die benötigten Werkzeuge. Für ein Buch, eine Recherche oder eine Reihe von
Drehbüchern reicht meist ein **Basisprojekt**. Technische Arbeiten mit
wiederholbaren Tests verwenden das Profil **mit Projektprüfungen**. Bei
Mischprojekten zählen die tatsächlichen Prüfaufgaben. Gehe bei einer Pause
vom vorhandenen Stand aus und erhalte alle bisherigen Ergebnisse.

### Entwicklungsnotizen der Vorlage

Bei einer Git-Kopie können unter `docs/entwicklung/` der Projektplan und
die Übergabe zur Vorlagenpflege liegen. Sie gehören nicht zum eigenen
Projektstand. Verwende dafür `docs/PROJECT_PLAN.md` und `docs/UEBERGABE.md`.
Übernimm beim Kopieren nur die Dateien aus `scripts/template-files.txt`.
Beim Einrichten direkt im Klon kläre die Entfernung der beiden
Pflegenotizen und der zugehörigen Exportregeln vorab. Lösche keine
eigenen Inhalte. Git-Archive schließen die beiden Notizen bereits aus.

## 2. In Vorbereitung

### Gemeinsame Schritte

1. Stelle Ziel, erstes Ergebnis, Grenzen, Zuständigkeiten und Prüfkriterien
   vor. Zeige die geplanten Dateien einschließlich der versteckten Dateien,
   Kosten, Datenwege, Risiken und möglichen Installationen. Kläre auch Nutzung
   und Weitergabe. Warte vor Änderungen auf die Bestätigung des Umfangs.
2. Richte nur die [gewählten Assistenten](ASSISTENTEN.md) ein. Zeige vor
   der Bestätigung eine Vorschau. Ohne Terminal liste die geplanten Verweise
   im Gespräch auf. Eine offene Auswahl darf die Arbeit nicht verhindern.
3. Passe README und Arbeitsregeln an. Bewahre gemeinsame Regeln, ersetze
   veraltete Hinweise auf die Vorlagenpflege. Trage in den
   [Plan](PROJECT_PLAN.md) mindestens Ziel, erstes Ergebnis und Abnahme ein.
   Ergänze bei Bedarf Meilensteine, Entscheidungen und offene Aufgaben.
   Lege nur benötigte Fachordner an. Ersetze in den verwendeten Mustern alle
   `[…]` durch konkrete Angaben oder „noch offen“. Streiche ungenutzte
   Musterteile. Erhalte fremde Notizen und Startaufträge.
4. Fülle vor dem Abschluss die [Übergabe](UEBERGABE.md) aus. Nenne etwa
   „Stand“ und „Nächster Schritt“ wie in diesem Kurzbeispiel. Die erste
   Zeile nennt auch vor dem ersten Entwurf einen überprüfbaren Stand.

   ```markdown
   - Stand: Gliederung für drei Kapitel vereinbart. Das Vorwort ist noch offen.
   - Nächster Schritt: Für Kapitel eins eine kurze Leseszene entwerfen.

   ## Neuer Chat

   Lies AGENTS.md, docs/PROJECT_PLAN.md und docs/UEBERGABE.md.
   Gleiche den Stand mit Dateien und Entscheidungen ab. Was ist als Nächstes
   sinnvoll? Ändere nichts und übernimm keine früheren Freigaben.
   ```

   Die Skripte erkennen auch `- Status:`, `- Next step:` und `## New chat`.
   Behalte im Auftrag alle drei Dateipfade. Die Prüfung kontrolliert die Form.
   Vergleiche den Inhalt selbst mit der tatsächlichen Arbeit.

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

Wähle genau einen der folgenden Wege. Verschiebe beim lokalen Betrieb
die mitgelieferte `.github/workflows/ci.yml` nach `docs/ci.yml.example`,
sofern dort noch keine Datei liegt. In beiden lokalen Varianten darf kein
YAML-Workflow aktiv bleiben. Bei eigenen Workflows, einer abweichenden
Prüfung oder belegten Zielen halte an und kläre die Übernahme. Gehe diese
Schritte auch ohne Terminal im Dateimanager oder mit dem Assistenten durch.

#### Basisprojekt

Lege im obersten Ordner die leere Datei `.basisprojekt` an. Du kannst
versteckte Dateien im Dateimanager einblenden. Prüfe die genaue Endung.
Lass `.local-only`, `scripts/project-check.sh` und `docs/PRUEFNACHWEIS.md`
weg. Ein vorhandenes Prüfverfahren darf dabei nicht verloren gehen.
Das Architekturmuster bleibt ungenutzt. Es sind keine Skripte erforderlich.

Öffne README, Plan und Übergabe. Folge ihren Verweisen und prüfe mit einem
neuen Chat oder selbst, ob der nächste Schritt ohne das erste Gespräch klar
ist. Vergleiche die Antwort mit dem Plan. Eine noch ausstehende fachliche
Abnahme muss als offen erscheinen. Halte das Ergebnis in der Übergabe fest.
Weiter zum [Abschluss](#3-abschluss).

#### Mit Projektprüfungen

1. Dokumentiere Aufbau, Datenflüsse und Schnittstellen in `docs/ARCHITECTURE.md`.
   Kläre offene Werkzeugentscheidungen, die sinnvolle Tests verhindern.
   Bewahre bis dahin `.template-state`.
2. **Lokal** gilt die oben beschriebene Verschiebung. Lege `.local-only`
   ohne `.basisprojekt` an. Für andere Plattformen kannst du mit diesen lokalen
   Prüfungen beginnen. Gehe direkt zu Schritt 4.
3. **GitHub** verwendet die aktive Workflowdatei ohne beide lokalen Marker.
   Git und Ruby mit YAML-Unterstützung sind lokal und im Runner erforderlich.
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

Zeige die Ergebnisse der Einrichtung und offene Punkte. Hol die gesonderte
Freigabe zum Entfernen von `.template-state` ein. Entferne die Datei erst,
wenn die gemeinsamen Schritte und die Prüfung des gewählten Profils erfolgt
sind. Eine genehmigte Einrichtung ist keine Abnahme späterer Arbeitsergebnisse.

- **Basisprojekt** – Prüfe die Unterlagen und den Wiedereinstieg wie oben
  beschrieben. Wenn die Werkzeuge vorhanden sind, kannst du zusätzlich
  `./scripts/doctor.sh` und `./scripts/check.sh` ausführen.
- **Mit Projektprüfungen** – Nach beiden erwarteten Testfällen und der
  Freigabe müssen `./scripts/doctor.sh` und `./scripts/check.sh` erfolgreich
  sein. Die Diagnose allein führt keine Projekttests aus.

Bei Fehlern bleibt die Einrichtung offen. Melde den Hinderungsgrund und
setze beim letzten bestätigten Stand fort. Fehlende Unterlagen nach dem
Entfernen des Markers führen bei der Diagnose zu „Unvollständig“,
widersprüchliche Profile zu „Ungültig“. Halte die tatsächlichen Ergebnisse,
ungeprüfte Punkte und den nächsten Schritt in `docs/UEBERGABE.md` fest.
Prüfe vor jeder Weitergabe mit dem
[Veröffentlichungsauftrag](../prompts/veroeffentlichung.md), welche Rechte und
Hinweise für die enthaltenen Dateien gelten.
