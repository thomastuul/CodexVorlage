# Mitmachen

Beschreibe für einen Fehler den Projektzustand, die Schritte, das erwartete und
das beobachtete Ergebnis. Nutze erfundene Daten und bereinigte Logs.

Arbeite für Änderungen auf einem eigenen Entwicklungszweig (Branch). Beachte die
[Projektregeln](AGENTS.md). Ergänze neue Vorlagendateien in
`scripts/template-files.txt`. Prüfe Links und dokumentierte Aufrufe.

```bash
./scripts/doctor.sh --requirements
./scripts/check.sh --template
git diff --check
```

Beschreibe im [Pull Request](docs/GLOSSAR.md#änderungen-gemeinsam-bearbeiten)
(Vorschlag zur Übernahme deiner Änderungen) den Nutzen, die Prüfungen und offene
Grenzen.
