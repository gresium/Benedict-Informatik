-- Kapitel 7: Abfragen, Access-SQL-Ansicht (Übungen „03_Datenauswertung“)
-- Ausführen: Erstellen > Abfrageentwurf > Schliessen > SQL-Ansicht, Code einfügen, Ausführen.
-- Unterschiede zur SQLite-Variante: Datumswerte in #...#, Platzhalter * und ?, Funktionen DateAdd, DateDiff, Format.
-- Ungetestet in Access (hier kein Access verfügbar), Logik aber gegen die SQLite-Version geprüft.

-- 1.1 Bestelldaten von Hans-Beat Mordadini im Jahr 2000
SELECT DISTINCT b.BestellDatum
FROM tbl_Bestellungen AS b
INNER JOIN tbl_Kunden AS k ON k.KundenNr = b.KundenNr
WHERE k.Nachname = "Mordadini" AND k.Vorname = "Hans-Beat"
  AND b.BestellDatum BETWEEN #1/1/2000# AND #12/31/2000#;

-- 1.2 Personen, die «Spector 2.2 deutsch CD» bestellt haben
SELECT DISTINCT k.Nachname
FROM (tbl_Bestellungen AS b
  INNER JOIN tbl_Kunden AS k ON k.KundenNr = b.KundenNr)
  INNER JOIN tbl_Software AS s ON s.ArtikelNr = b.ArtikelNr
WHERE s.Artikel = "Spector 2.2 deutsch CD";

-- 1.3 Die 3 meistbestellten Artikel (Summe der Anzahl)
SELECT TOP 3 s.Artikel, Sum(b.Anzahl) AS total
FROM tbl_Bestellungen AS b
INNER JOIN tbl_Software AS s ON s.ArtikelNr = b.ArtikelNr
GROUP BY s.Artikel
ORDER BY Sum(b.Anzahl) DESC;

-- 1.4 Artikel, die nur einmal bestellt wurden (Abfrage als Unterabfrage)
SELECT Count(*) AS anzahl
FROM (SELECT ArtikelNr FROM tbl_Bestellungen GROUP BY ArtikelNr HAVING Count(*) = 1) AS x;

-- 1.5 Produkte von «Adobe»
SELECT Count(*) AS anzahl
FROM tbl_Software AS s
INNER JOIN tbl_Hersteller AS h ON h.HerstellerNr = s.HerstellerNr
WHERE h.Hersteller LIKE "Adobe*";

-- 1.6 Berechnete Werte (Gesamtbetrag, Rabatt, Rechnungsbetrag, Rechnungstotal)
-- Access erlaubt keinen Verweis auf Aliasnamen in derselben SELECT-Zeile,
-- deshalb werden die Ausdrücke ausgeschrieben (oder in der Entwurfsansicht als Spalten getrennt angelegt).
SELECT b.BestellNr,
       b.Anzahl * s.Brutto AS Gesamtbetrag,
       b.Anzahl * s.Brutto * b.Rabatt AS Rabattbetrag,
       b.Anzahl * s.Brutto - b.Anzahl * s.Brutto * b.Rabatt AS Rechnungsbetrag,
       (b.Anzahl * s.Brutto - b.Anzahl * s.Brutto * b.Rabatt) + (b.Anzahl * s.Brutto - b.Anzahl * s.Brutto * b.Rabatt) * b.MwSt AS Rechnungstotal
FROM tbl_Bestellungen AS b
INNER JOIN tbl_Software AS s ON s.ArtikelNr = b.ArtikelNr;

-- 1.7 Zahlungsziel (+30 Tage) und Verfalldatum (+10 Tage danach)
SELECT BestellNr, BestellDatum,
       DateAdd("d", 30, BestellDatum) AS Zahlungsziel,
       DateAdd("d", 10, DateAdd("d", 30, BestellDatum)) AS Verfalldatum
FROM tbl_Bestellungen;

-- 1.8 Bestelljahr
SELECT BestellNr, Format([BestellDatum], "yyyy") AS Bestelljahr
FROM tbl_Bestellungen;

-- 2.1 Aktuell ausgeliehene Bücher
SELECT bu.Titel, a.Ausgabe, be.NachName, be.VorName
FROM (tbl_Ausleihe AS a
  INNER JOIN [tbl_Bücher] AS bu ON bu.ISBN = a.ISBN)
  INNER JOIN tbl_Benutzer AS be ON be.BenutzerNr = a.BenutzerNr
WHERE a.Rückgabe IS NULL;

-- 2.2 Ausleihen pro Buch, absteigend
SELECT bu.Titel, Count(*) AS Ausleihen
FROM tbl_Ausleihe AS a
INNER JOIN [tbl_Bücher] AS bu ON bu.ISBN = a.ISBN
GROUP BY bu.Titel
ORDER BY Count(*) DESC;

-- 2.3 Ausleihen länger als 60 Tage
SELECT Count(*) AS anzahl
FROM tbl_Ausleihe
WHERE Rückgabe IS NOT NULL
  AND DateDiff("d", Ausgabe, Rückgabe) > 60;

-- 2.4 Benutzer nach Anrede
SELECT Anrede, Count(*) AS anzahl
FROM tbl_Benutzer
GROUP BY Anrede;

-- 2.5 Anzahl verschiedener Vornamen
SELECT Count(DISTINCT VorName) AS verschiedene_vornamen
FROM tbl_Benutzer;

-- 3.1 Durchschnittlicher Grundlohn und Bonus
SELECT Round(Avg(Grundlohn), 2) AS durchschnitt_lohn,
       Round(Avg(Bonus) * 100, 2) AS durchschnitt_bonus_prozent
FROM tbl_Person;

-- 3.2 Nach Anrede
SELECT Anrede,
       Round(Avg(Grundlohn), 2) AS durchschnitt_lohn,
       Round(Avg(Bonus) * 100, 2) AS durchschnitt_bonus_prozent
FROM tbl_Person
GROUP BY Anrede;

-- 3.3 Lagekennzahlen der Grundlöhne inkl. Standardabweichung (Stichprobe StDev, Grundgesamtheit StDevP)
SELECT Sum(Grundlohn) AS summe,
       Avg(Grundlohn) AS mittel,
       StDev(Grundlohn) AS stabw,
       StDevP(Grundlohn) AS stabwn,
       Min(Grundlohn) AS minimum,
       Max(Grundlohn) AS maximum,
       Max(Grundlohn) - Min(Grundlohn) AS spannweite
FROM tbl_Person;

-- 3.4 Gesamtlohn jeder Person = Grundlohn + Bonus (in Franken)
SELECT NachName, VorName, Grundlohn, Grundlohn * Bonus AS bonusbetrag,
       Grundlohn + Grundlohn * Bonus AS Gesamtlohn
FROM tbl_Person;
