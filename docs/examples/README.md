# Beispiele zum Ausprobieren

## Eine Fotoreihe im zweiten Chat

Ein Drehbuch liegt vor. Kann eine neue KI erkennen, was noch zu prüfen ist?
Vergleiche die Antwort mit Plan, Übergabe und Entscheidung. Probiere es
anschließend mit fehlenden Dateien. Dafür brauchst du keine Installation.

[Deutsch](fotografie/README.md) · [English](fotografie/en/README.md)

## Zwei Beispiele für die Planung

- [Ein Kurs mit Buch, Film und App](KURSPLAN.md) zeigt Abhängigkeiten,
  parallele Arbeit und eine Entscheidung bei widersprüchlichen Angaben.
- [Ein Programm für CSV-Dateien](PROJECT_PLAN.example.md) zeigt die nötigen
  Angaben vor einer technischen Umsetzung.

## Drei kleine Projekte

Für das Haushaltsbuch genügt ein Browser. Für die zwei Python-Beispiele
starte die Befehle im obersten Ordner der entpackten Vorlage.
[Terminalhilfe](../TERMINAL.md)

### Haushaltsbuch

„Ich möchte Ausgaben erfassen.“ – „Was willst du sofort sehen?“ – „Die Summe.
Speichern kann warten.“

Öffne [haushalt.html](haushalt.html) lokal im Browser. Der erste Entwurf addiert
Centbeträge im Arbeitsspeicher. Gib 12,50 und 0,10 ein. Die Liste zeigt zwei
Posten, die Summe 12,60 €. Ein negativer Betrag darf nichts ändern. Nach dem
Neuladen steht dort 0,00 €.

[Entwickle das Haushaltsbuch weiter](../ERSTES-PROJEKT.md).

### Dateien sortieren

„Ordne meinen Ordner.“ – „Darf ich Dateien verschieben?“ – „Zeig mir zuerst den
Plan.“

[Der Entwurf](sortieren.py) ordnet JPG und PNG anhand ihrer Endung den Bildern
zu und lässt Unterordner und symbolische Links aus. Ab Python 3.9 kannst du die
Vorschau ohne Schreibzugriff ausprobieren.

```bash
python3 docs/examples/sortieren.py docs/examples
```

Eine Ausgabe ist `api.py -> Sonstige/api.py`. Alle Dateien bleiben am Ort.

### Aufgaben-API

„Ich möchte Aufgaben abrufen.“ – „Auch bearbeiten?“ – „Erst einmal nur lesen.“

[Der lokale Server](api.py) liefert feste Beispieldaten ohne Datenbank. Starte
ihn mit Python 3.9 oder neuer und beende ihn mit Strg+C.

```bash
python3 docs/examples/api.py
```

Öffne `http://127.0.0.1:8080/tasks` im Browser. Du erhältst
`[{"id":1,"title":"Test"}]`. Für `/missing` folgt HTTP 404. Verwende den Server
nur lokal für diese Demo.

## Beispiele automatisch testen

Teste beide Python-Beispiele mit temporärem Ordner und freiem lokalem Port.

```bash
python3 -B docs/examples/test_examples.py
```

Ein weiteres Beispiel für Bash zeigt, wie ein
[Test des Grußes an Ada](../../SCHNELLSTART.md#direkt-ausprobieren)
eine falsche Erwartung erkennt.
