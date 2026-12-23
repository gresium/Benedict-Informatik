# Kapitel 7: Abfragen

## 7.1 Was eine Abfrage macht

Eine Abfrage wählt Datensätze aus einer oder mehreren Tabellen aus, filtert sie, sortiert sie, verknüpft sie und kann Werte berechnen. Das Ergebnis ist eine Tabelle, die nicht gespeichert wird, sondern bei jedem Aufruf neu entsteht.

Die vier Bausteine:
- **Felder**: welche Spalten ausgegeben werden
- **Kriterien**: welche Zeilen passen
- **Sortierung**: wie das Ergebnis geordnet ist
- **Gruppierung und Aggregation**: Summen, Anzahl, Mittelwerte pro Gruppe

## 7.2 Access: Abfrage im Entwurf

1. Erstellen → Abfrageentwurf.
2. Tabellen hinzufügen. Verknüpfungen entstehen automatisch aus den Beziehungen; sonst per Drag & Drop.
3. Felder unten ins Raster ziehen.
4. Im Feld „Kriterien“ den Filter eintragen, z. B. `"Mordadini"` oder `>60`.
5. Im Feld „Sortierung“ auf- oder absteigend wählen.
6. Berechnete Felder: `Gesamtbetrag: [Anzahl]*[Brutto]` in eine leere Spalte schreiben.
7. Gruppieren: Symbol „Summe“ in der Menüleiste (Σ) aktivieren, dann pro Feld Gruppierung, Summe, Anzahl usw. wählen.
8. Ausführen mit dem Ausrufezeichen-Symbol.

## 7.3 SQL: Grundgerüst

```sql
SELECT <Felder>
FROM <Tabellen>
JOIN <Tabelle2> ON <Verknüpfung>
WHERE <Kriterien>
GROUP BY <Gruppierung>
HAVING <Kriterien auf Gruppen>
ORDER BY <Sortierung>;
```

Die Reihenfolge ist wichtig: `WHERE` filtert einzelne Zeilen vor der Gruppierung, `HAVING` filtert Gruppen nach der Aggregation.

## 7.4 Wichtige Muster

| Aufgabe | Access-Entwurf | SQL |
|---|---|---|
| Filter auf Text | Kriterium `"Zürich"` | `WHERE Ort = 'Zürich'` |
| Platzhalter | `Like "Adobe*"` | `LIKE 'Adobe%'` |
| Datumsbereich | `Between #1/1/2000# And #12/31/2000#` | `BETWEEN '2000-01-01' AND '2000-12-31'` |
| Fehlender Wert | `Ist Null` | `IS NULL` |
| Anzahl | Gruppierung + Anzahl | `COUNT(*)` |
| Summe | Gruppierung + Summe | `SUM(feld)` |
| Eindeutige Werte | Eindeutige Werte = Ja | `SELECT DISTINCT` |
| Verknüpfung aller Datensätze | Verknüpfungslinie anpassen | `LEFT JOIN` |
| Text verbinden | `Vorname & " " & Nachname` | `Vorname || ' ' || Nachname` |

## 7.5 Datumsfunktionen

| Aufgabe | Access | SQLite |
|---|---|---|
| +30 Tage | `DateAdd("d", 30, [Bestelldatum])` | `date(Bestelldatum, '+30 days')` |
| Tage zwischen zwei Daten | `DateDiff("d", [Ausgabe], [Rückgabe])` | `julianday(Rückgabe) - julianday(Ausgabe)` |
| Jahr | `Format([Bestelldatum], "yyyy")` | `strftime('%Y', Bestelldatum)` |

## 7.6 Lösungen der Übungen 03_Datenauswertung

Die Lösungen unten sind gegen die Access-Daten geprüft. Alle Zahlen stimmen mit dem Aufgabenblatt überein, ausser wo vermerkt.

### Übung 1: Software und Bestellungen

- **Mordadini, 2000**: 19.07.2000 und 20.07.2000 (Aufgabenblatt ✓)
- **Spector 2.2 deutsch CD**: Buzzi, Zimmermann, Jarczyk, Pfyl, Han-chin (✓)
- **Meistbestellte Artikel** (Summe der Anzahl): WinProxy 4.0 mit 608, RoboHelp mit 590, Powerdeploy mit 398 (✓). Wichtig: Es muss `SUM(Anzahl)` sein, nicht `COUNT(*)`.
- **Einmal bestellt**: 305 (✓)
- **Adobe-Produkte**: 34 (✓)
- **Zürich-Firmen 2000**: Die Lösung nennt 427 (nur „Zürich“). Meine Abfrage liefert 429 verschiedene Kunden. Die Abweichung entsteht durch die Definition „Firma“ und ist im Aufgabenblatt nicht eindeutig festgelegt.

### Übung 2: Bibliothek

- **Aktuell ausgeliehen**: 27 Datensätze (✓)
- **Ausleihen pro Buch**: höchste Werte 93, 92, 69 (✓)
- **Mehr als 2 Monate**: 107 Datensätze (✓)
- **Weiblich / männlich**: 86 und 373 (✓)
- **Verschiedene Vornamen**: 207 (✓)

### Übung 3: Personal

- **Durchschnittlicher Grundlohn**: 5'185.67 Franken (✓)
- **Durchschnittlicher Bonus**: 11.56 % (✓)
- **Frauen / Männer Grundlohn**: 5'079.66 und 5'217.68 (✓)
- **Frauen / Männer Bonus**: 11.10 % und 11.70 % (✓)
- **Summe Grundlöhne**: 2'727'660 Franken, Spannweite 3'479 (✓)
- **Gesamtlohn je Person**: 526 Datensätze (✓)

## 7.7 Typische Fehler

- **Summe statt Anzahl**: Bei „meistbestellt“ zählt die Menge (`SUM(Anzahl)`), nicht die Zeilen.
- **WHERE statt HAVING**: Bedingungen auf Summen gehören in `HAVING`.
- **Fehlende Verknüpfung**: Ohne Join entsteht ein kartesisches Produkt mit unbrauchbaren Zahlen.
- **Währungen falsch skaliert**: Access speichert Währung intern mit Nachkommastellen. Beim Export aus anderen Werkzeugen müssen Werte geprüft werden.
- **Datumsvergleich als Text**: Datumswerte immer als Datum vergleichen, nicht als Zeichenkette.

## 7.8 Zusammenfassung

- Abfragen wählen, filtern, sortieren, verknüpfen und berechnen.
- `WHERE` vor der Gruppierung, `HAVING` danach.
- Access-Entwurf und SQL-Ansicht zeigen dieselbe Logik.
- Vor dem Vertrauen in eine Zahl gegenprüfen, z. B. mit einer zweiten Abfrage.

## Übungen

1. Schreibe eine Abfrage, die alle Kunden aus Bern ausgibt, sortiert nach Nachname.
2. Berechne mit `GROUP BY` die Anzahl Bestellungen pro Kunde und zeige nur Kunden mit mehr als 5 Bestellungen.
3. Warum liefert `COUNT(*)` bei der Frage nach den meistbestellten Artikeln ein anderes Ergebnis als `SUM(Anzahl)`?

---

<div align="center">

**Author | Gresa Hisa**

</div>
