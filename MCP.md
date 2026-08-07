# Häufig eingesetzte MCP-Server in der Softwareentwicklung

Eine allgemein anerkannte Rangliste zur Nutzung von MCP-Servern gibt es nicht.
Die folgende Auswahl umfasst jedoch typische Integrationen, die in
Softwareentwicklungsprojekten häufig nützlich sind. Welche davon sinnvoll sind,
hängt von den tatsächlich verwendeten Werkzeugen und Diensten ab.

## GitHub MCP

- **Zweck:** Verbindet den Entwicklungsassistenten mit Repositorys, Pull
  Requests, Issues, Reviews und GitHub Actions.
- **Hilft bei:** Der Untersuchung von Änderungen, dem Einordnen von
  Review-Rückmeldungen, der Diagnose fehlgeschlagener CI-Prüfungen und der
  Verknüpfung von Quellcode mit Issues.
- **Für C++ relevant:** Besonders bei C++-Projekten, deren Quellcode, Reviews
  und CI-Abläufe auf GitHub verwaltet werden.

## Context7

- **Zweck:** Liefert aktuelle und möglichst versionsbezogene Dokumentation
  sowie Codebeispiele für Bibliotheken und Frameworks.
- **Hilft bei:** Der Prüfung aktueller APIs, der Vermeidung veralteter
  Funktionsaufrufe und der Suche nach zur eingesetzten Version passenden
  Beispielen.
- **Für C++ relevant:** Nützlich für Bibliotheken und Werkzeuge wie Boost, Qt,
  Catch2, GoogleTest oder CMake, sofern deren Dokumentation verfügbar ist.

## Playwright MCP

- **Zweck:** Ermöglicht die strukturierte Steuerung und Untersuchung eines
  Webbrowsers.
- **Hilft bei:** End-to-End-Tests, der Prüfung von Weboberflächen, der
  Reproduktion von Browserfehlern und der Untersuchung interaktiver
  Nutzerabläufe.
- **Für C++ relevant:** Vor allem für C++-Dienste mit Weboberfläche, HTTP-API
  oder eingebautem Administrationsfrontend; für reine Kommandozeilenprogramme
  meist nicht erforderlich.

## Filesystem MCP

- **Zweck:** Stellt kontrollierte Datei- und Verzeichnisoperationen innerhalb
  ausdrücklich freigegebener Pfade bereit.
- **Hilft bei:** Dem Lesen, Suchen und Bearbeiten von Projektdateien, wenn der
  verwendete Entwicklungsassistent keinen eigenen Workspace-Zugriff besitzt.
- **Für Codex relevant:** Meist nicht zusätzlich erforderlich, da Codex bereits
  direkt im freigegebenen Arbeitsbereich arbeiten kann.

## Git MCP

- **Zweck:** Macht Git-Funktionen wie Status, Historie, Diffs, Commits und
  Branches über MCP verfügbar.
- **Hilft bei:** Der Analyse der Änderungshistorie, dem Vergleich von
  Versionen und der Vorbereitung nachvollziehbarer Änderungssätze.
- **Für Codex relevant:** Häufig redundant, weil Codex die lokal installierte
  Git-CLI direkt und kontrolliert verwenden kann.

## Datenbank-MCPs

- **Zweck:** Verbinden den Entwicklungsassistenten mit Datenbanken wie
  PostgreSQL oder SQLite.
- **Hilft bei:** Der Untersuchung von Schemas, Abfragen und Testdaten sowie bei
  der Diagnose datenbezogener Fehler.
- **Für C++ relevant:** Sinnvoll für C++-Dienste mit Datenbankanbindung. Schreib-
  und Produktionszugriffe sollten besonders eng begrenzt werden.

## Docker- und Kubernetes-MCPs

- **Zweck:** Stellen Informationen und ausgewählte Aktionen für Container,
  Images, Deployments und Cluster bereit.
- **Hilft bei:** Der Untersuchung von Logs, Containerzuständen,
  Deploymentfehlern und Unterschieden zwischen Entwicklungs- und
  Laufzeitumgebungen.
- **Für C++ relevant:** Nützlich, wenn C++-Anwendungen in Containern gebaut,
  getestet oder betrieben werden.

## Sentry- und Monitoring-MCPs

- **Zweck:** Binden Fehlerüberwachung, Ereignisse und Laufzeitdiagnosen aus
  Monitoring-Plattformen ein.
- **Hilft bei:** Der Zuordnung von Produktionsfehlern zu Quellcode, Releases
  und auffälligen Laufzeitereignissen.
- **Für C++ relevant:** Besonders hilfreich bei nativen Abstürzen und
  Laufzeitfehlern, sofern Symbole, Releases und Ereignisdaten korrekt erfasst
  werden.

## Jira- und Linear-MCPs

- **Zweck:** Verbinden Anforderungen, Fehlerberichte und Arbeitsaufträge mit
  dem Entwicklungsablauf.
- **Hilft bei:** Der Ermittlung von Akzeptanzkriterien, dem Nachvollziehen von
  Entscheidungen und der Zuordnung von Änderungen zu Tickets.
- **Für C++ relevant:** Sprachunabhängig und vor allem in Team- oder
  Unternehmensprojekten nützlich.

## Security-MCPs

- **Zweck:** Unterstützen Sicherheitsprüfungen von Repositorys und
  Änderungssätzen sowie die Analyse möglicher Schwachstellen.
- **Hilft bei:** Security-Scans, Threat Models, der Validierung von Findings und
  der Untersuchung von Angriffspfaden.
- **Für C++ relevant:** Besonders wertvoll bei systemnaher Software, direktem
  Speicherzugriff, privilegierten Prozessen oder der Verarbeitung nicht
  vertrauenswürdiger Eingaben.

## C++-Werkzeuge ohne MCP

Die zentrale C++-Werkzeugkette wird häufig direkt ausgeführt und benötigt nicht
zwingend einen MCP-Server:

- `clangd` für Codeverständnis und Navigation,
- `clang-tidy` und `cppcheck` für statische Analyse,
- `cmake`, `ninja` oder `make` für Builds,
- `ctest` für Tests,
- `gdb` oder `lldb` für Debugging,
- AddressSanitizer, UndefinedBehaviorSanitizer und ThreadSanitizer für
  Laufzeitprüfungen sowie
- `valgrind` für Speicherdiagnosen.

Direkte, im Repository dokumentierte Befehle sind für diese Werkzeuge häufig
einfacher, transparenter und reproduzierbarer als zusätzliche MCP-Schichten.

## Auswahl und sicherer Betrieb

MCP-Server sollten nur dann ergänzt werden, wenn sie eine konkrete Lücke im
Entwicklungsablauf schließen. Jeder Server sollte ausschließlich die benötigten
Verzeichnisse, Repositorys, Dienste und Berechtigungen erhalten. Schreibende
Aktionen und Zugriffe auf Produktionssysteme benötigen zusätzliche Kontrolle.
Eine kleine, gezielt ausgewählte MCP-Konfiguration bleibt leichter
nachvollziehbar und reduziert unnötige Angriffs- und Fehlbedienungsflächen.
