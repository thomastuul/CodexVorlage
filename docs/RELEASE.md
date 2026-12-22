# Versionierung und Freigabe

## Versionsstrategie

Die erste stabile Ausgabe ist als `v1.0.0` vorgesehen. Bis zur Freigabe
bleiben Änderungen im [Änderungsprotokoll](../CHANGELOG.md) unveröffentlicht.
Die Versionsnummer gilt für die Vorlage. Abgeleitete Projekte wählen ihre
eigene Version.

- Hauptversion erhöhen, wenn bisherige Befehle, Rückgabecodes oder
  Einrichtungsformate inkompatibel werden.
- Nebenversion erhöhen, wenn kompatible Funktionen hinzukommen.
- Korrekturversion erhöhen, wenn kompatible Fehlerkorrekturen erscheinen.

## Voraussetzungen und Grenzen

Lokal geprüft auf Debian 13 x86-64 mit Bash 5.2, Git 2.47 und Ruby 3.3.
Das sind getestete Versionen. Mindestversionen wurden nicht ermittelt.
Die CI zielt auf Ubuntu Linux x86-64. macOS, WSL und Git Bash sind ungeprüft.
Die Vorlagentests verwenden unter anderem GNU sed und sha256sum.
Prüfe den lokalen Umfang mit `./scripts/doctor.sh --requirements`.

Der Job `scanner` benötigt curl, tar, sha256sum und Zugriff auf GitHub
Releases. Er prüft das heruntergeladene Archiv vor dem Entpacken und testet
die Integration an künstlichen Daten. Für einen Scan des eigenen Projekts
verwende separat `./scripts/check.sh --secrets` mit installiertem Gitleaks.

Die Workflowprüfung unterstützt das mitgelieferte Profil mit direkten
Aufrufen. Sie kann beliebige Skripte oder die tatsächliche Ausführung
auf GitHub nicht beurteilen. Die Prüfsumme erfasst nur das Prüfskript.
Wiederhole Gegenproben auch bei Änderungen an aufgerufenen Tests.

## Migration

1. Sichere den bisherigen Stand auf einem eigenen Branch. Vergleiche die
   Änderungen mit lokalen Anpassungen. Bewahre projektspezifische Prüfungen,
   Dokumente, Berechtigungen und externe Integrationen.
2. Übernimm die zusammengehörigen Prüfskripte. Bei GitHub ersetze den
   bisherigen BASE-Schritt durch den Aufruf von `bash scripts/ci-diff.sh`
   samt PR_BASE und PUSH_BEFORE aus dem [Workflow](../.github/workflows/ci.yml).
   Behalte im eingerichteten Projekt den Vollcheck ohne Modus. Der
   Scannerjob ist dort optional. Lokale Projekte behalten `.local-only`
   ohne aktive GitHub-Workflows.
3. Prüfe das Fehlerverhalten und erneuere den Nachweis nach der
   [Anleitung](INITIALISIERUNG.md). Füge einem eingerichteten Projekt
   keinen Vorlagenmarker hinzu.
4. Führe Diagnose und Vollcheck aus. Vergleiche die Ergebnisse mit dem
   Ausgangsstand. Bei Fehlern belasse die Umstellung auf dem Arbeitsbranch
   und verwende bis zur Klärung die bisherige Version.

## Freigabe der Vorlage

- Prüfe den vollständigen Änderungssatz und die Dateiliste.
- Führe `./scripts/check.sh --template` aus. Kontrolliere die beiden
  CI-Jobs verify und scanner für den vorgesehenen Commit.
- Prüfe Anleitung, Migration und bekannte Einschränkungen. Ergänze bei
  Freigabe Versionsnummer und Datum im Änderungsprotokoll.
- Erstelle Tag und Veröffentlichung erst mit ausdrücklichem Auftrag.
