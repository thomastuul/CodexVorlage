# Ein Projekt in Teilschritten einrichten

Wähle einen Textblock für deine eigene Kopie. Ersetze die Platzhalter
`[…]` durch deine Angaben oder „noch offen“. Lass für dein Projekt
unpassende Zeilen weg. Bei einer offenen Idee ist das
[geführte Gespräch](gefuehrte-initialisierung.md) einfacher. Bei vorhandenen
Arbeitsergebnissen starte mit der [Übernahme](uebernahme.md).

## 1. Das eigene Projekt einrichten

```text
Prüfe zuerst nur lesend die Projektkopie und docs/INITIALISIERUNG.md.
Hilf mir, die passende Einrichtung zu wählen.

Projektname und Ziel: […]
Für wen es gedacht ist: […]
Erstes Ergebnis und Kriterien für die Abnahme: […]
Was erhalten bleibt und was ausgeschlossen ist: […]
Arbeitsweise, Aufgaben und Grenzen: […]
Ablage, Materialien und schutzbedürftige Datenarten ohne echte Werte: […]
Nutzung und Weitergabe: […]
Eigene Lizenz oder noch offen: […]
Namensnennung mit Rolle und Wortlaut oder keine Angabe: […]
Gewünschte KI-Assistenten, auch mehrere oder noch offen: […]

Schlage ein Basisprojekt oder ein Projekt mit Projektprüfungen vor.
Erkläre die Folgen für mich. Frage fehlende Entscheidungen einzeln ab.
Zeige mir die geplanten Änderungen am Projektordner. Trenne Herkunft
und Lizenz der Vorlage von den eigenen Angaben. Warte vor Änderungen
auf meine ausdrückliche Bestätigung.

Arbeite danach gemäß docs/INITIALISIERUNG.md nur im gewählten Umfang.
Passe README.md, AGENTS.md und betroffene Verweise an. Fülle
docs/PROJECT_PLAN.md und docs/UEBERGABE.md mit dem tatsächlichen Stand.
Prüfe das erste Ergebnis anhand der vereinbarten Kriterien, soweit es
vorliegt. Lasse ausstehende Abnahmen offen.

Verwende beim Basisprojekt .basisprojekt ohne aktive GitHub-Workflows.
Prüfe Verweise und Wiedereinstieg ohne bisherigen Chat.
Bei Projektprüfungen kläre lokale Ausführung oder GitHub und folge den
dafür vorgesehenen technischen Schritten. Entferne .template-state erst
nach Erfüllung der jeweiligen Voraussetzungen und gesonderter Freigabe.
Berichte den Stand, tatsächliche Prüfungen und die nächsten Schritte.
```

## 2. Nur für Projekte mit automatisierten Projektprüfungen

```text
Bereite die technische Prüfung gemäß docs/INITIALISIERUNG.md vor.
Prüfe zuerst nur lesend, welche Werkzeuge und Tests es schon gibt.

Zu prüfendes Ergebnis: […]
Plattform und erlaubte Zugriffe: […]
Erstellung, Tests und weitere Prüfungen: […]
Gezielt zu erkennender Fehler: […]

Empfiehl nur nötige Ergänzungen und warte vor Änderungen auf meine
Bestätigung. Richte dann scripts/project-check.sh mit echten Prüfungen
ein. Nutze Bash mit set -euo pipefail. Mache die Datei ausführbar und
ändere nichts an externen Systemen. Prüfe das Skript direkt mit einem
gültigen Fall und in einer isolierten Kopie mit einem gezielt eingebauten
Fehler. Nur der zweite Aufruf darf scheitern, und zwar am erwarteten Fehler.
Dokumentiere nach erfolgreicher Gegenprobe beide Ergebnisse und Prüfsumme
in docs/PRUEFNACHWEIS.md. Führe ./scripts/doctor.sh aus und berichte
offene Punkte. Lass .template-state unverändert.
```

## 3. Plan und erste Übergabe entwerfen

```text
Entwirf im Chat docs/PROJECT_PLAN.md und docs/UEBERGABE.md anhand
des bisherigen Gesprächs und der verfügbaren Unterlagen. Ersetze alle
Platzhalter. Lass ungenutzte Musterteile weg. Markiere Unsicherheiten.
Erhalte vorhandene Inhalte und Entscheidungen.

Nenne Ziel, erstes Ergebnis und Abnahmekriterien. Plane nur bei Bedarf
weitere Etappen und Abhängigkeiten. Bei einem Projekt mit Projektprüfungen
beschreibe die belegte Architektur gesondert für docs/ARCHITECTURE.md.

Nenne in der Übergabe den tatsächlichen Stand und nächsten Schritt.
Erhalte den Startauftrag in der vorhandenen Sprache. Warte vor
Dateiänderungen auf meine ausdrückliche Bestätigung.
```

## 4. Eine angefangene Einrichtung abschließen

```text
Ermittle nach docs/INITIALISIERUNG.md nur lesend, welches Profil gewählt
wurde und welche Schritte noch fehlen. Vergleiche die Unterlagen mit dem
tatsächlichen Stand. Melde widersprüchliche Angaben und schlage mir die
kleinste passende Korrektur vor. Warte vor Änderungen auf meine Bestätigung.

Behebe danach ausschließlich die bestätigten Einrichtungsprobleme.
Wiederhole die zum Profil gehörenden Prüfungen. Warte vor dem Entfernen
von .template-state auf meine ausdrückliche Freigabe. Prüfe den erreichten
Stand und berichte offene Punkte, geänderte Dateien, Prüfergebnisse und
verbleibende Risiken. Trenne die Einrichtung von der Abnahme des Ergebnisses.
```

## 5. Nur einen Versuch planen

```text
Meine Idee ist […]. Schlage mir einen kleinen Versuch im Chat vor.
Erkläre, was ich selbst ausprobieren kann und wie ich den Nutzen beurteile.
Kennzeichne offene Fragen. Richte nichts ein und ändere keine Dateien.
```
