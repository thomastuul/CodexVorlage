# Dein erstes Programm ohne Programmiererfahrung

Du brauchst eine Idee und eine Möglichkeit, das Ergebnis auszuprobieren. Welche
Sprache und Werkzeuge passen, kann dein Assistent vorschlagen.

## 1. Hol dir eine eigene Kopie

Öffne die [Vorlage auf GitHub](https://github.com/thomastuul/KI-Projektvorlage)
und wähle über der Dateiliste **Code → Download ZIP**. Entpacke die Datei in
einen neuen Ordner, etwa unter Dokumente. Öffne den entpackten Ordner, bis du
`README.md` und `docs` nebeneinander siehst. Das ist dein
[Projektordner](docs/GLOSSAR.md#grundlagen). Öffne die Dateien außerhalb des
ZIP-Archivs. Lokale Änderungen lassen das Original auf GitHub unberührt.
[GitHub erklärt den Download](https://docs.github.com/en/repositories/working-with-files/using-files/downloading-files-from-github).

Für eine öffentliche Vorlage brauchst du für diesen Weg kein GitHub-Konto. Falls
du die Vorlage schon als eigenen Ordner hast, kannst du direkt weitermachen. Für
ein eigenes GitHub-Projekt gibt es einen
[zweiten Weg](docs/VORAUSSETZUNGEN.md#eigenes-projekt-auf-github).

## 2. Probiere das Haushaltsbuch aus

1. Öffne im Projektordner `docs`, dann `examples` und doppelklicke auf
   `haushalt.html`. Falls du Text siehst, wähle „Öffnen mit“ und deinen Browser.
2. Gib `12,50` ein und klicke auf **Eintragen**. Wiederhole das mit `0,10`.
3. Siehst du zwei Einträge und **12,60 €**? Damit hast du die Addition getestet.
4. Versuche `-1`. Die Summe muss gleich bleiben. Lade die Seite neu. Die Liste
   ist leer und die Summe steht wieder auf null. Das Beispiel speichert nichts
   dauerhaft.

Dafür reichen die Datei und ein Browser. Du brauchst weder ein Terminal noch
eine KI. [Hilfe bei Problemen](docs/HILFE.md)

## 3. Starte dein eigenes Projekt

Öffne in deinem KI-Assistenten den **gesamten Projektordner**. Prüfe mit dem
[Auftrag zum Dateizugriff](docs/ASSISTENTEN.md#zugriff-prüfen), was er für dich
erledigen kann. In einem reinen Chat kannst du zunächst planen und
[den Einstiegstext](prompts/einsteiger.md) selbst einfügen.

Kopiere den folgenden Text in den Chat. Ersetze den letzten Satz durch deine
Idee.

```text
Lies prompts/einsteiger.md. Stelle mir eine Frage nach der anderen.
Erkläre die Möglichkeiten und warte vor Änderungen auf meine Zustimmung.
Ich möchte meine Ausgaben erfassen und sofort die Gesamtsumme sehen.
```

Du darfst „noch offen“ sagen. Lass dir erklären, welche Entscheidungen jetzt
nötig sind und welche warten können.

![Deine Schritte von der Idee bis zum Ausprobieren](docs/assets/meine-schritte.svg)

## 4. Prüfe den Plan

| Du                    | Deine KI mit deiner Erlaubnis                   |
| --------------------- | ----------------------------------------------- |
| Beschreibst dein Ziel | Prüft Voraussetzungen und schlägt Werkzeuge vor |
| Legst den Umfang fest | Erklärt Dateien, Kosten und Datenwege           |
| Genehmigst Änderungen | Richtet ein, entwickelt und testet              |
| Probierst es aus      | Untersucht Fehler und pflegt die Anleitung      |

![Welche Arbeit die KI übernimmt](docs/assets/aufgaben-ki.svg)

Kannst du sagen, was danach funktioniert, wie du es öffnest und was mit deinen
Daten passiert? Wenn etwas unklar ist, frage nach. Genehmige nur den
beschriebenen Umfang. Vor dem Abschluss der Einrichtung zeigt dir die KI die
Testergebnisse und bittet um eine gesonderte Freigabe.

Die KI fragt dich auch, wie du dein Projekt nutzen oder weitergeben möchtest und
wen sie nennen soll. Du kannst einen Namen, ein Pseudonym oder eine Organisation
angeben oder die Angabe weglassen. Die KI erklärt dir passende Lizenzen. Du
kannst darüber später entscheiden.

## 5. Nutze das Ergebnis

Lass dir zeigen, wo dein Programm liegt, wie du es öffnest, beendest und morgen
wieder startest. Vergleiche es mit deinem Wunsch. Beschreibe Abweichungen anhand
eines Beispiels. Im [vollständigen Tutorial](docs/ERSTES-PROJEKT.md) siehst du
auch, wie du die Arbeit sicherst und später fortsetzt.

### Im nächsten Chat weitermachen

Öffne denselben Ordner und frage **„Wo stehen wir und wie geht es weiter?“**
Wenn die KI die Projektregeln befolgt und Dateien bearbeiten kann, hält sie nach
wichtigen Arbeitsschritten den Stand selbstständig fest. Für eine
[ausführliche Übergabe](prompts/uebergabe.md) kannst du sie extra darum bitten.
Bei einem abrupten Abbruch können die letzten Schritte fehlen.

## Welche Dateien sind für mich wichtig?

| Datei oder Ordner                  | Was du damit machst                  |
| ---------------------------------- | ------------------------------------ |
| `README.md` und `EINSTEIGER.md`    | Überblick und Einstieg lesen         |
| `SCHNELLSTART.md`                  | Weitere Aufträge auswählen           |
| `docs/GLOSSAR.md`                  | Fachbegriffe nachschlagen            |
| `docs/examples/`                   | Beispiele ausprobieren               |
| `docs/PROJECT_PLAN.md`             | Gemeinsam mit der KI ausfüllen       |
| `prompts/`                         | Aufträge kopieren                    |
| `BEDIENUNG.md`                     | Später deine Anwendung starten       |
| `docs/UEBERGABE.md`                | Gespeicherten Stand nachlesen        |
| `src/` und `tests/`                | Programm und Tests der KI überlassen |
| `scripts/` und `skills/`           | Hilfen für die KI                    |
| `AGENTS.md` und versteckte Dateien | Nur gezielt ändern lassen            |

## Was darf ich weitergeben?

Übe mit erfundenen Daten. Teile keine Passwörter, Zugangscodes, privaten
Schlüssel, Bank- oder Kartendaten, Kundendaten, fremden Dokumente oder
vertraulichen Arbeitsunterlagen. Prüfe auch Bildschirmbilder und
Fehlermeldungen.

Lass dir vor dem Löschen oder Überschreiben, vor Installationen,
Administratorzugriff, Veröffentlichungen, kostenpflichtigen Diensten oder
Datenübertragungen erklären, was betroffen ist und wie du abbrechen kannst.
Entscheide darüber jeweils ausdrücklich. Ein lokaler Projektordner allein sagt
nichts darüber aus, wohin ein KI-Dienst Inhalte sendet.

[Werkzeuge einrichten](docs/VORAUSSETZUNGEN.md) · [Glossar](docs/GLOSSAR.md) ·
[Zur Übersicht](README.md)
