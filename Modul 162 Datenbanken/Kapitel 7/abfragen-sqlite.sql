-- Kapitel 7: Abfragen (SQL-Variante), Übungen „03_Datenauswertung“
-- Getestet gegen die aus den Access-Dateien übernommenen Tabellen.
-- Beträge in tbl_Software und tbl_Bücher sind in Access als Währung mit 4 Nachkommastellen gespeichert.

-- ===== Übung 1: Kunden, Bestellungen, Software =====

-- 1.1 An welchen Daten hat Hans-Beat Mordadini 2000 bestellt?
SELECT DISTINCT b.BestellDatum
FROM tbl_Bestellungen b
JOIN tbl_Kunden k ON k.KundenNr = b.KundenNr
WHERE k.Nachname = 'Mordadini' AND k.Vorname = 'Hans-Beat'
  AND b.BestellDatum BETWEEN '2000-01-01' AND '2000-12-31';

-- 1.2 Welche Personen haben den Artikel «Spector 2.2 deutsch CD» bestellt?
SELECT DISTINCT k.Nachname
FROM tbl_Bestellungen b
JOIN tbl_Kunden k   ON k.KundenNr = b.KundenNr
JOIN tbl_Software s ON s.ArtikelNr = b.ArtikelNr
WHERE s.Artikel = 'Spector 2.2 deutsch CD';

-- 1.3 Die 3 meistbestellten Artikel (Summe der Anzahl, nicht Zeilenzahl)
SELECT s.Artikel, SUM(b.Anzahl) AS total
FROM tbl_Bestellungen b
JOIN tbl_Software s ON s.ArtikelNr = b.ArtikelNr
GROUP BY s.Artikel
ORDER BY total DESC
LIMIT 3;

-- 1.4 Artikel, die nur einmal bestellt wurden
SELECT COUNT(*) AS anzahl
FROM (SELECT ArtikelNr FROM tbl_Bestellungen GROUP BY ArtikelNr HAVING COUNT(*) = 1);

-- 1.5 Wie viele Produkte führen wir von «Adobe»?
SELECT COUNT(*) AS anzahl
FROM tbl_Software s
JOIN tbl_Hersteller h ON h.HerstellerNr = s.HerstellerNr
WHERE h.Hersteller LIKE 'Adobe%';

-- 1.6 Berechnete Werte: Gesamtbetrag, Rabatt, Rechnungsbetrag, Rechnungstotal
SELECT b.BestellNr,
       b.Anzahl * s.Brutto                                   AS gesamtbetrag,
       b.Anzahl * s.Brutto * b.Rabatt                        AS rabattbetrag,
       b.Anzahl * s.Brutto - b.Anzahl * s.Brutto * b.Rabatt  AS rechnungsbetrag,
       (b.Anzahl * s.Brutto - b.Anzahl * s.Brutto * b.Rabatt)
         + (b.Anzahl * s.Brutto - b.Anzahl * s.Brutto * b.Rabatt) * b.MwSt AS rechnungstotal
FROM tbl_Bestellungen b
JOIN tbl_Software s ON s.ArtikelNr = b.ArtikelNr;

-- 1.7 Zahlungsziel (+30 Tage) und Verfalldatum (+10 Tage danach)
SELECT BestellNr,
       BestellDatum,
       date(BestellDatum, '+30 days') AS zahlungsziel,
       date(BestellDatum, '+40 days') AS verfalldatum
FROM tbl_Bestellungen;

-- 1.8 Bestelljahr
SELECT BestellNr, strftime('%Y', BestellDatum) AS bestelljahr
FROM tbl_Bestellungen;

-- ===== Übung 2: Bibliothek =====

-- 2.1 Bücher, die aktuell ausgeliehen sind (keine Rückgabe)
SELECT bu.Titel, a.Ausgabe, be.NachName, be.VorName
FROM tbl_Ausleihe a
JOIN "tbl_Bücher" bu ON bu.ISBN = a.ISBN
JOIN tbl_Benutzer be ON be.BenutzerNr = a.BenutzerNr
WHERE a.Rückgabe IS NULL;

-- 2.2 Wie oft wurde jedes Buch ausgeliehen? Absteigend
SELECT bu.Titel, COUNT(*) AS ausleihen
FROM tbl_Ausleihe a
JOIN "tbl_Bücher" bu ON bu.ISBN = a.ISBN
GROUP BY bu.Titel
ORDER BY ausleihen DESC;

-- 2.3 Ausleihen, die länger als 2 Monate (60 Tage) dauerten
SELECT COUNT(*) AS anzahl
FROM tbl_Ausleihe
WHERE Rückgabe IS NOT NULL
  AND julianday(Rückgabe) - julianday(Ausgabe) > 60;

-- 2.4 Anzahl Benutzerinnen und Benutzer nach Anrede
SELECT Anrede, COUNT(*) AS anzahl
FROM tbl_Benutzer
GROUP BY Anrede;

-- 2.5 Anzahl verschiedener Vornamen
SELECT COUNT(DISTINCT VorName) AS verschiedene_vornamen
FROM tbl_Benutzer;

-- ===== Übung 3: Personal (Löhne und Boni) =====

-- 3.1 Durchschnittlicher Grundlohn und Bonus
SELECT ROUND(AVG(Grundlohn), 2) AS durchschnitt_lohn,
       ROUND(AVG(Bonus) * 100, 2) AS durchschnitt_bonus_prozent
FROM tbl_Person;

-- 3.2 Durchschnittslohn und Bonus nach Anrede
SELECT Anrede,
       ROUND(AVG(Grundlohn), 2) AS durchschnitt_lohn,
       ROUND(AVG(Bonus) * 100, 2) AS durchschnitt_bonus_prozent
FROM tbl_Person
GROUP BY Anrede;

-- 3.3 Lagekennzahlen der Grundlöhne (Summe, Mittel, Min, Max, Spannweite)
-- Standardabweichung: in Access StDev (Stichprobe) bzw. StDevP (Grundgesamtheit), in SQLite nicht eingebaut.
SELECT SUM(Grundlohn) AS summe,
       ROUND(AVG(Grundlohn), 2) AS mittel,
       MIN(Grundlohn) AS minimum,
       MAX(Grundlohn) AS maximum,
       MAX(Grundlohn) - MIN(Grundlohn) AS spannweite
FROM tbl_Person;

-- 3.4 Gesamtlohn jeder Person = Grundlohn + Bonus (in Franken)
SELECT NachName, VorName, Grundlohn, Grundlohn * Bonus AS bonusbetrag,
       Grundlohn + Grundlohn * Bonus AS gesamtlohn
FROM tbl_Person;
