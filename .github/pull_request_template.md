# Änderung

## Was und warum?

[…]

## Umfang und Nicht-Ziele

[…]

## Testnachweis

```text
# Bei Pflege der noch nicht initialisierten Vorlage:
./scripts/check.sh --template

# Im initialisierten Projekt:
./scripts/check.sh

# Alternativ bei reinen Dokumentationsänderungen:
./scripts/check.sh --structure-only
[…]
```

## Risiken, Datenschutz und Rollback

[…]

## Checkliste

- [ ] Diff selbst gelesen
- [ ] Akzeptanzkriterien erfüllt
- [ ] Tests für Normal-, Rand- und Fehlerfälle geprüft
- [ ] Dokumentation entspricht dem tatsächlichen Verhalten
- [ ] Keine Secrets oder privaten Daten enthalten
