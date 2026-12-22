# Assistenten auswählen und wechseln

Die Auswahl ist optional. Öffne deine Projektkopie und beginne bei Bedarf mit
diesem Auftrag, auch mit einem lokalen Modell ohne automatische Erkennung.

```text
Lies AGENTS.md und skills/README.md. Verwende für meinen Auftrag die passende
Anleitung. Falls du die Dateien nicht öffnen kannst, frage nach ihrem Inhalt.
```

Ohne Dateizugriff gibst du die Regeln und die gewählte Anleitung als Text mit.
Prüfe vor der Weitergabe, ob sie vertrauliche Projektdaten enthalten.

## Einrichtung in der Projektkopie

![So erhalten die Assistenten Regeln und Arbeitsanleitungen (Skills)](assets/assistenten.svg)

Wähle einen oder mehrere Namen. Für eine Vorschau und anschließend nach
Bestätigung für die Einrichtung nutzt du beispielsweise diese Befehle.

```bash
./scripts/assistants.sh claude gemini copilot
./scripts/assistants.sh --apply claude gemini copilot
```

- Codex verwendet für die
  [Skill-Erkennung](https://developers.openai.com/codex/skills/) den
  mitgelieferten Link `.agents/skills` auf `../skills`. Die Option `codex` kann
  einen fehlenden Link wieder anlegen. Ohne Unterstützung für symbolische Links
  verwende den Katalog direkt.
- `claude` und `gemini` importieren die Regeln über
  [CLAUDE.md](https://code.claude.com/docs/en/memory) und
  [GEMINI.md](https://geminicli.com/docs/cli/gemini-md/).
- `copilot` verweist in
  [.github/copilot-instructions.md](https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions)
  auf die Projektregeln.
- `cursor` und `opencode` nutzen die vorhandene AGENTS.md direkt. Siehe
  [Cursor](https://cursor.com/docs/context/rules) und
  [OpenCode](https://opencode.ai/docs/rules/).
- `local` nutzt den obigen Auftrag ohne zusätzliche Dateien.

Wiederhole den Aufruf, um weitere Assistenten hinzuzufügen. Bestehende
Einrichtungen bleiben erhalten. Bei abweichenden Zieldateien bricht die Vorschau
ab. Prüfe dann die vorhandenen Regeln und ergänze fehlende Verweise nach
Freigabe manuell. Prüfe nach einem Wechsel in einer neuen Sitzung, ob der
Assistent die Projektregeln und den passenden Ablauf wiedergeben kann.

Die Einrichtung installiert keine Software. Berechtigungen, die abgeschirmte
Arbeitsumgebung (Sandbox) und [MCP](../MCP.md) konfigurierst du je Assistent
separat.
