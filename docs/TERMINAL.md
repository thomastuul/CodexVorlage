# Erste Schritte im Terminal

Ein [Terminal](GLOSSAR.md#werkzeuge-und-dateien) ist ein Fenster für
Textbefehle. Dein Assistent kann die folgenden Schritte bei entsprechendem
Zugriff übernehmen. Für das
[Browserbeispiel](../EINSTEIGER.md#2-probiere-das-haushaltsbuch-aus) brauchst du
sie nicht.

1. [Öffne das Terminal für dein Betriebssystem](VORAUSSETZUNGEN.md).
2. Gib `pwd` ein und drücke die Eingabetaste. Du siehst deinen aktuellen Ordner.
3. Wechsle mit `cd "Pfad zum Projektordner"` in deine Kopie. Ersetze den Text in
   Anführungszeichen durch den tatsächlichen Pfad. Die Anführungszeichen
   schützen Leerzeichen. Mit `cd ..` kommst du eine Ebene zurück.
4. Gib `ls` ein. Siehst du `README.md`, `scripts` und `docs`? Sonst prüfe den
   Ordner.
5. Kopiere jeweils eine Befehlszeile vollständig, einschließlich `./`, und
   drücke die Eingabetaste. `./` bedeutet „aus diesem Ordner“.

```bash
./scripts/doctor.sh
```

Bei einer frischen Vorlage sind offene Schritte normal. Sobald die
Eingabeaufforderung wieder erscheint, ist der Befehl beendet. Gib unmittelbar
danach `echo $?` ein, um den Rückgabecode zu sehen. Bei dieser Diagnose bedeutet
0 vollständig, 1 noch offen und 2 falscher Aufruf. Ein laufendes Programm im
Vordergrund kannst du meist mit Strg+C unterbrechen. Dabei können ungespeicherte
Eingaben verloren gehen.

Wenn „Permission denied“ erscheint, prüfe mit `ls -l scripts/doctor.sh` die
Datei und lass dir die Rechte erklären. Für eine vertrauenswürdige Kopie kannst
du die Diagnose mit `bash scripts/doctor.sh` starten. Andere Skripte benötigen
weiterhin ihre Ausführungsrechte. Verwende keine pauschalen Rechteänderungen.
Bei `sudo` oder einer Passwortabfrage halte an und kläre zuerst, warum
zusätzliche Rechte nötig sind.

Teile bei Problemen den Befehl und die bereinigte Ausgabe mit dem Assistenten.
Entferne persönliche Pfade, Schlüssel und vertrauliche Daten.
[Hilfe anfordern](HILFE.md)
