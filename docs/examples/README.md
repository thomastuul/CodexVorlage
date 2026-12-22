# Drei kleine Projekte

Die folgenden Beispieldialoge zeigen, wie aus einer Idee ein prüfbarer erster
Schritt wird. Das Haushaltsbuch läuft im Browser. Für die Python-Beispiele kann
dein Assistent die Befehle im obersten Projektordner starten.
[Terminalhilfe](../TERMINAL.md)

## Haushaltsbuch

„Ich möchte Ausgaben erfassen.“ – „Was willst du sofort sehen?“ – „Die Summe.
Speichern kann warten.“

Öffne [haushalt.html](haushalt.html) lokal im Browser. Der erste Entwurf addiert
Centbeträge im Arbeitsspeicher. Gib 12,50 und 0,10 ein. Die Liste zeigt zwei
Posten, die Summe 12,60 €. Ein negativer Betrag darf nichts ändern. Nach dem
Neuladen steht dort 0,00 €.

[Entwickle das Haushaltsbuch weiter](../ERSTES-PROJEKT.md).

## Dateien sortieren

„Ordne meinen Ordner.“ – „Darf ich Dateien verschieben?“ – „Zeig mir zuerst den
Plan.“

[Der Entwurf](sortieren.py) ordnet JPG und PNG anhand ihrer Endung den Bildern
zu und lässt Unterordner und symbolische Links aus. Ab Python 3.9 kannst du die
Vorschau ohne Schreibzugriff ausprobieren.

```bash
python3 docs/examples/sortieren.py docs/examples
```

Eine Ausgabe ist `api.py -> Sonstige/api.py`. Alle Dateien bleiben am Ort.

## Aufgaben-API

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
