# Dein erstes Projekt – ein Haushaltsbuch

Für die erste Runde reicht eine
[entpackte Kopie](../EINSTEIGER.md#1-hol-dir-eine-eigene-kopie). Wir erweitern
das vorhandene Beispiel in einer eigenen Arbeitskopie. Die Beschreibungen in
diesem Tutorial sind ein Entwicklungsziel. Die mitgelieferte Seite addiert
bisher nur Beträge.

## 1. Beschreibe deine Idee

Öffne `docs/examples/haushalt.html` im Browser. Trage `12,50` ein. Siehst du den
Betrag? Trage zusätzlich `0,10` ein. So sieht das unveränderte Beispiel nach
beiden Eingaben aus.

![Haushaltsbuch mit 12,50 € und 0,10 € und der Summe 12,60 €](assets/haushalt.png)

Öffne jetzt den [Projektordner im Assistenten](ASSISTENTEN.md#zugriff-prüfen)
und schreibe:

```text
Lies prompts/einsteiger.md. Ich möchte bei jeder Ausgabe sehen, wofür
ich das Geld ausgegeben habe. Verwende das Haushaltsbuch als Ausgangspunkt.
Stelle mir eine Frage nach der anderen. Plane zunächst nur.
```

## 2. Beantworte die Fragen

**KI** – Was möchtest du nach der Eingabe sehen?

**Du** – Zum Beispiel „Brot“ neben 2,50 € und darunter die neue Gesamtsumme.

**KI** – Darf die Beschreibung leer bleiben?

**Du** – Ja. Dann reicht der Betrag wie bisher.

**KI** – Sollen die Einträge nach dem Schließen noch da sein?

**Du** – Für die erste Version darf die Liste beim Neuladen leer werden.

## 3. Prüfe den Plan

Eine passende Empfehlung wäre eine einzelne lokale Browserseite. Sie benötigt
für die Nutzung keinen Server. Der Plan sollte eine neue Datei
`src/haushalt.html`, ein optionales Beschreibungsfeld, unveränderte
Betragsregeln, sichere Anzeige als Text und Tests vorsehen. Das Original bleibt
zum Vergleich erhalten.

Bitte die KI, den Plan für die lokale Projekteinrichtung einschließlich
benötigter Testwerkzeuge, Dateiliste und möglicher Installationen zu erklären.
Vergleiche ihn mit deinen Antworten. Ist die dauerhafte Speicherung wirklich
ausgeschlossen?

## 4. Gib den vereinbarten Umfang frei

Wenn du den konkreten Plan geprüft hast, kannst du schreiben:

```text
Setze den besprochenen Plan für die lokale Kopie um. Erhalte das Original.
Beachte docs/INITIALISIERUNG.md und teste die vereinbarten Fälle.
Installiere und veröffentliche nichts ohne gesonderte Zustimmung.
Zeige mir vor dem Abschluss die Testergebnisse und offene Punkte.
```

Fehlen Werkzeuge, klärt die KI das mit dir. Lass dir zeigen, dass der normale
Test besteht und der Test mit eingebautem Fehler in der getrennten Kopie
scheitert. Erst dann kannst du das Entfernen von `.template-state` ausdrücklich
genehmigen. Die KI prüft danach die Einrichtung und das Programm erneut. Bei
einem Fehler bleibt die Einrichtung offen.

## 5. Öffne deine Version

Öffne die neue Datei `src/haushalt.html` laut `BEDIENUNG.md`. Du solltest ein
zusätzliches Feld für die Beschreibung sehen. Fehlt es, prüfe zuerst, ob du
versehentlich das Original geöffnet hast.

## 6. Probiere die Funktion aus

Starte mit einer leeren Liste und prüfe der Reihe nach.

| Eingabe                   | Erwartetes Ergebnis                  |
| ------------------------- | ------------------------------------ |
| 2,50 und Brot             | Ein Eintrag mit Brot und 2,50 €      |
| 1,20 ohne Beschreibung    | Zwei Einträge, zusammen 3,70 €       |
| `-1` als negativer Betrag | Keine neue Ausgabe, weiterhin 3,70 € |
| Seite neu laden           | Leere Liste und 0,00 €               |

## 7. Melde einen Fehler

Ein möglicher Bericht, falls die Summe falsch ist:

```text
Nach 2,50 für Brot und 1,20 ohne Beschreibung erwarte ich 3,70 €.
Ich sehe weiterhin 2,50 €. Untersuche das zuerst ohne Änderungen.
```

Lass dir vor einer Korrektur die Ursache erklären. Wiederhole danach den
Versuch. Die KI soll einen Test ergänzen, der ein erneutes Auftreten erkennt.

## 8. Erweitere das Programm

```text
Ich möchte den letzten Eintrag rückgängig machen können.
Schlage zuerst vor, was der Knopf bei einer leeren Liste tun soll.
```

Nach Freigabe und Umsetzung muss aus 3,70 € wieder 2,50 € werden. Prüfe auch die
leere Liste. Lass die Anleitung aktualisieren.

## 9. Sichere den funktionierenden Stand

Schließe den Browser-Tab. Kopiere den Projektordner in einen neuen, datierten
Sicherungsordner außerhalb des Projekts. Prüfe, ob sich die gesicherte Seite
öffnen lässt. Die Kopie sichert das Programm, die flüchtigen Einträge gehen beim
Neuladen verloren. Gib keine privaten Projektdateien weiter. Wenn du Git nutzt,
kannst du stattdessen einen lokalen
[Commit](GLOSSAR.md#änderungen-gemeinsam-bearbeiten) beauftragen.

## 10. Arbeite später weiter

Öffne morgen den ursprünglichen Arbeitsordner und frage „Wo stehen wir und wie
geht es weiter?“ Prüfe, ob die KI den [gespeicherten Stand](UEBERGABE.md) mit
den Dateien vergleicht. Bei Bedarf hilft der
[Auftrag für den neuen Chat](UEBERGABE.md#neuer-chat). Die nächste Idee könnte
sein, Ausgaben dauerhaft zu speichern. Entscheide vorher, wer diese Daten lesen
darf.

[Zurück zum Einstieg](../EINSTEIGER.md) · [Hilfe](HILFE.md)
