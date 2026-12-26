# Assistenten auswählen und wechseln

## Welcher Assistent passt zu mir?

Für die Planung genügt ein Chat. Wenn du wenig selbst am Computer ausführen
möchtest, wähle einen Assistenten, der deinen Projektordner öffnen und nach
Freigabe bearbeiten und testen kann. Prüfe Kosten, Berechtigungen und
Datenübertragung für dein Konto vorab.

| Aufgabe     | Mit Projektzugriff       | Nur Chat                    |
| ----------- | ------------------------ | --------------------------- |
| Lesen       | Freigegebene Dateien     | Texte selbst einfügen       |
| Ändern      | Mit Recht und Zustimmung | Entwurf selbst übernehmen   |
| Testen      | Mit Ausführungsrecht     | Selbst starten              |
| Fehlersuche | Dateien und Ausgaben     | Bereinigte Meldungen teilen |

## Zugriff prüfen

```text
Ich habe noch keine Programmiererfahrung. Prüfe nur lesend, ob du
README.md und docs/PROJECT_PLAN.md im geöffneten Ordner findest.
Welche Dateien kannst du lesen? Darfst du schreiben oder Programme starten?
Was muss ich selbst tun? Kennzeichne ungewisse Rechte. Schreibe keine
Testdateien und ändere nichts.
```

Bei Erfolg
[starte das Interview](../EINSTEIGER.md#3-starte-dein-eigenes-projekt). Fehlt
der Zugriff, kopiere den ersten Textblock aus dem
[Startauftrag](../prompts/einsteiger.md) in den Chat. Ergänze bei Bedarf
bereinigte Auszüge. Entwürfe im Chat speicherst du selbst.

## Für den Assistenten

Die Auswahl ist optional. Öffne deine Kopie der Vorlage und beginne bei Bedarf
mit diesem Auftrag, auch mit einem lokalen Modell ohne automatische Erkennung.

```text
Lies AGENTS.md und skills/README.md. Verwende für meinen Auftrag die passende
Anleitung. Falls du die Dateien nicht öffnen kannst, frage nach ihrem Inhalt.
```

Ohne Dateizugriff gibst du die Regeln und die gewählte Anleitung als Text mit.
Prüfe vor der Weitergabe, ob sie vertrauliche Projektdaten enthalten.

## Einrichtung in der Kopie der Vorlage

Für ein Basisprojekt genügt der obige Auftrag. Lass die KI vor dem
Einrichten beschreiben, welche Dateien sie lesen und gegebenenfalls anlegen
würde. Falls ihr auf den Katalog oder eigene Verweise zurückgreift, prüft in
einem neuen Chat, ob die KI den nächsten Schritt und die Grenzen erklären kann.

![So erhalten die Assistenten Regeln und Arbeitsanleitungen (Skills)](assets/assistenten.svg)

Der Assistent kann die folgenden Befehle im [Terminal](TERMINAL.md) ausführen.
Wähle nur benötigte Namen. Der erste Aufruf zeigt die Vorschau. Prüfe sie, bevor
du den zweiten erlaubst. Dieses Beispiel richtet drei Assistenten ein.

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

Wiederhole den Aufruf, um weitere Assistenten hinzuzufügen. Die Vorschau
meldet passende Dateien als „Bereits eingerichtet“. Sie bleiben erhalten.
Bei abweichenden Zieldateien bricht die Vorschau
ab. Prüfe dann die vorhandenen Regeln und ergänze fehlende Verweise nach
Freigabe manuell. Prüfe nach einem Wechsel in einer neuen Sitzung, ob der
Assistent die Projektregeln und den passenden Ablauf wiedergeben kann.

Die Einrichtung installiert keine Software. Berechtigungen, die abgeschirmte
Arbeitsumgebung (Sandbox) und [MCP](../MCP.md) konfigurierst du je Assistent
separat.
