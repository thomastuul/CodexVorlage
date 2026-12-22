# Änderung

## Was und warum?

[…]

## Was gehört zum Auftrag und was bleibt ausgeschlossen?

[…]

## Testnachweis

```text
# Bei Pflege der noch nicht eingerichteten Vorlage:
./scripts/check.sh --template

# Im eingerichteten Projekt:
./scripts/check.sh

# Alternativ bei reinen Dokumentationsänderungen:
./scripts/check.sh --structure-only
[…]
```

## Risiken, Datenschutz und Rückkehr zum vorherigen Stand

[…]

## Checkliste

- [ ] Diff selbst gelesen
- [ ] Kriterien für die erfolgreiche Umsetzung erfüllt
- [ ] Tests für Normal-, Rand- und Fehlerfälle geprüft
- [ ] Dokumentation entspricht dem tatsächlichen Verhalten
- [ ] Keine Secrets oder privaten Daten enthalten
