# Häufig eingesetzte MCP-Server in der Softwareentwicklung

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](EINSTEIGER.md#4-prüfe-den-plan)

Prüfe je Client die verfügbaren Werkzeuge, Datenfreigaben und Zugriffsrechte.
Die Codex-Konfiguration gilt nur für Codex. Die
[Einrichtung](docs/ASSISTENTEN.md) aktiviert keine Server.

Eine allgemein anerkannte Rangliste zur Nutzung von MCP-Servern gibt es nicht.
Die folgende Auswahl umfasst jedoch typische Integrationen, die in
Softwareentwicklungsprojekten häufig nützlich sind. Welche davon sinnvoll sind,
hängt von den tatsächlich verwendeten Werkzeugen und Diensten ab.

## GitHub MCP

- **Zweck:** Verbindet den Entwicklungsassistenten mit Repositorys, Pull
  Requests, Issues, Prüfungen und GitHub Actions.
- **Hilft bei:** Der Untersuchung von Änderungen, dem Einordnen von
  Prüfrückmeldungen, der Diagnose fehlgeschlagener CI-Prüfungen und der
  Verknüpfung von Quellcode mit Issues.
- **Relevant, wenn:** Quellcode, Prüfungen, Issues oder CI-Abläufe auf GitHub
  verwaltet werden.

## Context7

- **Zweck:** Liefert aktuelle und möglichst versionsbezogene Dokumentation sowie
  Codebeispiele für Bibliotheken und Frameworks.
- **Hilft bei:** Der Prüfung aktueller APIs, der Vermeidung veralteter
  Funktionsaufrufe und der Suche nach zur eingesetzten Version passenden
  Beispielen.
- **Relevant, wenn:** Das Projekt Bibliotheken, Frameworks oder Werkzeuge nutzt,
  deren aktuelle Dokumentation während der Implementierung geprüft werden muss.

## Playwright MCP

- **Zweck:** Ermöglicht die strukturierte Steuerung und Untersuchung eines
  Webbrowsers.
- **Hilft bei:** End-to-End-Tests, der Prüfung von Weboberflächen, der
  Nachstellen von Browserfehlern und der Untersuchung interaktiver
  Nutzerabläufe.
- **Relevant, wenn:** Das Projekt eine Weboberfläche, browsergestützte
  Nutzerabläufe, HTTP-APIs mit UI-Bezug oder ein Administrationsfrontend hat;
  für reine Kommandozeilenprogramme meist nicht erforderlich.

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
- **Hilft bei:** Der Analyse der Änderungshistorie, dem Vergleich von Versionen
  und der Vorbereitung nachvollziehbarer Änderungen.
- **Für Codex relevant:** Häufig redundant, weil Codex die lokal installierte
  Git-CLI direkt und kontrolliert verwenden kann.

## Datenbank-MCPs

- **Zweck:** Verbinden den Entwicklungsassistenten mit Datenbanken wie
  PostgreSQL oder SQLite.
- **Hilft bei:** Der Untersuchung von Schemas, Abfragen und Testdaten sowie bei
  der Diagnose datenbezogener Fehler.
- **Relevant, wenn:** Das Projekt eine Datenbankanbindung hat. Schreib- und
  Produktionszugriffe sollten besonders eng begrenzt werden.

## Docker- und Kubernetes-MCPs

- **Zweck:** Stellen Informationen und ausgewählte Aktionen für Container,
  Images, Deployments und Cluster bereit.
- **Hilft bei:** Der Untersuchung von Logs, Containerzuständen,
  Deploymentfehlern und Unterschieden zwischen Entwicklungs- und
  Ausführungsumgebungumgebungen.
- **Relevant, wenn:** Anwendungen in Containern gebaut, getestet oder betrieben
  werden oder ihre Ausführungsumgebungumgebung über Kubernetes verwaltet wird.

## Sentry- und Monitoring-MCPs

- **Zweck:** Binden Fehlerüberwachung, Ereignisse und
  Ausführungsumgebungdiagnosen aus Monitoring-Plattformen ein.
- **Hilft bei:** Der Zuordnung von Produktionsfehlern zu Quellcode, Releases und
  auffälligen Ausführungsumgebungereignissen.
- **Relevant, wenn:** Produktionsfehler, Ausführungsumgebungereignisse oder
  Releases mit dem Quellcode abgeglichen werden sollen. Bei nativen Programmen
  sind Symbole und Release-Zuordnung besonders wichtig.

## Jira- und Linear-MCPs

- **Zweck:** Verbinden Anforderungen, Fehlerberichte und Arbeitsaufträge mit dem
  Entwicklungsablauf.
- **Hilft bei:** Der Ermittlung von Kriterien für die erfolgreiche Umsetzung,
  dem Nachvollziehen von Entscheidungen und der Zuordnung von Änderungen zu
  Tickets.
- **Relevant, wenn:** Anforderungen, Kriterien für die erfolgreiche Umsetzung
  oder Fehlerberichte in Ticketsystemen gepflegt werden.

## Security-MCPs

- **Zweck:** Unterstützen Sicherheitsprüfungen von Repositorys und
  zusammengehörigen Änderungen sowie die Analyse möglicher Schwachstellen.
- **Hilft bei:** Security-Scans, Threat Models, der Validierung von Findings und
  der Untersuchung von Angriffspfaden.
- **Relevant, wenn:** Sicherheitsanforderungen an Schnittstellen geprüft werden
  müssen, insbesondere bei privilegierten Prozessen, sensiblen Daten oder der
  Verarbeitung nicht vertrauenswürdiger Eingaben.

## Projektwerkzeuge ohne MCP

Die zentrale Werkzeugkette eines Projekts wird häufig direkt ausgeführt und
benötigt nicht zwingend einen MCP-Server. Typische Beispiele sind:

- Sprachserver wie `clangd`, `pyright`, `typescript-language-server` oder
  `rust-analyzer` für Codeverständnis und Navigation,
- Build- und Paketwerkzeuge wie `cmake`, `make`, `npm`, `uv`, `cargo` oder `go`,
- Test- und Qualitätswerkzeuge wie `ctest`, `pytest`, `vitest`, `cargo test`,
  `go test`, `ruff`, `eslint`, `clang-tidy` oder `cppcheck`,
- Debugger und Ausführungsumgebungprüfungen wie `gdb`, `lldb`, `debugpy`,
  AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer oder `valgrind`.

Direkte, im Repository dokumentierte Befehle sind für diese Werkzeuge häufig
einfacher, transparenter und reproduzierbarer als zusätzliche MCP-Schichten.

## Auswahl und sicherer Betrieb

MCP-Server sollten nur dann ergänzt werden, wenn sie eine konkrete Lücke im
Entwicklungsablauf schließen. Jeder Server sollte ausschließlich die benötigten
Verzeichnisse, Repositorys, Dienste und Berechtigungen erhalten. Schreibende
Aktionen und Zugriffe auf Produktionssysteme benötigen zusätzliche Kontrolle.
Eine kleine, gezielt ausgewählte MCP-Konfiguration bleibt leichter
nachvollziehbar und reduziert unnötige Angriffs- und Fehlbedienungsflächen.
