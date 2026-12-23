# Kapitel 9: Import, Export und Fallbeispiele

## 9.1 Daten importieren

In Access werden Daten aus Excel oder Textdateien übernommen, damit man sie nicht von Hand abtippen muss.

1. Externe Daten → Neue Datenquelle → aus Datei → Excel (oder Text).
2. Die Datei auswählen. Wichtig: **„Erste Zeile enthält Spaltenüberschriften“** anhaken.
3. Entweder **in eine neue Tabelle importieren** oder **an eine bestehende Tabelle anfügen**. Anfügen geht nur, wenn die Spalten passen.
4. Felder prüfen: Datentyp und Feldgrösse nach dem Import kontrollieren, Primärschlüssel festlegen.
5. Bei Schlüsselkonflikten (doppelte Nummern) meldet Access einen Fehler. Diese Datensätze vorher bereinigen.

**Typische Probleme:**
- Datumsangaben kommen als Zahl oder Text. Im Entwurf auf Datum/Uhrzeit umstellen.
- Dezimalzeichen: Excel mit Komma, Access mit Punkt, je nach Ländereinstellung.
- Leerzeilen und unbenannte Spalten werden mitimportiert.

## 9.2 Daten exportieren

Exportieren lohnt sich, wenn Ergebnisse weiterverarbeitet werden sollen.

- **Excel**: Abfrage markieren → Externe Daten → Exportieren → Excel. Für jede Abfrage eine eigene Datei.
- **Text mit Trennzeichen**: Die Trennzeichen sind Semikolon (`;`), Doppelpunkt (`:`), Stern (`*`), Unterstrich (`_`) usw. Beim Export im Dialog „Mit Trennzeichen“ wählen und das Zeichen eintragen.
- **Text mit festen Längen**: Jede Spalte hat eine feste Breite. Die Breite bestimmt man mit dem Feld Feldgrösse. Leerzeichen füllen die Spalte auf.

## 9.3 Fallbeispiel Tabellenimport (Auftrag04)

Die Datenbank „Auftrag04“ ist unvollständig. Die Daten liegen als Excel-Dateien vor (Artikel, Auftrag, Bestellzeile, Kunde, Lieferanten). Nach dem Import werden drei Abfragen erstellt.

### Ergebnisse (gegen die Musterlösung geprüft)

**Aufgabe 1: Umsatz der Kunden 1998**

| Kunde | Umsatz (Fr.) |
|---|---|
| Colores AG | 3'776.00 |
| Compu SA | 1'180.00 |
| Elektro GmbH | 6'160.00 |
| Ende AG | 1'560.00 |
| Filmverleih 3 Löwen | 245.00 |
| Gartenbau Feller | 16'822.05 |
| Hammer und Hammer AG | 18'825.00 |
| Harteck Getränke AG | 38'201.00 |

Die Musterlösung enthält 21 Kunden, ich habe die ersten acht aufgeführt. Die Werte stimmen mit der Musterlösung überein.

**Aufgabe 2: Aufträge pro Kunde**

Die Aufgabe verlangt mehr als 10 Aufträge. In den Daten erreicht aber kein Kunde diesen Wert, die Abfrage bleibt leer. Die Musterlösung zeigt 17 Kunden mit 3 bis 6 Aufträgen, also in Wirklichkeit „3 oder mehr“. Die Aufgabe und die Musterlösung widersprechen sich. Prüfe, welche Bedingung gelten soll.

**Aufgabe 3: Artikel pro Artikelart**

| Artikelart | Verkaufswert (Fr.) | Anzahl Artikel |
|---|---|---|
| Betriebssystem | 2'804.70 | 8 |
| Datenbank | 19'370.90 | 12 |
| Desktop Publishing | 2'156.40 | 2 |
| Grafik | 4'603.55 | 6 |
| Internet | 7'621.00 | 10 |
| Netware | 22'615.80 | 10 |
| Office Paket | 32'403.93 | 21 |
| Programmiersprache | 9'174.55 | 8 |
| Präsentation | 2'140.20 | 3 |
| Tabellenkalkulation | 18'501.20 | 8 |
| Textverarbeitung | 27'315.30 | 7 |
| Tools | 378.75 | 3 |
| übrige | 49'418.88 | 27 |

Der Verkaufswert ist hier die **Summe der VK-Preise** je Artikel, nicht mit der Bestellmenge multipliziert. Die Aufgabe könnte auch Menge × Preis meinen. Die Musterlösung nimmt die Summe der Preise.

**Aufgabe 4: Export**
Abfragen 1 bis 3 nach Excel und als Textdatei mit den Trennzeichen Semikolon, Unterstrich und Stern exportieren. Der Export entspricht der Anleitung in 9.2.

## 9.4 Fallbeispiel Garten

Die Garten-Datenbank hat die Tabellen GartenArtikel, Pflanzen, Lieferanten, kauft und Kunden. Aufgabe 1 ist die Implementierung in Access, Aufgabe 2 der Datenimport, Aufgabe 3 die Abfragen und Aufgabe 4 der Export.

### Abfragen (gegen die Musterlösung geprüft)

| Nr. | Frage | Ergebnis |
|---|---|---|
| 3.1 | Geräte pro Lieferant | Gardena 4, Landi 2, Optigal 2, Bäumle 2, Gartenhändsche 1 |
| 3.2 | Jahresumsatz je Kunde | Huber Hans 18'208.40, Meier Franz 2'001.60, Kohler Jörg 1'642.20, Isler Anton 630.50 (weitere Kunden siehe SQL) |
| 3.2 (2) | Kunden über Fr. 15'000 | 1 Kunde |
| 3.3 | Gewinn je Gerät über Fr. 1'300 | **Nicht lösbar**: Die Daten enthalten keinen Einkaufspreis, also keinen Gewinn |
| 3.4 | Wie oft wurden Bäume verkauft | 2 |
| 3.5 | Umsatz des Kunden mit Schere und Ficus Benjamin | Leer: Kein Kunde hat beides gekauft |
| 3.6 | Am meisten gekauftes Gerät von Hans Huber | Häksler (Optigal), Menge 8 |
| 3.7 | Durchschnittlicher Pflanzenpreis | Fr. 272.87 |
| 3.8 | Kunden pro Ortschaft | Zürich 3, Bern 2, Bassersdorf, Dübendorf, Glattbrugg, Kloten, Lenzburg je 1 |

**Wichtig bei 3.2:** Gruppiert man nach Namen, werden zwei Kunden mit dem Namen Huber zusammengefasst. Deshalb nach der Kundennummer gruppieren.

**Wichtig bei 3.2:** Fehlende Werte (leere Gerät- oder Pflanzenmenge) müssen mit `Nz()` (Access) bzw. `COALESCE` (SQLite) auf 0 gesetzt werden. Sonst fällt die ganze Zeile weg.

### Export

Abfragen 1 bis 4 nach Excel (eine Datei je Abfrage). Abfragen 5 bis 7 als Textdateien mit je anderem Trennzeichen. Abfrage 8 als Textdatei mit festen Längen.

## 9.5 Typische Fehler

- **Gruppierung nach Namen statt Nummer**: führt zu falschen Summen bei gleichen Namen.
- **Leere Werte in Berechnungen**: ergeben ein leeres Ergebnis, wenn nicht mit `Nz()` bzw. `COALESCE` abgefangen.
- **Datum als Zahl**: Excel-Daten werden oft als Seriennummer importiert.
- **Aufgabe und Lösung widersprechen sich**: Die Bedingung in der Aufgabe prüfen, bevor man die Lösung übernimmt.

## 9.6 Zusammenfassung

- Import mit „Erste Zeile enthält Spaltenüberschriften“, danach Datentypen kontrollieren.
- Export als Excel oder Text, bei Text das Trennzeichen oder die feste Breite festlegen.
- Berechnungen mit leeren Werten absichern.
- Gruppieren nach eindeutiger Nummer, nicht nach Name.

## Übungen

1. Warum wird bei 3.2 nach `Kunden-Nummer` und nicht nach `Name` gruppiert?
2. Wie würdest du den Verkaufswert bei Aufgabe 3 berechnen, wenn er Menge × Preis sein soll?
3. Welche Angabe bräuchte man zusätzlich, um in Aufgabe 3.3 den Gewinn zu berechnen?

---

<div align="center">

**Author | Gresa Hisa**

</div>
