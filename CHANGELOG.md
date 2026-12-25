# Änderungsprotokoll

## Unveröffentlicht

- Die Projektregeln sehen vor, dass die KI nach wesentlichen Arbeiten den
  Projektstand festhält und bei einem Chatwechsel prüft.
- Die Einrichtung trennt Vorlagenlizenz und Herkunft von der Lizenz und
  Namensnennung für eigene Inhalte.

## v1.0.0 – 22.12.2026

Änderungen gegenüber dem Stand von PR #15 (`f465c4c`).

### Geändert

- GitHub Actions verwendet den festgelegten Commit von
  [Checkout v7.0.1](https://github.com/actions/checkout/releases/tag/v7.0.1).
  Die die mit Git erfassten Änderungen (Diff)-Prüfung unterscheidet Pull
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
