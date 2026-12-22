# Architektur

> Für KI-Assistenten und erfahrene Entwickler. Du kannst die technischen
> Schritte deinem Assistenten übertragen.
> [Deine Aufgaben beim Einstieg](../EINSTEIGER.md#4-prüfe-den-plan)

## Wie die Anwendung mit ihrer Umgebung zusammenarbeitet

- Nutzer und wichtigste Anwendungsfälle: […]
- Ein- und Ausgaben: […]
- externe Systeme und Übergänge zwischen Bereichen mit unterschiedlichen
  Sicherheitsanforderungen: […]

## Bestandteile des Programms

Beschreibe für jede öffentliche Schnittstelle, worauf sich andere Programme
verlassen können.

| Komponente | Verantwortung | Zugesichertes Verhalten nach außen |
| ---------- | ------------- | ---------------------------------- |
| […]        | […]           | […]                                |

## Daten und Zustände

- dauerhaft gespeicherte Daten: […]
- sensible oder personenbezogene Daten: […]
- Wie ändern sich die Daten und welche Regeln müssen immer gelten? […]

## Entscheidungen und Grenzen

- gewählte Sprache, Ausführungsumgebung und Buildsystem: […]
- Welche zusätzliche Software wird benötigt und warum? […]
- Ausgeschlossene Funktionen und bekannte Grenzen: […]

Dokumentiere nur die tatsächlich implementierte Architektur. Größere
Entscheidungen erhalten bei Bedarf ein separates Entscheidungsprotokoll unter
`docs/decisions/`.
