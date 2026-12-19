# Kapitel 6: Datentypen und Feldgrössen

## 6.1 Warum Datentypen wichtig sind

Jedes Tabellenfeld braucht einen Datentyp und eine Feldgrösse. Der Datentyp legt fest, welche Werte erlaubt sind und was man damit rechnen kann. Die Feldgrösse begrenzt die Länge oder den Wertebereich.

Richtig gewählte Datentypen bringen drei Vorteile:
- **Konsistenz**: Eine Zahl kann nicht versehentlich als Text erfasst werden.
- **Speicher**: Kleinere Typen belegen weniger Platz.
- **Rechnen**: Nur Zahlen und Währungen lassen sich summieren.

## 6.2 Die wichtigsten Access-Datentypen

| Datentyp (Access) | Verwendung | Beispiel |
|---|---|---|
| Autowert (Long Integer) | Eindeutige, automatisch vergebene Nummer, meist Primärschlüssel | MNR, ArtNr |
| Zahl | Zahlen, mit Feldgrösse festgelegt | Long Integer für Fremdschlüssel, Single für Zeiten, Dezimal für Mengen |
| Text | Kurze Texte mit fester Maximallänge (bis 255 Zeichen) | Name, Ort, Adresse |
| Memo | Lange Texte ohne feste Begrenzung | Beschreibung, Notizen |
| Währung | Geldbeträge mit fester Genauigkeit | Lohn, Preis |
| Datum/Uhrzeit | Datumsangaben | Beitrittsdatum, Auftragsdatum |
| Ja/Nein | Wahr oder falsch | Aktiv |

Zu den Zahlenformaten gehören Byte, Integer, Long Integer, Single, Double und Dezimal. Je grösser der Wertebereich, desto mehr Speicher braucht der Typ.

## 6.3 Fremdschlüssel müssen zum Primärschlüssel passen

Der Fremdschlüssel muss denselben Datentyp haben wie der Primärschlüssel, auf den er zeigt. Ein Primärschlüssel als Autowert ist ein Long Integer. Der Fremdschlüssel in der anderen Tabelle muss deshalb als **Zahl (Long Integer)** definiert werden, nicht als Autowert.

Beispiel aus der Garten-Lösung: `GartenArtikel.Lief_Nr` ist Zahl (Long Integer), `Lieferanten.Lief_Nr` ist Autowert. Das ist richtig.

## 6.4 Lösungen zu den Übungen

### Übung 1: Projekt (Mitarbeiter, Abteilung, Projekt)

| Tabelle | Feld | Datentyp | Feldgrösse |
|---|---|---|---|
| Mitarbeiter | MNR | Autowert | Long Integer |
| Mitarbeiter | Name | Text | 25 |
| Mitarbeiter | Vorname | Text | 25 |
| Mitarbeiter | ABT_Nr | Zahl | Long Integer |
| Abteilung | ABT_Nr | Autowert | Long Integer |
| Abteilung | ABT_Name | Text | 25 |
| Mitarbeiter-Projekt | MNR | Zahl | Long Integer |
| Mitarbeiter-Projekt | PROJ_Nr | Zahl | Long Integer |
| Mitarbeiter-Projekt | PROJ_Zeit | Zahl | Single |
| Projekt | PROJ_Nr | Autowert | Long Integer |
| Projekt | PROJ_Name | Text | 25 |

Die Projekt.accdb-Datei enthält die Tabellen `Abteilung`, `Mitarbeiter`, `Mitarbeiter-Projekt` und `Projekt`. Dort heisst das Feld `Nachname` statt `Name`, und `Zeit` statt `PROJ_Zeit`. Die Struktur entspricht sonst der Lösung.

### Garten-Artikel (Gartenzentrum)

| Tabelle | Spalte | Datentyp | Feldgrösse |
|---|---|---|---|
| GartenArtikel | Art_Nr | Autowert | |
| GartenArtikel | Bezeichnung | Text | 30 |
| GartenArtikel | G-Preis | Währung | |
| GartenArtikel | Lief_Nr | Zahl | Long Integer |
| Pflanzen | Pflanzen_Nr | Autowert | |
| Pflanzen | Bezeichnung | Text | 30 |
| Pflanzen | PF-Preis | Währung | |
| kauft | KundenNr | Zahl | Long Integer |
| kauft | Datum | Datum/Uhrzeit | |
| kauft | PflanzenNr | Zahl | Long Integer |
| kauft | PF_Menge | Zahl | Integer |
| kauft | Gerät_Nr | Zahl | Long Integer |
| kauft | Gerät_Menge | Zahl | Integer |
| Lieferanten | Lief_Nr | Autowert | |
| Lieferanten | Lief_Name | Text | 30 |
| Lieferanten | Adresse | Text | 30 |
| Lieferanten | PLZ | Text | 30 |
| Lieferanten | Ort | Text | 30 |
| Kunden | Kunden-Nummer | Autowert | |
| Kunden | Name | Text | 30 |
| Kunden | Vorname | Text | 30 |
| Kunden | Adresse | Text | 30 |
| Kunden | PLZ | Text | 30 |
| Kunden | Ort | Text | 30 |
| Kunden | Telefon | Text | 15 |

Hinweis: Die PLZ sollte als **Text** gespeichert werden, nicht als Zahl. Sonst gehen führende Nullen verloren, und mit PLZ wird nicht gerechnet. Die Lösung schreibt bei den Kunden „Text / Zahl“, das ist uneinheitlich.

### Huber GmbH

| Tabelle | Spalte | Datentyp | Feldgrösse |
|---|---|---|---|
| Lieferant | LNR | Autowert | Long Integer |
| Lieferant | LiefName | Text | 25 |
| Lieferant | Adresse | Text | 25 |
| Lieferant | PLZ | Text | 25 |
| Lieferant | Ort | Text | 25 |
| Artikel | ArtNr | Autowert | Long Integer |
| Artikel | Bezeichnung | Text | 25 |
| Artikel | VK_Preis | Währung | |
| Artikel | Lieferant | Zahl | Long Integer |
| Auftrag | Auf_Nr | Autowert | Long Integer |
| Auftrag | Datum | Datum/Uhrzeit | |
| Auftrag | Kunde | Text | 25 |
| enthält | Auf_Nr | Zahl | Long Integer |
| enthält | Art_Nr | Zahl | Long Integer |
| enthält | Menge | Zahl | Dezimal |
| Mitarbeiter | MNR | Autowert | Long Integer |
| Mitarbeiter | Name | Text | 25 |
| Mitarbeiter | Lohn | Währung | |
| Bearbeitet | MNR | Zahl | Long Integer |
| Bearbeitet | AufNr | Zahl | Long Integer |
| Bearbeitet | Anfang_Datum | Datum/Uhrzeit | |
| Bearbeitet | End_Datum | Datum/Uhrzeit | |

Die Menge (z. B. 1256.325) braucht **Dezimal**, sonst geht die Nachkommastelle verloren.

### Mitgliederverwaltung (Verein)

| Tabelle | Feld | Datentyp | Feldgrösse |
|---|---|---|---|
| Mitglieder | M_NR | Autowert | Long Integer |
| Mitglieder | Vorname | Text | 25 |
| Mitglieder | Nachname | Text | 25 |
| Mitglieder | M_Art_Nr | Zahl | Long Integer |
| Mitglieder | Firma | Text | 50 |
| Mitglieder | Titel | Text | 25 |
| Mitglieder | Tel_G | Text | 25 |
| Mitglieder | Ort | Text | 25 |
| Mitglieder | PLZ | Text | 25 |
| Mitglieder | Tel_P | Text | 25 |
| Mitglieder | Beitrittsdatum | Datum/Uhrzeit | |
| Mitgliedsarten | M_Art_Nr | Autowert | Long Integer |
| Mitgliedsarten | Mitgliedsart | Text | 30 |
| Mitgliedsarten | Mitgliederbeiträge | Währung | |
| Mitglied-Komitee | K_Nr | Zahl | Long Integer |
| Mitglied-Komitee | M_Nr | Zahl | Long Integer |
| Mitglied-Komitee | Position | Text | 25 |
| Zahlungen | Z_Nr | Autowert | Long Integer |
| Zahlungen | M_Nr | Zahl | Long Integer |
| Zahlungen | Zahlungsbetrag | Währung | |
| Zahlungen | Zahlungsdatum | Datum/Uhrzeit | |
| Komitee | K_Nr | Autowert | Long Integer |
| Komitee | K_Name | Text | 25 |
| Komitee | Komiteebeschreibung | Memo | |

Die Lösung ändert gegenüber der Aufgabenstellung drei Dinge: `Zahlungsbetrag` ist **Währung** statt Text, `Komiteebeschreibung` ist **Memo** statt Text, und `Firma` hat 50 statt 25 Zeichen. Ein Geldbetrag als Text lässt sich nicht summieren, deshalb ist die Lösung hier richtig.

## 6.5 Typische Fehler

- **PLZ als Zahl**: führende Nullen fallen weg (z. B. 8000 bleibt, aber 0800 würde zu 800). Immer als Text speichern.
- **Geldbetrag als Text**: Summen funktionieren nicht. Währung verwenden.
- **Fremdschlüssel als Autowert**: Der Fremdschlüssel muss Zahl (Long Integer) sein, sonst lässt er sich nicht zuordnen.
- **Dezimalzahl als Long Integer**: Nachkommastellen gehen verloren. Dezimal oder Double verwenden.
- **Text mit zu kleiner Feldgrösse**: Namen, Firmen oder Adressen werden abgeschnitten. Lieber etwas grosszügiger wählen.

## 6.6 Zusammenfassung

- Jeder Tabellenfeld braucht einen Datentyp und eine Feldgrösse.
- Primärschlüssel sind meist Autowert (Long Integer), Fremdschlüssel sind Zahl (Long Integer).
- Geld in Währung, lange Texte in Memo, Zahlen mit passendem Format.
- PLZ und Telefonnummern als Text, weil nicht gerechnet wird.

## Übungen

1. Warum sollte die Telefonnummer als Text und nicht als Zahl gespeichert werden?
2. Welcher Typ passt für eine Menge wie 0.75 Liter? Begründe deine Wahl.
3. Vergleiche die Vorlage „Mitgliederverwaltung“ mit der Lösung. Welche Änderungen sind sinnvoll, welche nicht?

---

<div align="center">

**Author / Gresa Hisa**

</div>
