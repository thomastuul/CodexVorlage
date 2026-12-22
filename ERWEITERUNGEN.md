# Empfohlene Codex-Erweiterungen

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](EINSTEIGER.md#4-prüfe-den-plan)

Die Vorlage funktioniert ohne Plugins. Die Überschriften nennen den Anzeigenamen
und die technische Kennung aus dem jeweiligen Codex-Plugin. Die Anzeige kann je
nach Sprache abweichen. Prüfe in deinem Plugin-Katalog, welche Erweiterungen für
deinen Zugang verfügbar sind.

## Codex Security (`codex-security`)

- **Gut geeignet für:** Sicherheitsprüfungen von Repositorys und
  zusammengehörigen Änderungen, Bedrohungsmodelle, die Validierung möglicher
  Schwachstellen und die Analyse von Angriffspfaden.
- **Zweck:** Die Erweiterung stellt strukturierte Sicherheitsarbeitsabläufe
  bereit. Sie hilft dabei, sicherheitsrelevante Probleme nachvollziehbar zu
  entdecken, ihre tatsächliche Auswirkung zu prüfen und geeignete Korrekturen
  oder Härtungsmaßnahmen vorzubereiten.
- **Nicht nötig, wenn:** Das Projekt keine sicherheitsrelevanten Daten,
  Berechtigungen, externen Eingaben oder Veröffentlichungswege berührt und nur
  lokal experimentiert wird.
- **Beispielauftrag:** „Prüfe den aktuellen Diff auf konkrete
  Sicherheitsrisiken. Bestätige jeden Treffer am Code oder durch einen kleinen
  Aufruf und trenne offene Vermutungen von belegten Problemen.“

## GitHub (`github`)

- **Gut geeignet für:** Das Untersuchen von Repositorys, Pull Requests und
  Issues, das Bearbeiten von Prüfrückmeldungen sowie die Diagnose
  fehlgeschlagener GitHub-Actions-Prüfungen.
- **Zweck:** Die Erweiterung verbindet Codex mit GitHub-Arbeitsabläufen. Sie
  bündelt die benötigten Informationen für Prüfungen und Fehleranalysen und kann
  bei ausdrücklichem Auftrag auch beim kontrollierten Veröffentlichen lokaler
  Änderungen helfen.
- **Nicht nötig, wenn:** Das Projekt nur lokal geführt wird oder Issues, Pull
  Requests und CI-Ergebnisse nicht auf GitHub liegen.
- **Beispielauftrag:** „Untersuche die fehlgeschlagene GitHub-Actions-Prüfung
  dieses Pull Requests, nenne die wahrscheinliche Ursache mit Logbeleg und
  schlage die kleinste Korrektur vor.“

## Default templates (`openai-templates`)

- **Gut geeignet für:** Das Erstellen einheitlich gestalteter Dokumente,
  Tabellen und Präsentationen auf Basis von OpenAI-Vorlagen.
- **Zweck:** Die Erweiterung liefert wiederverwendbare Standardvorlagen für
  Produktivitätsdateien. Dadurch kann Codex Ergebnisse schneller in einer
  konsistenten, direkt weiterverwendbaren Form erzeugen.
- **Nicht nötig, wenn:** Das Projekt ausschließlich Quellcode, Markdown oder
  einfache Textdateien erzeugt.
- **Beispielauftrag:** „Erzeuge aus docs/PROJECT_PLAN.md eine kurze
  Projektübersicht für Stakeholder und nutze eine passende, einheitliche
  Dokumentvorlage.“

Falls **Default templates** in deinem Katalog fehlt, gib Codex eine eigene
Vorlage mit und beschreibe die gewünschte Gestaltung.

## Empfehlung zur Verwendung

Die Erweiterungen sollten passend zum jeweiligen Auftrag eingesetzt werden. Eine
installierte Erweiterung führt nicht automatisch externe oder schreibende
Aktionen aus. Insbesondere Veröffentlichungen und andere Änderungen auf GitHub
erfolgen weiterhin nur nach einem ausdrücklichen Auftrag.
