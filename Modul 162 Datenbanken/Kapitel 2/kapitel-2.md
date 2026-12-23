# Kapitel 2: Aggregation und Auswertung mit SQL

## 2.1 Ausgangslage

Die Lohnbuchhaltung liefert eine Liste mit 25 Mitarbeitenden. Jede Zeile enthält Name, Vorname, Abteilung (ABT), Gehalt, Familienstand, Anzahl Kinder und Kinderzulage. Die Aufgabe lautet: Ermittle die Gesamtlohnsumme und verteile sie auf die Abteilungen.

Die Daten sind fiktiv.

## 2.2 Die Tabelle

```sql
CREATE TABLE mitarbeiter (
    id             INTEGER PRIMARY KEY,
    name           VARCHAR(50) NOT NULL,
    vorname        VARCHAR(50) NOT NULL,
    abt            CHAR(2) NOT NULL,
    gehalt         DECIMAL(10,2) NOT NULL,
    famstand       VARCHAR(20) NOT NULL,
    kinder         INTEGER NOT NULL DEFAULT 0,
    kinderzulage   DECIMAL(10,2) NOT NULL DEFAULT 0
);
```

Wichtig ist die Spalte `kinderzulage`. Sie enthält den **Gesamtbetrag** für alle Kinder einer Person, nicht den Betrag pro Kind. Bei 2 Kindern steht dort 360, weil ein Kind 180 Franken bringt.

Die Quelldaten enthalten Tippfehler (`Peler`, `lvlartin`, `Eberriard`) und einen Eintrag `D` bei den Kindern. Diese habe ich im Skript bereinigt. Das ist ein guter Moment, um zu lernen, dass Datenbereinigung vor der Auswertung kommt.

## 2.3 Gesamtlohnsumme und Abteilungen

```sql
-- Gesamtlohnsumme
SELECT SUM(gehalt) AS gehaltssumme,
       SUM(kinderzulage) AS kinderzulagen,
       SUM(gehalt + kinderzulage) AS gesamt_inkl_zulage
FROM mitarbeiter;

-- Lohnsumme pro Abteilung
SELECT abt,
       COUNT(*) AS anzahl,
       SUM(gehalt) AS gehaltssumme,
       SUM(kinderzulage) AS kinderzulagen,
       SUM(gehalt + kinderzulage) AS summe_inkl_zulage
FROM mitarbeiter
GROUP BY abt
ORDER BY abt;
```

Die Gruppierung mit `GROUP BY abt` erzeugt eine Zeile pro Abteilung. Aggregatfunktionen wie `SUM` und `COUNT` rechnen dann pro Gruppe.

Ergebnis (Gehalt inkl. Kinderzulage):

| Abteilung | Anzahl | Gehaltssumme | Kinderzulagen | Summe inkl. Zulage |
|---|---|---|---|---|
| AV | 3 | 12'228.00 | 360 | 12'588.00 |
| BH | 5 | 19'961.29 | 540 | 20'501.29 |
| DP | 2 | 7'312.00 | 540 | 7'852.00 |
| DV | 1 | 3'560.00 | 0 | 3'560.00 |
| EK | 5 | 20'531.77 | 540 | 21'071.77 |
| LA | 3 | 12'400.00 | 360 | 12'760.00 |
| VK | 6 | 21'209.09 | 1'260 | 22'469.09 |
| **Total** | **25** | **97'202.15** | **3'600** | **100'802.15** |

## 2.4 Anteil der Abteilungen

```sql
SELECT abt,
       ROUND(100.0 * SUM(gehalt) / (SELECT SUM(gehalt) FROM mitarbeiter), 2) AS anteil_prozent
FROM mitarbeiter
GROUP BY abt
ORDER BY anteil_prozent DESC;
```

Die Unterabfrage `(SELECT SUM(gehalt) ...)` liefert die Gesamtsumme, durch die jede Abteilungssumme geteilt wird.

## 2.5 Typischer Fehler: Zulage falsch multipliziert

Ein häufiger Fehler ist, die Kinderzulage mit der Anzahl Kinder zu multiplizieren. Da die Spalte bereits den Gesamtbetrag enthält, wird damit doppelt gezählt.

```sql
SELECT name, vorname, kinder, kinderzulage,
       gehalt + kinderzulage * kinder AS falsch_berechnet,
       gehalt + kinderzulage          AS richtig_berechnet
FROM mitarbeiter
WHERE kinder > 1;
```

Bei Kuntz (3 Kinder, Zulage 540) ergibt die falsche Formel 5'474.21, richtig ist 4'394.21.

**Hinweis zur Lösungsdatei:** Die Excel-Lösung `Löhne.xlsx` rechnet die Spalte „Lohn inkl Kinderzulage“ genau so falsch. Bei Mitarbeitenden mit mehr als einem Kind ist die Zulage zu hoch. Die Gesamtsumme dort lautet 104'402.15 statt 100'802.15, die Differenz beträgt 3'600. Die Abteilungssummen für BH, DP, EK, LA und VK sind ebenfalls zu hoch. Nur AV und DV stimmen. Die Gehaltssummen ohne Zulagen (97'202.15) stimmen dagegen.

## 2.6 Zusammenfassung

- `GROUP BY` bildet Gruppen, Aggregatfunktionen wie `SUM` und `COUNT` rechnen pro Gruppe.
- Unterabfragen liefern Werte für Berechnungen wie Prozentanteile.
- Vor der Auswertung die Daten prüfen: Tippfehler, falsche Einheiten und doppelt gezählte Beträge.
- Eine Lösung ist nur so gut wie ihre Kontrolle. Summen immer gegenkontrollieren.

## Übungen

1. Welche Abteilung hat die höchste durchschnittliche Gehaltssumme pro Person?
2. Zähle, wie viele Mitarbeitende pro Familienstand in jeder Abteilung sind (`GROUP BY abt, famstand`).
3. Wie verändert sich die Gesamtsumme, wenn man nur Mitarbeitende mit mindestens einem Kind berücksichtigt (`HAVING` oder `WHERE`)?

---

<div align="center">

**Author | Gresa Hisa**

</div>
