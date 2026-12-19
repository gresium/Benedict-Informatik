# Kapitel 10: Zusammenfassung Modul 162 (Daten analysieren und modellieren)

Dieses Kapitel fasst die wichtigsten Inhalte des Moduls 162 zusammen: vom Datensatz über das Datenmodell bis zu Abfragen, Import/Export und Diagrammen. Die Beispiele sind in **Access** und in **SQL** (SQLite-Test) angegeben.

---

## 1. Daten und Dateiformate

- **Daten** können zahlenmässig (Messdaten, Klassifikationen), verbal (Texte) oder nonverbal (Bilder, Musik, Videos) sein.
- **Unformatierte Textdateien** haben keine feste Struktur. Der Text fliesst einfach weiter.
- **Strukturierte Textdateien** trennen Datenelemente durch Trennzeichen (z. B. `;`) oder durch feste Längen.
- **Formatierte Dokumente** (RTF, DOC) speichern zusätzlich Schriftarten, Tabellen und Bilder. Für Auswertungen (Filtern, Summieren) sind sie ungeeignet.
- Für den Austausch zwischen Programmen gelten **TXT** und **RTF** als kleinster gemeinsamer Nenner.

**Merke:** Nur strukturierte Daten lassen sich filtern und berechnen. Deshalb gehören Auswertungen in Tabellen oder Datenbanken.

---

## 2. Grundbegriffe

| Begriff | Bedeutung | Synonym in Tabellen |
|---|---|---|
| Datenelement | kleinste logische Einheit | Feld, Attribut (Spalte) |
| Datensatz | Zusammenfassung zusammengehörender Datenelemente | Record, Tupel (Zeile) |
| Datei | gleichartige Datensätze | Tabelle, Relation |
| Datenbank | Sammlung von Dateien/Tabellen | |

- **Primärschlüssel** identifiziert einen Datensatz eindeutig. Er muss eindeutig, einfach und möglichst unveränderlich sein.
- **Kombischlüssel**: Mehrere Attribute zusammen bilden den eindeutigen Schlüssel (z. B. MNR + PROJ-NR).
- **Fremdschlüssel**: Ein Attribut, das in einer anderen Tabelle Primärschlüssel ist.

---

## 3. Von der flachen Tabelle zur Datenbank

Eine **flache Tabelle** (Flat Table) enthält alles in einer Tabelle. Bei wachsenden Daten treten drei Probleme auf:

- **Redundanz**: Dieselben Daten stehen mehrfach da.
- **Update-Anomalie**: Eine Änderung (z. B. Namenswechsel) muss überall nachgeführt werden, sonst entstehen Widersprüche.
- **Delete-Anomalie**: Wird ein Datensatz gelöscht, gehen unbeabsichtigt andere Informationen verloren (z. B. ein Projekt, wenn der einzige Mitarbeiter es verlässt).
- **Insert-Anomalie**: Ein neues Projekt kann nicht erfasst werden, solange kein Mitarbeiter zugeteilt ist.

**Lösung: Zerlegen in mehrere Tabellen** mit Beziehungen über Schlüssel. Jedes Attribut soll **atomar** sein, also nur einen Wert enthalten.

### Beziehungstypen

| Typ | Beispiel |
|---|---|
| Verknüpfend | Bestellung + Preisliste ergibt Bestellwert |
| Aggregation (Ober-/Teilmenge, ISA) | Pantoffel ist eine Art Schuh |
| Rekursiv (auf sich selbst) | Mutter hat eine Mutter; Adresse vermittelt Adresse |

### Kardinalitäten

| Kardinalität | Bedeutung | Beispiel |
|---|---|---|
| 1:1 | genau eins zu genau eins | Velo und Rahmennummer |
| 1:n | ein Kunde, viele Bestellungen | Kunde → Bestellung |
| n:m | viele zu viele (in relationalen DB nicht direkt möglich) | Farbe ↔ Bettwäsche |

**n:m wird immer über eine Zwischentabelle** aufgelöst (z. B. Mitarbeiter-Projekt mit zwei Fremdschlüsseln).

### Stamm- und Bewegungsdaten

- **Stammdaten** ändern sich selten (Kunden, Lieferanten, Artikel).
- **Bewegungsdaten** entstehen laufend (Aufträge, Bestellzeilen) und werden periodisch archiviert.

---

## 4. Konzeptionelles Datenmodell

- **DSD (Datenstrukturdiagramm)**: Jede Tabelle ist ein Kasten mit drei Zeilen: Name, Primärschlüssel, Fremdschlüssel. Verbindungen gehen vom PK zum FK. Vorgehen in vier Schritten: Tabellennamen, PK, FK, Beziehungen einzeichnen.
- **Relationenschreibweise**, z. B.:
  `Kunde (Ku_NR, Ku_Name, Adresse, PLZ, Ort)`
  `Auftrag (Auf_NR, Auf_Dat, Ku_NR)`
  Unterstrichen wird der Primärschlüssel.
- **ERM/ERD**: Entitäten als Rechtecke, Attribute als Ovale.

**Merke:** Das konzeptionelle Modell ist unabhängig von Software und Hardware.

---

## 5. Access: Einsatz und Objekte

Access eignet sich für mittlere Datenbanken mit mehreren verknüpften Tabellen. Sehr grosse Datenmengen oder viele Benutzer verlangen einen SQL-Server oder eine Mainframe-Lösung.

- **Tabellen**: speichern Daten.
- **Formulare**: benutzerfreundliche Eingabe und Ansicht.
- **Abfragen**: Auswertungen, auch als Dynaset (dynamische Ansicht).
- **Berichte**: Ausdrucke, mit Gruppierungen und Summen.
- **Makros**: automatisieren Routineaktionen per Ereignis.

---

## 6. Physikalisches Modell und Feldeigenschaften

Jedes Feld braucht **Namen** und **Datentyp**. Wichtige Access-Datentypen:

| Access-Datentyp | Verwendung | SQL-Entsprechung (Beispiel) |
|---|---|---|
| Autowert (Zähler) | eindeutiger PK, nur einmal pro Tabelle | `COUNTER` (Access) / `INTEGER PRIMARY KEY` (SQLite) |
| Zahl, Long Integer | Fremdschlüssel, Ganzzahlen | `LONG` / `INTEGER` |
| Text | Namen, PLZ (als Text, da nicht gerechnet) | `TEXT` / `VARCHAR(n)` |
| Memo | lange Texte | `MEMO` / `TEXT` |
| Währung | Geldbeträge | `CURRENCY` / `NUMERIC` |
| Datum/Uhrzeit | Daten | `DATETIME` / `TEXT` (ISO) |
| Ja/Nein | Wahrheitswerte | `YESNO` / `INTEGER` |

**Regeln:**
- Primär- und Fremdschlüssel brauchen denselben Datentyp und dieselbe Feldgrösse.
- Ein Fremdschlüssel darf **nicht** Autowert sein, weil er in der Detailtabelle mehrfach vorkommt. Er wird als Zahl (Long Integer) definiert.
- Feldeigenschaften wie Eingabeformat, Gültigkeitsregel und Eingabezwang erhöhen die Datenintegrität.

### Referentielle Integrität

Wird in Access unter *Extras → Beziehungen* mit dem Kontrollkästchen aktiviert. Sie verhindert:

- einen Auftrag mit einer Kundennummer, die es in `Kunden` nicht gibt;
- das Löschen eines Kunden, der noch Aufträge hat.

So entstehen keine verwaisten Datensätze.

---

## 7. Abfragen und Kriterien

**Projektion** heisst: nur bestimmte Felder anzeigen.

| Kriterium | Access (Entwurf) | SQL |
|---|---|---|
| genau gleich | `Peter` | `WHERE vorname = 'Peter'` |
| Wildcard (Access) | `Berlin*`, `?`, `#` | `LIKE 'Berlin%'`, `_`, Ziffern über `GLOB` |
| und | Kriterien in einer Zeile | `AND` |
| oder | Kriterien in verschiedenen Zeilen | `OR` oder `IN (...)` |
| Zahlenbereich | `Zwischen 3400 Und 7800` (inklusive) | `BETWEEN 3400 AND 7800` |
| Datum | `#14.9.96#` | `'1996-09-14'` (SQLite) |
| Negation | `Nicht "Köln"` | `NOT` / `<>` |
| Sortierung | Zeile *Sortierung* | `ORDER BY` |

**Wichtig:** Access verwendet `*` und `?` als Wildcards. In SQL (Standard) sind es `%` und `_`. Bei Leerzeichen im Kriterium muss der ganze Ausdruck eingegeben werden (`Wie "Berlin ##"`).

### Funktionen und Gruppierung

Funktionen in Access: Gruppierung, Summe, Mittelwert, Max, Min, Anzahl, StdAbw, Varianz, ErsterWert, Letzterwert, Bedingung, Ausdruck.

```sql
-- Summe der Rechnungen je PLZ
SELECT plz, SUM(r_betrag) AS summe
FROM kunden
GROUP BY plz;

-- Mittelwert aller Rechnungen
SELECT AVG(r_betrag) FROM rechnungen;
```

### Abfragen über mehrere Tabellen

Tabellen müssen über eine Beziehung verbunden sein. Ohne Verbindung entsteht ein **kartesisches Produkt**: jeder Datensatz der einen Tabelle wird mit jedem der anderen kombiniert. Das Ergebnis ist dann falsch.

```sql
SELECT k.name, a.auf_nr
FROM kunden AS k
INNER JOIN auftrag AS a ON a.ku_nr = k.ku_nr;
```

---

## 8. Datenaustausch: Import und Export

- **Import** über *Externe Daten*. Mögliche Formate: Excel, Text, Webseite, PDF, Word, dBase, ODBC, Outlook.
- Bei Excel: Tabellenblatt wählen, angeben, ob die erste Zeile Überschriften enthält, Datentypen pro Feld festlegen, Primärschlüssel bestimmen, Tabellennamen wählen.
- Optionen: neue Tabelle, an bestehende Tabelle anfügen (Feldnamen müssen übereinstimmen), oder nur verknüpfen (nicht kopieren).

**Typische Importfehler:**

| Fehler | Ursache |
|---|---|
| Feld abgeschnitten | Wert länger als die Feldgrösse |
| Fehler bei Typumwandlung | falscher Datentyp in der Quelle |
| Schlüsselverletzung | Primärschlüssel doppelt |
| Verstoss gegen Gültigkeitsregel | Wert erfüllt die Regel nicht |
| Kein Wert in notwendigem Feld | *Eingabe erforderlich* ist Ja, Feld leer |
| Nicht lesbarer Datensatz | Texttrennzeichen im Text, muss verdoppelt werden |

- **Export** über *Externe Daten*: Excel, Text (CSV, TXT, RTF), HTML, PDF, Word, dBase, ODBC.

---

## 9. Diagramme

**Terminologie:**
- **Datenreihe**: eine Gruppe zusammengehöriger Werte (z. B. Umsatz eines Jahres).
- **Rubriken**: die Beschriftung der Achsen (z. B. Monate).
- **Datenpunkt**: ein einzelner Wert einer Datenreihe.

**Vorgehen:** Daten inklusive Beschriftung markieren (nicht zusammenhängende Bereiche mit Strg), dann *Einfügen → Diagramm* wählen.

**Diagrammtypen:**

| Typ | Geeignet für |
|---|---|
| Säule | Vergleich zwischen Kategorien |
| Balken | wie Säule, bei langen Beschriftungen |
| Linie | Entwicklung über die Zeit |
| Kreis | Anteile am Ganzen (nur eine Datenreihe) |
| Fläche | Entwicklung und Anteile über die Zeit |
| Punkt | Zusammenhang zweier Grössen |
| Ring, Netz, Blasen, Oberfläche, Kurse | Spezialfälle |

**Skalentypen:**
- **Nominalskala**: nur gleich/ungleich, keine Reihenfolge (z. B. Automarke).
- **Ordinalskala**: Reihenfolge, aber keine gleich grossen Abstände (z. B. Schulnoten).
- **Intervallskala**: gleiche Abstände, kein echter Nullpunkt (z. B. Temperatur in °C).
- **Verhältnisskala**: gleiche Abstände mit echtem Nullpunkt (z. B. Gewicht, Lohn).

---

## 10. Checkliste für die Prüfung

- [ ] Ich erkenne flache Tabellen und nenne Redundanz, Update-, Insert- und Delete-Anomalien.
- [ ] Ich zerlege eine Tabelle und setze PK, FK und Kombischlüssel richtig.
- [ ] Ich löse n:m-Beziehungen über eine Zwischentabelle.
- [ ] Ich zeichne ein DSD und schreibe die Relationenschreibweise.
- [ ] Ich wähle passende Felddatentypen (Autowert, Long Integer, Text, Währung).
- [ ] Ich erkläre referentielle Integrität mit Beispiel.
- [ ] Ich baue Abfragen mit Kriterien, Wildcards, Und/Oder und Gruppierung.
- [ ] Ich importiere und exportiere Excel- und Textdaten und behebe Importfehler.
- [ ] Ich wähle den passenden Diagrammtyp und benenne Datenreihe, Rubrik und Datenpunkt.

---

## Hinweise

- Die SQL-Beispiele sind für SQLite getestet. Die Access-Varianten (Autowert, `[Name]`, `#Datum#`, `*` und `?`) sind nicht getestet, weil Access hier nicht verfügbar ist.
- Die Inhalte stammen aus dem Modulskript Modul 162 (Daten analysieren und modellieren). Die Kapitelnummer 10 ist eine Vorgabe, die bei Bedarf angepasst werden kann.

---

<div align="center">

**Author / Gresa Hisa**

</div>
