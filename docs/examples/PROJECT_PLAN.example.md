# Projektentscheidung — Beispiel

Dieses Beispiel zeigt die gewünschte Detailtiefe. Es ist kein Teil der Vorlage,
der beim Initialisieren übernommen werden muss.

## Gewünschte Wirkung

- Welche beobachtbare Veränderung soll das Projekt bewirken? Nutzer können eine
  lokale CSV-Datei prüfen und erhalten eine verständliche Liste fehlerhafter
  Zeilen.
- Für wen ist diese Veränderung relevant? Fachanwender, die vor dem Import eine
  schnelle Qualitätskontrolle benötigen.

## Ausgangslage und Grenzen

- Wie wird die Aufgabe heute erledigt? Die CSV-Datei wird manuell in einer
  Tabellenkalkulation geöffnet und stichprobenartig geprüft.
- Was bleibt bewusst außerhalb dieses Vorhabens? Kein Datenbankimport, keine
  grafische Oberfläche und keine automatische Korrektur der Quelldaten.
- Welche Regeln oder Verträge dürfen sich nicht ändern? Die Eingabedatei wird
  nur gelesen und nie überschrieben.

## Nachweis des Erfolgs

- [ ] Ein realer Ablauf zeigt das gewünschte Ergebnis: `examples/ungueltig.csv`
  meldet die Zeilennummern der ungültigen Einträge.
- [ ] Ein Grenz- oder Fehlerszenario endet kontrolliert: Eine fehlende Datei
  erzeugt eine verständliche Fehlermeldung und Exit-Code ungleich null.
- [ ] Die vorgesehenen Prüfkommandos sind erfolgreich: `./scripts/check.sh`.

## Erster Lieferabschnitt

- enthaltene Nutzerhandlung: CSV-Datei per Kommandozeile prüfen.
- dafür notwendige Änderung: Parser, Validierungsregeln, CLI-Ausgabe und Tests.
- bewusst auf später verschoben: Konfigurierbare Regeln und HTML-Berichte.

## Technischer Rahmen

- vorhandene Laufzeit und Werkzeuge: Wird bei der Initialisierung festgelegt.
- berührte Schnittstellen und Daten: Lokale CSV-Dateien; keine externen Dienste.
- vorgesehene Prüfungen: Unit-Tests für Regeln, CLI-Aufruf mit Beispieldatei,
  vollständiger `./scripts/check.sh`.
- unterstützte Betriebsumgebungen: Lokale Entwicklungsumgebung und CI unter
  Linux; weitere Plattformen nach Bedarf.

## Offene Entscheidungen

- Frage, mögliche Folgen und verantwortliche Person: Soll das CSV-Trennzeichen
  automatisch erkannt werden? Falls ja, muss der Fehlerfall für uneindeutige
  Dateien definiert werden. Verantwortlich: Product Owner.

## Abschlussbedingung

- [ ] Ergebnisse, Grenzen und verbleibende Unsicherheit sind dokumentiert.
- [ ] `./scripts/check.sh` ist erfolgreich.
