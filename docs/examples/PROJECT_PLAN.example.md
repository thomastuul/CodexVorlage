# Projektentscheidung — Beispiel

Dieses Beispiel zeigt die gewünschte Detailtiefe. Es ist kein Teil der Vorlage,
der bei der Einrichtung übernommen werden muss.

## Gewünschte Wirkung

- Was soll mit dem fertigen Projekt einfacher, schneller oder überhaupt erst
  möglich werden? Nutzer können eine lokale CSV-Datei prüfen und erhalten eine
  verständliche Liste fehlerhafter Zeilen.
- Wem hilft das? Den Fachanwendern, die vor dem Import eine schnelle
  Qualitätskontrolle benötigen.

## Ausgangslage und Grenzen

- Wie wird die Aufgabe heute erledigt? Die CSV-Datei wird manuell in einer
  Tabellenkalkulation geöffnet und stichprobenartig geprüft.
- Was bleibt bewusst außerhalb dieses Vorhabens? Kein Datenbankimport, keine
  grafische Oberfläche und keine automatische Korrektur der Quelldaten.
- Welche Regeln und welches Verhalten müssen erhalten bleiben? Die Eingabedatei
  wird nur gelesen und nie überschrieben.

## Nachweis des Erfolgs

- [ ] Ein realer Ablauf zeigt das gewünschte Ergebnis: `examples/ungueltig.csv`
      meldet die Zeilennummern der ungültigen Einträge.
- [ ] Ein Grenz- oder Fehlerszenario endet kontrolliert: Eine fehlende Datei
      erzeugt eine verständliche Fehlermeldung und Exit-Code ungleich null.
- [ ] Die vorgesehenen Befehle zur Überprüfung sind erfolgreich:
      `./scripts/check.sh`.

## Erster Umsetzungsschritt

- Was der Benutzer tun kann: CSV-Datei per Kommandozeile prüfen.
- dafür notwendige Änderung: Parser, Validierungsregeln, CLI-Ausgabe und Tests.
- bewusst auf später verschoben: Konfigurierbare Regeln und HTML-Berichte.

## Technischer Rahmen

- vorhandene Ausführungsumgebung und Werkzeuge: Wird bei der Projekteinrichtung
  festgelegt.
- berührte Schnittstellen und Daten: Lokale CSV-Dateien; keine externen Dienste.
- vorgesehene Prüfungen: Unit-Tests für Regeln, CLI-Aufruf mit Beispieldatei,
  vollständiger `./scripts/check.sh`.
- Wo kann das Programm ausgeführt werden? Lokale Entwicklungsumgebung und CI
  unter Linux; weitere Plattformen nach Bedarf.

## Offene Entscheidungen

- Frage, mögliche Folgen und verantwortliche Person: Soll das CSV-Trennzeichen
  automatisch erkannt werden? Falls ja, muss der Fehlerfall für uneindeutige
  Dateien definiert werden. Verantwortlich: Product Owner.

## Voraussetzungen für den Abschluss

- [ ] Ergebnisse, Grenzen und verbleibende Unsicherheit sind dokumentiert.
- [ ] `./scripts/check.sh` ist erfolgreich.
