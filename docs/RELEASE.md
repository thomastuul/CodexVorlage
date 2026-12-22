# Versionierung und Freigabe

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](../EINSTEIGER.md#4-prüfe-den-plan)

## Versionsstrategie

Die erste stabile Ausgabe ist als `v1.0.0` vorgesehen. Bis zur Freigabe bleiben
Änderungen im [Änderungsprotokoll](../CHANGELOG.md) unveröffentlicht. Die
Versionsnummer gilt für die Vorlage. Abgeleitete Projekte wählen ihre eigene
Version.

- Hauptversion erhöhen, wenn bisherige Befehle, Rückgabecodes oder
  Einrichtungsformate inkompatibel werden.
- Nebenversion erhöhen, wenn kompatible Funktionen hinzukommen.
- Korrekturversion erhöhen, wenn kompatible Fehlerkorrekturen erscheinen.

## Voraussetzungen und Grenzen

Lokal geprüft auf Debian 13 x86-64 mit Bash 5.2, Git 2.47 und Ruby 3.3. Das sind
getestete Versionen. Mindestversionen wurden nicht ermittelt. Die CI zielt auf
Ubuntu Linux x86-64. macOS, WSL und Git Bash sind ungeprüft. Die Vorlagentests
verwenden unter anderem GNU sed und sha256sum. Prüfe den lokalen Umfang mit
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

1. Sichere den bisherigen Stand auf einem eigenen Entwicklungszweig (Branch).
   Vergleiche die Änderungen mit lokalen Anpassungen. Bewahre projektspezifische
   Prüfungen, Dokumente, Berechtigungen und externe Integrationen.
2. Übernimm die zusammengehörigen Prüfskripte. Bei GitHub ersetze den bisherigen
   BASE-Schritt durch den Aufruf von `bash scripts/ci-diff.sh` samt PR_BASE und
   PUSH_BEFORE aus dem [Workflow](../.github/workflows/ci.yml). Behalte im
   eingerichteten Projekt den Aufruf von `./scripts/check.sh` ohne Option. Der
   Scannerjob ist dort optional. Lokale Projekte behalten `.local-only` ohne
   aktive GitHub-Workflows.
3. Prüfe das Fehlerverhalten und erneuere den Nachweis nach der
   [Anleitung](INITIALISIERUNG.md). Füge einem eingerichteten Projekt keine
   Datei `.template-state` hinzu.
4. Führe Diagnose und vollständige Projektprüfung aus. Vergleiche die Ergebnisse
   mit dem Ausgangsstand. Bei Fehlern belasse die Umstellung auf dem
   Arbeitsbranch und verwende bis zur Klärung die bisherige Version.

## Freigabe der Vorlage

- Prüfe alle zusammengehörigen Änderungen und die Dateiliste.
- Führe `./scripts/check.sh --template` aus. Kontrolliere die beiden CI-Jobs
  verify und scanner für den vorgesehenen Commit.
- Prüfe Anleitung, Versionswechsel und bekannte Einschränkungen. Ergänze bei
  Freigabe Versionsnummer und Datum im Änderungsprotokoll.
- Erstelle Tag und Veröffentlichung erst mit ausdrücklichem Auftrag.
