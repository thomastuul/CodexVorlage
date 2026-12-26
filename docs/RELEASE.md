# Versionierung und Freigabe

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](../EINSTEIGER.md#4-prüfe-den-plan)

## Versionsstrategie

Das [Änderungsprotokoll](../CHANGELOG.md) beschreibt die Änderungen je
Version. Für bestehende Projekte gibt es eine
[Anleitung zum Umstieg von 1.x auf 2.0](#von-1x-zu-20).
Maßgeblich für eine veröffentlichte Fassung ist die
[Liste der Releases](https://github.com/thomastuul/KI-Projektvorlage/releases).
Abgeleitete Projekte wählen ihre eigene Version.

- Hauptversion erhöhen, wenn bisherige Befehle, Rückgabecodes oder
  Einrichtungsformate inkompatibel werden.
- Nebenversion erhöhen, wenn kompatible Funktionen hinzukommen.
- Korrekturversion erhöhen, wenn kompatible Fehlerkorrekturen erscheinen.

## Voraussetzungen und Grenzen

Lokal geprüft auf Debian 13 x86-64 mit Bash 5.2, Git 2.47 und Ruby 3.3. Das sind
getestete Versionen. Mindestversionen wurden nicht ermittelt. Die CI zielt auf
Ubuntu Linux x86-64. macOS, WSL und Git Bash sind ungeprüft. Die Vorlagentests
benötigen auch Python 3, GNU sed und sha256sum. Prüfe den lokalen Umfang mit
`./scripts/doctor.sh --requirements`.

Der Job `scanner` benötigt curl, tar, sha256sum und Zugriff auf GitHub Releases.
Er prüft das heruntergeladene Archiv vor dem Entpacken und testet die
Integration an künstlichen Daten. Für einen Scan des eigenen Projekts verwende
separat `./scripts/check.sh --secrets` mit installiertem Gitleaks.

Die Workflowprüfung unterstützt das mitgelieferte Profil mit direkten Aufrufen.
Sie kann beliebige Skripte oder die tatsächliche Ausführung auf GitHub nicht
beurteilen. Die Prüfsumme erfasst nur das Prüfskript. Wiederhole die Tests mit
absichtlich eingebauten Fehlern auch bei Änderungen an aufgerufenen Tests.

## Umstieg auf eine neue Version

Behalte die bisherige Arbeitsweise, bis der Vergleich in einer separaten
Kopie gelungen ist. Bei Git empfiehlt sich ein eigener Entwicklungszweig.
Dokumentiere vorher die Ergebnisse der bisherigen Prüfungen. Bei der
[Übernahme einzelner Teile](../prompts/uebernahme.md) gelten weiterhin die
Regeln und Prüfungen des vorhandenen Projekts.

### Von 1.x zu 2.0

1. Sichere die vorhandenen Dateien. Vergleiche Regeln, Aufträge, Prüfskripte
   und Verweise mit der neuen Fassung. Übernimm Änderungen gezielt. Erhalte
   eigene Inhalte in Plan und Übergabe. Kopiere keine leeren Muster darüber.
2. Ergänze im bestehenden Arbeitsstand die zwei Zeilen für Stand und nächsten
   Schritt und den [Startauftrag](UEBERGABE.md) gemäß
   [Einrichtung](INITIALISIERUNG.md). Die neuen Skripte beanstanden fehlende
   Angaben. Aktualisiere Verweise nach früheren Verschiebungen der Vorlagenlizenz
   und des Workflows. Prüfe eigene Lizenzen und Herkunft getrennt.
3. Übernimm die zusammengehörigen Prüfskripte und erhalte die eigene
   `scripts/project-check.sh`. Lokale Projekte behalten `.local-only`.
   GitHub-Projekte behalten `.github/workflows/ci.yml` mit
   `bash scripts/ci-diff.sh`, PR_BASE und PUSH_BEFORE sowie
   `./scripts/check.sh` ohne Option. Der Scannerjob ist dort optional.
   Das Basisprojekt ist für Vorhaben ohne solche Prüfungen vorgesehen.
   Wechsle das Profil nur bewusst. Bestehende Tests und CI bleiben erhalten.
4. Überprüfe das Fehlerverhalten und erneuere bei Bedarf den Nachweis.
   Lege in einem eingerichteten Projekt keine `.template-state` an.
   Vergleiche Diagnose und Prüfungen mit dem Ausgangsstand. Prüfe zusätzlich
   in einem neuen Chat, ob die nächste Aufgabe nachvollziehbar ist. Bestätige
   die Übernahme erst nach erfolgreichem Vergleich.

## Freigabe der Vorlage

- Prüfe alle zusammengehörigen Änderungen und die Dateiliste. Kontrolliere
  einen lokalen Export vor der Freigabe und den tatsächlichen Download nach
  der Bereitstellung wie unter [Archivprüfung](PRUEFUNGEN.md#schutz-des-vorlagen-downloads)
  beschrieben. Vergleiche den Inhalt mit dem vorgesehenen Commit.
- Führe `./scripts/check.sh --template` aus. Kontrolliere die beiden CI-Jobs
  verify und scanner für den vorgesehenen Commit.
- Prüfe Anleitung, Versionswechsel und bekannte Einschränkungen. Ergänze bei
  Freigabe Versionsnummer und Datum im Änderungsprotokoll.
- Erstelle Tag und Veröffentlichung erst mit ausdrücklichem Auftrag.
