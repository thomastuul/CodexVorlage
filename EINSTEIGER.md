# Dein erstes Projekt mit KI

Du kannst sofort im Chat anfangen. Schreibe zum Beispiel „Hilf mir, eine
Übung für mein Fotobuch zu entwerfen. Frag mich zuerst, für wen ich schreibe.“
Für einen kurzen Versuch reicht das. Für mehrere Gespräche lohnt sich ein
eigener Ordner. Dafür brauchst du keine Installation, kein Git und kein
Terminal.

Du möchtest erst sehen, wie das funktioniert?
[Übernimm den zweiten Chat einer Fotoreihe](docs/examples/fotografie/README.md).
Du hast schon eigene Dateien? [Vergleiche sie zuerst](prompts/uebernahme.md).

## 1. Hol dir eine eigene Kopie

1. Öffne die [Vorlage auf GitHub](https://github.com/thomastuul/KI-Projektvorlage).
   Wähle **Code → Download ZIP**. Dafür brauchst du kein GitHub-Konto.
2. Entpacke die Datei in einen **neuen Ordner**, etwa unter Dokumente.
   Öffne den Ordner, bis du `README.md`, `docs` und `prompts` nebeneinander
   siehst. Das ist dein Projektordner.
3. Arbeite in diesem Ordner. Das ZIP bleibt als unveränderte Vorlage erhalten.
   Entpacke es nie über ein vorhandenes Projekt.

Hast du schon eine Kopie? Dann kannst du gleich
[dein Projekt starten](#3-starte-dein-eigenes-projekt).
[Hilfe beim Entpacken](docs/VORAUSSETZUNGEN.md)

## 2. Probiere das Haushaltsbuch aus

Dieser Schritt ist freiwillig. Du kannst im Browser üben, wie du ein
Ergebnis selbst prüfst.

1. Öffne im Projektordner `docs`, dann `examples` und doppelklicke auf
   `haushalt.html`. Falls du Text siehst, wähle „Öffnen mit“ und deinen Browser.
2. Gib `12,50` ein und klicke auf **Eintragen**. Wiederhole das mit `0,10`.
   Siehst du zwei Einträge und **12,60 €**?
3. Versuche `-1`. Die Summe muss gleich bleiben. Lade die Seite neu.
   Die Liste ist leer und die Summe steht wieder auf null. Die Einträge
   gehen beim Neuladen verloren.

### Dein erstes Programm ohne Programmiererfahrung

Möchtest du neben jedem Betrag einen Verwendungszweck sehen? Im
[Haushaltsbuch zum Weiterentwickeln](docs/ERSTES-PROJEKT.md) gehst du
von der ersten Idee bis zur eigenen Anwendung. [Hilfe bei Problemen](docs/HILFE.md)

## 3. Starte dein eigenes Projekt

Öffne den Projektordner im [KI-Assistenten](docs/ASSISTENTEN.md#zugriff-prüfen).
Beschreibe dein Vorhaben frei oder nutze den gemeinsamen Startauftrag.

```text
Lies prompts/einsteiger.md und führe mich durch den passenden Einstieg.
Stelle mir jeweils nur eine Frage. Ändere erst nach meiner ausdrücklichen
Bestätigung etwas.
```

Ohne Dateizugriff füge den [Auftrag](prompts/einsteiger.md) selbst in den
Chat ein. Die KI kann dir dann Entwürfe liefern. Du speicherst und prüfst
sie selbst.

Für eine eigene Idee im reinen Chat kannst du mit einem leeren Ordner
beginnen. Bitte die KI um einen kurzen Plan und einen Stand zum Kopieren.
Speichere beides mit deinem Entwurf. Dabei ist keine vollständige
Vorlageneinrichtung nötig. Öffne beim nächsten Mal die Texte und füge
die benötigten Auszüge wieder ein. Wenn du Dateien aus der Vorlage
übernimmst, beachte die [Hinweise zur Herkunft](docs/INITIALISIERUNG.md).

### So könnte das erste Gespräch weitergehen

**Du** – Ich möchte ein kurzes Fotobuch schreiben.

**KI** – Wer soll es lesen?

**Du** – Menschen mit ihrer ersten Kamera.

**KI** – Was sollen sie nach der ersten Seite können?

**Du** – Zwei Fotos aufnehmen und erkennen, wo die Schärfe liegt.

Du kannst „noch offen“ sagen oder um eine Empfehlung bitten. Der Einstieg
ist **geführt**. Später kannst du ein ganzes Arbeitspaket **selbstständig**
bearbeiten lassen oder mehrere vereinbarte Etappen **weitgehend autonom**
freigeben. [Was die KI dabei entscheiden darf](docs/PROJEKTABLAUF.md)

## 4. Prüfe den Plan

Für das Fotobuch genügt ein **Basisprojekt**. So kurz kann der Plan sein.

| Frage                  | Vereinbarung                                       |
| ---------------------- | -------------------------------------------------- |
| Was ist das Ziel?      | Anfänger erkennen, wo die Kamera scharfstellt.     |
| Was entsteht zuerst?   | Eine Übung mit zwei Aufnahmen in `uebung.md`.      |
| Wann ist sie gelungen? | Jemand benennt in beiden Fotos die scharfe Stelle. |

Die KI erklärt, was sie im Ordner einrichten, ändern und prüfen will.
Sie schlägt vor, wie sie Originale erhält und den Stand festhält.
Du bestimmst den Umfang. Lizenz und Namensnennung für eigene Inhalte
kannst du später entscheiden. Die Angaben zur Vorlage bleiben getrennt.

Wenn der Vorschlag passt, gib genau diesen Umfang frei. Zum Beispiel
„Richte das besprochene Basisprojekt in meiner Kopie ein. Entwirf nur die
erste Übung. Halte den Stand fest. Installiere und veröffentliche nichts.“
Das restliche Buch bleibt offen.

**Einrichtung abschließen** – Bei einer vollständigen Kopie kennzeichnet
die versteckte Datei `.template-state` eine noch offene Einrichtung. Lass
dir den Plan, die erste Übergabe und die Prüfergebnisse zeigen. Kannst du
den nächsten Schritt allein aus den Dateien erkennen? Erst wenn das klappt
und die [Prüfungen zum gewählten Projekt](docs/INITIALISIERUNG.md#3-abschluss)
passen, gib das Entfernen von `.template-state` gesondert frei.
Prüfe danach den Stand erneut. Die Abnahme deiner Übung folgt getrennt.

## 5. Nutze das Ergebnis

Öffne `uebung.md` in einem Texteditor. Kann eine Testperson der Anleitung
folgen und beide Bilder vergleichen? Wenn sie an einer Stelle stockt,
beschreibe diese Stelle. Lass die KI nach deiner Zustimmung nur den
betroffenen Schritt überarbeiten. Wiederhole den Versuch. Du entscheidest,
wann du die Fassung annimmst.

Prüfe, ob der Stand in `docs/UEBERGABE.md` stimmt. Speichere deine Dateien
und schließe den Editor. Kopiere den Ordner zur Sicherung an einen zweiten
Ort und öffne dort probeweise die Übung. Arbeite im Original weiter.

### Im nächsten Chat weitermachen

Öffne denselben Arbeitsordner und frage „Wo stehen wir und wie geht es
weiter?“ Vergleiche die Antwort mit `uebung.md` und der Übergabe. Nach
einem Abbruch können letzte Änderungen fehlen. Ohne Dateizugriff gibst du
die bereinigten Texte selbst weiter. [Auftrag zum Fortsetzen](prompts/weiterarbeiten.md)

Wenn dein Ziel erreicht ist, kannst du [das Projekt abschließen](prompts/abschluss.md).
Bei einem Buch wiederholst du die Arbeit für das nächste Kapitel.

## Welche Dateien sind für mich wichtig?

| Ort                    | Inhalt                                       |
| ---------------------- | -------------------------------------------- |
| `README.md`            | Einstieg in das jeweilige Projekt            |
| `docs/PROJECT_PLAN.md` | Ziel, nächstes Ergebnis und Abnahmekriterien |
| `docs/UEBERGABE.md`    | Stand, offene Punkte und neuer Startauftrag  |
| `docs/decisions/`      | Wichtige Entscheidungen mit Begründung       |
| `BEDIENUNG.md`         | Start und Ende einer Anwendung               |

## Was darf ich weitergeben?

Übe mit erfundenen Daten. Teile keine Passwörter, privaten Schlüssel,
Bankdaten, fremden Dokumente oder vertraulichen Arbeitsunterlagen. Prüfe
auch Bildschirmbilder und Fehlermeldungen. Selbst bei lokalen Dateien
kann ein KI-Dienst Inhalte übertragen.

Lass dir vor dem Löschen, Überschreiben, Installieren, Veröffentlichen,
vor Kosten, Administratorzugriff oder Datenübertragungen erklären, was
betroffen ist und wie du abbrechen kannst. Entscheide jeweils ausdrücklich.

[Glossar](docs/GLOSSAR.md) · [Hilfe](docs/HILFE.md) · [Zur Übersicht](README.md)
