# Änderungsprotokoll

## v2.0.0 – 26.12.2026

### Umstieg von 1.x

Die erste Übergabe mit aktuellem Stand, nächstem Schritt und Startauftrag
gehört jetzt zur vollständigen Einrichtung. Die Prüfskripte kontrollieren
auch lokale Dateilinks. Wer bestehende Projekte umstellt, sollte die
[Anleitung zum Umstieg](docs/RELEASE.md#von-1x-zu-20) in einer Kopie
ausprobieren und eigene Pläne und Übergaben erhalten.

### Einstieg und Projektablauf

- Ein gemeinsamer Einstieg führt zum Kennenlernen, zu einem neuen Vorhaben,
  zur Übernahme, zur Fortsetzung oder zur Hilfe. Der [Projektablauf](docs/PROJEKTABLAUF.md)
  verbindet Planung, überprüfbare Etappen, Abnahme und Abschluss.
- Ein Basisprojekt funktioniert ohne Terminal. Lokale und von GitHub geprüfte
  Projekte behalten technische Tests und Gegenprobe.
- Das [Fotoprojekt](docs/examples/fotografie/README.md) und seine
  [englische Fassung](docs/examples/fotografie/en/README.md) zeigen die
  Wiederaufnahme mit und ohne vollständige Unterlagen.
- Die Vorlagenprüfung funktioniert in entpackten Kopien und meldet fehlendes
  Python. Der Archivtest vergleicht den ausgelieferten Bestand mit der
  Kopierliste, prüft wichtige Rechte und erkennt fehlende Pfade.

## v1.1.0 – 25.12.2026

### Neue Funktionen und Beispiele

- Ein geführter Einstieg für Menschen ohne Programmiererfahrung hilft bei
  der Planung von Software, Büchern und Videoreihen. Ein Haushaltsbuch sowie
  kleine API- und Sortierbeispiele lassen sich lokal ausprobieren.
- Die Vorlage unterstützt Codex, Claude Code, Gemini CLI, GitHub Copilot,
  Cursor und OpenCode. Ein Skript richtet die benötigten Hinweise ein. Die
  wiederverwendbaren Anleitungen liegen zentral in `skills/`.
- Die Dokumentation bietet eine englische Einführung, ein Glossar, Diagramme
  für helle und dunkle Ansichten sowie Links zu Projektseite, Live-Demo und
  Erklärvideos.
- Die Vorlagenprüfung vergleicht den Inhalt des Git-Archivs mit der
  vorgesehenen Dateiliste und prüft auf versehentlich enthaltene Website-Dateien.
- Die lokale Gitleaks-Prüfung lässt sich auch über Docker ausführen. Sie prüft
  das Arbeitsverzeichnis und die lokale Git-Historie.

### Projektstand und Lizenz

- Die Projektregeln sehen vor, dass die KI nach wesentlichen Arbeiten den
  Projektstand festhält und bei einem Chatwechsel prüft.
- Leere Muster für Projektplan und Übergabe gehören zur Vorlage. Die
  Pflegenotizen des Vorlagenprojekts sind vom Download ausgeschlossen.
- Die Einrichtung trennt Vorlagenlizenz und Herkunft von der Lizenz und
  Namensnennung für eigene Inhalte.

## v1.0.0 – 22.12.2026

Änderungen gegenüber dem Stand von PR #15 (`f465c4c`).

### Geändert

- GitHub Actions verwendet den festgelegten Commit von
  [Checkout v7.0.1](https://github.com/actions/checkout/releases/tag/v7.0.1).
  Die Prüfung der mit Git erfassten Änderungen unterscheidet Pull
  Requests, Pushes und neue Branches.
- Die Workflowprüfung weist unpassende Prüfmodi und fehlende Vergleichswerte
  zurück. Bestehende GitHub-Projekte müssen ihren Workflow anpassen.
- Die Diagnose meldet widersprüchliche Einstellungen für lokale Prüfungen und
  GitHub als ungültig. Die Prüfung der dokumentierten Testergebnisse erkennt
  eingerückte Duplikate und ungültige Fehlercodes.

### Hinzugefügt

- Die Vorlagen-CI prüft die Scannerintegration mit
  [Gitleaks 8.30.1](https://github.com/gitleaks/gitleaks/releases/tag/v8.30.1)
  und einem eigens erstellten Testrepository.
- Die abschließende Prüfung deckt unterbrochene Einrichtung, schreibgeschützte
  Dokumente sowie Projektpfade mit Leerzeichen und Umlauten ab.

Hinweise für bestehende Projekte stehen in der
[Anleitung zum Versionswechsel](docs/RELEASE.md#umstieg-auf-eine-neue-version).
