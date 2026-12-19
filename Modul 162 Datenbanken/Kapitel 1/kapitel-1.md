# Kapitel 1: Einführung in Datenbanken

## 1.1 Was ist eine Datenbank?

Eine Datenbank ist eine strukturierte Sammlung von Daten, die dauerhaft gespeichert und mit einer Datenbankverwaltungssoftware (DBMS) abgefragt, geändert und verwaltet wird. Typische Beispiele sind Kundenverwaltungen, Warenwirtschaftssysteme oder Adressbücher.

Im Gegensatz zu einer einfachen Tabellenkalkulation (z. B. eine Excel-Datei) bietet eine Datenbank:

- **Konsistenz**: Regeln sorgen dafür, dass Daten gültig bleiben (z. B. eine PLZ muss vier Ziffern haben).
- **Mehrbenutzerzugriff**: Mehrere Personen oder Programme können gleichzeitig arbeiten.
- **Abfragen**: Daten lassen sich mit einer Abfragesprache (SQL) gezielt filtern und verknüpfen.
- **Datensicherheit**: Zugriffsrechte und Transaktionen schützen vor Verlust und fehlerhaften Änderungen.

## 1.2 Begriffe

| Begriff | Bedeutung | Beispiel |
|---|---|---|
| Tabelle | Menge gleichartiger Datensätze | `adressen` |
| Spalte (Attribut) | Eigenschaft eines Datensatzes | `Ort`, `Lohn` |
| Zeile (Datensatz, Tupel) | Ein einzelner Eintrag | Doris Meier, Bern |
| Primärschlüssel | Eindeutige Kennung einer Zeile | `Satz` |
| Datentyp | Art der gespeicherten Werte | Text, Ganzzahl, Dezimalzahl |

## 1.3 Ein Beispiel: Adressverwaltung

Wir betrachten eine einfache Adressliste mit den Spalten Satz, Code, Anrede, Name, Vorname, Strasse, PLZ, Ort und Lohn. Die Daten sind fiktiv.

| Satz | Code | Anrede | Name | Vorname | Strasse | PLZ | Ort | Lohn |
|---|---|---|---|---|---|---|---|---|
| 1 | W | Frau | Meier | Doris | Bahnhofstrasse | 3000 | Bern | 3215 |
| 2 | M | Herrn | Huber | Felix | Florastrasse | 9000 | St.Gallen | 5430 |
| 3 | M | Herrn | Meier | Hans | Rübenweg | 3500 | Langnau | 5740 |
| 4 | W | Frau | Hugentobler | Rita | Kanalstrasse | 8050 | Zürich | 2890 |
| 5 | W | Frau | Krähenbühl | Maria | Wildisbach | 3000 | Bern | 4620 |
| 6 | M | Herrn | Hauer | Moritz | Baumallee | 4000 | Basel | 6385 |

Die Tabelle funktioniert, hat aber Schwächen: Der Ort "Bern" steht zweimal als Text, und bei einer Änderung müsste man jede Stelle einzeln anpassen. Das zeigt, warum man Daten in mehrere Tabellen aufteilt (Normalisierung, siehe Kapitel 2).

## 1.4 Der erste Schritt in SQL

SQL (Structured Query Language) ist die Standardsprache für relationale Datenbanken. Mit wenigen Befehlen lässt sich die Adressliste erstellen und abfragen:

```sql
CREATE TABLE adressen (
    satz     INTEGER PRIMARY KEY,
    code     CHAR(1) NOT NULL,
    anrede   VARCHAR(10) NOT NULL,
    name     VARCHAR(50) NOT NULL,
    vorname  VARCHAR(50) NOT NULL,
    strasse  VARCHAR(100) NOT NULL,
    plz      CHAR(4) NOT NULL,
    ort      VARCHAR(50) NOT NULL,
    lohn     INTEGER
);

INSERT INTO adressen VALUES
    (1, 'W', 'Frau', 'Meier', 'Doris', 'Bahnhofstrasse', '3000', 'Bern', 3215),
    (2, 'M', 'Herrn', 'Huber', 'Felix', 'Florastrasse', '9000', 'St.Gallen', 5430),
    (3, 'M', 'Herrn', 'Meier', 'Hans', 'Rübenweg', '3500', 'Langnau', 5740),
    (4, 'W', 'Frau', 'Hugentobler', 'Rita', 'Kanalstrasse', '8050', 'Zürich', 2890),
    (5, 'W', 'Frau', 'Krähenbühl', 'Maria', 'Wildisbach', '3000', 'Bern', 4620),
    (6, 'M', 'Herrn', 'Hauer', 'Moritz', 'Baumallee', '4000', 'Basel', 6385);

-- Alle Personen in Bern, nach Name sortiert
SELECT name, vorname, ort
FROM adressen
WHERE ort = 'Bern'
ORDER BY name;

-- Durchschnittlicher Lohn
SELECT AVG(lohn) AS durchschnittslohn
FROM adressen;
```

Das vollständige Skript liegt in `adressen.sql`.

## 1.5 Zusammenfassung

- Eine Datenbank speichert Daten strukturiert und dauerhaft.
- Daten liegen in Tabellen mit Spalten (Attributen) und Zeilen (Datensätzen).
- Jede Tabelle braucht einen Primärschlüssel.
- SQL dient zum Erstellen (`CREATE`), Befüllen (`INSERT`) und Abfragen (`SELECT`) von Daten.

## Übungen

1. Erstelle eine Abfrage, die alle Personen mit einem Lohn über 5000 Franken ausgibt.
2. Zähle, wie viele Personen in jedem Ort wohnen (`GROUP BY ort`).
3. Überlege: Welche Daten in der Tabelle wiederholen sich? Wo würdest du eine zweite Tabelle anlegen?

---

<div align="center">

**Author / Gresa Hisa**

</div>
