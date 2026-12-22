---
name: testplanung
description:
  Entwirft aus zugesichertem Verhalten und Ausfallfolgen einen kompakten,
  priorisierten Satz beobachtbarer Prüfungen. Verwenden, wenn Testfälle geplant
  oder auf relevante Lücken untersucht werden sollen; Implementierung nur auf
  ausdrücklichen Auftrag.
---

# Testplanung

## Zweck und Einsatz

Beobachtbare Verhaltenstests nach Risiko planen.

## Benötigte Angaben

Nutzerablauf, Grenzwerte und Ausfallfolgen.

## Arbeitsablauf

1. Zugesichertes Verhalten, wichtige Aufrufer und bestehende Prüfungen erfassen.
2. Ergebnisse und Zustände benennen, die außerhalb der Komponente sichtbar sein
   müssen.
3. Risiken nach möglicher Auswirkung und Eintrittswahrscheinlichkeit ordnen.
4. Für die wichtigsten Risiken je ein repräsentatives Beispiel, einen
   Grenzübergang und eine absichtliche Fehlbedienung auswählen.
5. Frühere Defekte nur dann ergänzen, wenn ein erneutes Auftreten plausibel ist.
6. Externe Dienste, Zeit und Zufall durch kontrollierte Schnittstellen ersetzen.
7. Tests ausschließlich implementieren, wenn der Auftrag dies einschließt.

Für jeden Fall Zweck, Ausgangslage, Handlung und sichtbares Ergebnis angeben.
Abdeckungswerte dürfen bei der Suche helfen, belegen aber ohne aussagekräftige
Erwartung keine Verhaltenssicherheit.

## Prüfkriterien

Jeder Test benötigt ein beobachtbares Ergebnis und einen klaren Fehlerfall.

## Grenzen und Abbruch

Bei unklarem Sollverhalten Rückfrage statt erfundener Erwartung. Ohne Auftrag
keine Implementierung.

## Ergebnis

Priorisierte Fälle und verbleibende Lücken.
