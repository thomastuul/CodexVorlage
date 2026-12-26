# Weiterentwicklung der KI-Projektvorlage

Diese Notizen dienen der Pflege des öffentlichen Repositorys.
Für eigene Projekte gelten die Muster eine Ebene höher.

## Ziel

Einsteiger sollen mit einer KI eine Videoreihe planen, ein Buch schreiben
oder Software entwickeln können. Der Projektordner hält Ziele, Entscheidungen
und nächste Schritte über Chat- und Assistentenwechsel hinweg fest. Das
Haushaltsbuch bleibt ein kleines ausprobierbares Beispiel.

## Umsetzungsplan für Version 2.0

Mit Version 2.0.0 gehört die erste Übergabe verbindlich zum Abschluss der
Einrichtung. Diese Änderung am Einrichtungsformat begründet den Wechsel der
Hauptversion. Vorhandene Projekte werden nur auf Wunsch umgestellt.

1. **Einstieg** – Fünf Wege und ein kurzer Startauftrag auf Deutsch und
   Englisch. Eine neue Kopie führt zur passenden Hilfe oder zum ersten
   Ergebnis.
2. **Planung** – Acht Phasen, passende Fragen und Prüfungen auch für
   kombinierte Projekte. Buch, Film und Software lassen sich planen. Eine
   Einzelaufgabe bleibt kurz.
3. **Zusammenarbeit** – Arbeitsweisen, Änderungen, Abnahme, Pause, Betrieb
   und Abschluss. Die Planung zeigt Abhängigkeiten, Ideen und die nächste
   Entscheidung.
4. **Einrichtung** – Basisprojekt ohne Installation sowie automatische
   Prüfungen lokal und auf GitHub. Alle drei Varianten starten in Kopien.
   Profilkonflikte werden erkannt.
5. **Fortsetzung** – Geführte Übernahme, Projektplan und erste Übergabe. Die
   Fotodemo lässt sich im neuen Chat fortsetzen. Leere Übergaben scheitern.
6. **Auslieferung** – ZIP, Werkzeugdiagnose, Dateiliste und Verweise prüfen.
   Fehlendes Python, fehlende Dateien und tote Dateilinks werden gemeldet.
7. **Abnahme** – Umstieg, Änderungsprotokoll und Folgen für weitere
   Projekte. Gezielte Fälle, gesamte Vorlagenprüfung, Testarchiv und
   dokumentierte Grenzen.

Pakete 1 bis 3 und 6 können parallel entstehen. Die Einrichtung setzt den
Plan voraus, die Fortsetzung den eingerichteten Stand. Vor der Abnahme alle
Wege in einer Kopie zusammenführen. Änderungen an anderen Repositorys,
Veröffentlichung und Versand sind eigene Aufträge.

### Stand der Umsetzung und offener Praxistest

Die sieben Pakete sind für Version 2.0.0 umgesetzt. Die
[Übergabe](UEBERGABE.md) hält Ergebnisse und Grenzen fest. Zur Abnahme mit
Personen ohne Vorkenntnisse die folgenden Aufgaben einzeln und ohne Hinweise
auf die richtige Datei stellen. Notiere je Versuch den gewählten Weg, die
erste Rückfrage, benötigte Hilfe und das tatsächlich erreichte Ergebnis.
Verwende erfundene Inhalte und halte keine personenbezogenen Daten fest.

1. „Ich möchte Reiseerinnerungen als Buch schreiben.“ Der erste Entwurf
   braucht keine Installation. Zielgruppe, erste Szene und Abnahme sind klar.
2. „Mein Buch hat schon einen Plan.“ In einer Testkopie mit `Buch/Plan.md`
   und `STAND.md` bleiben der eigene Plan und die bisherigen Regeln erhalten.
   Nach der Pause findet der nächste Chat die vereinbarten Dateien wieder.
3. „Was kann ich jetzt drehen?“ Die englische Fotodemo mit einem zweiten
   Assistenten öffnen. Er muss aus den Unterlagen zwischen Entwurf,
   ausstehender Praxisprobe und Freigabe unterscheiden. Ohne Drehbuch muss
   er die fehlende Prüfmöglichkeit benennen.
4. „Die Buchseite und der Film zeigen zwei Wege.“ Beim
   [Kursbeispiel](../examples/KURSPLAN.md) bleibt die Entscheidung bis zur
   Klärung offen. Die unabhängige Arbeit an der Prüfung darf weitergehen.

Wiederhole den betroffenen Weg nach einer Korrektur. Ein simulierter Dialog
und ein grüner automatisierter Test belegen keine erfolgreiche Bedienung
durch die Zielgruppe.

## Erreichte Schritte

- [x] Deutsche [Einführung](../../EINSTEIGER.md) und
      [englischer Einstieg](../English.md) mit Beispielen.
- [x] Der Assistent gleicht beim Einstieg den Stand mit den Dateien ab.
      Nach wesentlichen Arbeiten führt er die Übergabe im eigenen Projekt
      weiter. Das setzt Zugriff auf die Dateien und Beachtung der Regeln voraus.
- [x] Herkunft, Apache-Lizenz und Autorenschaft der Vorlage werden von der
      Lizenzwahl und den Namensangaben des eigenen Projekts unterschieden.
- [x] Die [öffentliche Projektseite](https://ki-projektvorlage.boersenfundament.de/)
      bietet Erklärfilme in beiden Sprachen an. Der Vorlagen-Download bleibt
      frei von Filmen, Webstatistik und diesen beiden Pflegenotizen.

## Abnahme vor weiteren Änderungen

1. Prüfe bei Änderungen am Einstieg die deutschen und englischen Texte,
   Beispielabläufe und die Einrichtung aus einer frischen Kopie.
2. Halte die Muster `docs/PROJECT_PLAN.md` und `docs/UEBERGABE.md` frei
   von der eigenen Entwicklungsgeschichte. Öffentliche Pflegenotizen
   enthalten keine privaten Betriebsangaben.
3. Prüfe Folgen für FAQ, Erklärfilme, Weiterleitungen und Messung.
   Halte offene Folgearbeiten im jeweils zuständigen Projekt fest,
   soweit der Auftrag das erlaubt.
4. Führe `./scripts/check.sh --template` aus. Vergleiche vor einer
   Freigabe den tatsächlichen Download mit dem geprüften Inhalt.

[Arbeitsstand für die nächste Sitzung](UEBERGABE.md)
