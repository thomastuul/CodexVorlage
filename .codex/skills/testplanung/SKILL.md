---
name: testplanung
description: Leitet aus öffentlichem Verhalten einen kleinen, priorisierten Testplan mit Normal-, Rand-, Fehler- und Regressionstests ab.
---

# Testplanung

1. Lies Vertrag, Aufrufer und vorhandene Tests der Zielkomponente.
2. Formuliere beobachtbares Verhalten und Invarianten.
3. Erstelle Fälle für Normalverhalten, Grenzen, ungültige Eingaben und bekannte
   Regressionen.
4. Priorisiere wenige aussagekräftige Tests vor hoher Fallzahl.
5. Vermeide Netzwerk, Uhrzeit und Zufall oder kontrolliere sie explizit.
6. Implementiere Tests nur, wenn der Auftrag dies verlangt.

Gib je Fall Name, Voraussetzung, Aktion und erwartetes Ergebnis an. Coverage ist
ein Hinweis auf Lücken, aber kein Ersatz für sinnvolle Assertions.
