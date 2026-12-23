# Fallbeispiel Huber GmbH: DSD, Relationenschreibweise und Umsetzung

## Ausgangslage

Die Huber GmbH verwaltete ihre Aufträge mit Access. Die Dokumentation ist verloren gegangen. Gesucht sind das DSD und die Relationenschreibweise der bestehenden Datenbank.

## Teil 1: Dokumentation

### Relationenschreibweise

Primärschlüssel sind unterstrichen. Fremdschlüssel werden im Text beschrieben.

```
Mitarbeiter (MNR, Name, Lohn)
bearbeitet (MNR, AufNR, Anfang_Datum, End_Datum)
Auftrag (AufNR, Datum, Kunde)
enthält (AufNR, ArtNR, Menge)
Artikel (ArtNR, Bezeichnung, VK_Preis, LNR)
Lieferant (LNR, LiefName, Adresse, PLZ, Ort)
```

Fremdschlüssel:

| Tabelle | Attribut | verweist auf |
|---|---|---|
| bearbeitet | MNR | Mitarbeiter.MNR |
| bearbeitet | AufNR | Auftrag.AufNR |
| enthält | AufNR | Auftrag.AufNR |
| enthält | ArtNR | Artikel.ArtNR |
| Artikel | LNR | Lieferant.LNR |

Die Schlüssel `bearbeitet (MNR, AufNR)` und `enthält (AufNR, ArtNR)` sind Kombischlüssel. Beide Attribute zusammen identifizieren eine Zeile.

### DSD

Das DSD zeigt die Beziehungen mit Kardinalitäten (Krähenfuss-Notation):

- **Mitarbeiter** 1 — mc **bearbeitet** mc — 1 **Auftrag**: Ein Mitarbeiter kann mehrere Aufträge bearbeiten, und ein Auftrag kann von mehreren Mitarbeitenden bearbeitet werden. Die Verbindung wird über die Tabelle `bearbeitet` aufgelöst.
- **Auftrag** 1 — mc **enthält** mc — 1 **Artikel**: Ein Auftrag enthält mehrere Artikel, und ein Artikel kann in mehreren Aufträgen vorkommen.
- **Artikel** mc — 1 **Lieferant**: Ein Lieferant liefert mehrere Artikel, ein Artikel hat genau einen Lieferanten.

### Hinweise zur Vorlage

- `Auftrag.Datum` enthält nur das Jahr (1998). Für echte Auswertungen wäre der Typ DATE besser.
- `Auftrag.Kunde` enthält Name und Ort in einem Feld („Müller AG, Lenzburg“). Das verletzt die 1. Normalform. Besser wäre eine eigene Tabelle `Kunde`.
- `Mitarbeiter.Name` ist in Access ein reserviertes Wort. In Abfragen muss es deshalb als `[Name]` geschrieben werden.

## Teil 2: Umsetzung in SQL

Die vollständige Lösung liegt in `huber.sql` (getestet in SQLite, inklusive Fremdschlüssel-Prüfung). Die Access-Variante liegt in `huber-access.sql`.

Kontrollabfragen aus dem Skript:

```sql
-- Mitarbeiter mit bearbeiteten Aufträgen
SELECT m.name, b.aufnr, b.anfang_datum, b.end_datum
FROM bearbeitet b
JOIN mitarbeiter m ON m.mnr = b.mnr;

-- Auftragswert (Menge × VK-Preis)
SELECT e.aufnr, ROUND(SUM(e.menge * a.vk_preis), 2) AS auftragswert
FROM enthaelt e
JOIN artikel a ON a.artnr = e.artnr
GROUP BY e.aufnr;
```

Ergebnis für Auftrag 315: 1256.325 × 5.20 = **6'532.89**.

## Teil 3: Anleitung in Access (Entwurf statt SQL)

1. **Tabellen anlegen**: Erstellen → Tabellenentwurf. Jede Tabelle mit den Spalten aus der Relationenschreibweise anlegen.
2. **Primärschlüssel setzen**: Bei `bearbeitet` und `enthält` beide Schlüsselfelder markieren und mit dem Schlüssel-Symbol zusammen als Primärschlüssel festlegen.
3. **Beziehungen erstellen**: Datenbanktools → Beziehungen. Tabellen hinzufügen, Feld per Drag & Drop verbinden, Haken bei „Referentielle Integrität erzwingen“ setzen.
4. **Kontrollieren**: Im Beziehungsfenster sollte das DSD aus Teil 1 sichtbar sein.

Alternativ kannst du die SQL-Ansicht nutzen (Erstellen → Abfrageentwurf → SQL-Ansicht) und `huber-access.sql` einfügen. Dieses Skript ist in Access nicht getestet. Bei Fehlermeldungen die Tabellen im Entwurf anlegen.

---

<div align="center">

**Author | Gresa Hisa**

</div>
