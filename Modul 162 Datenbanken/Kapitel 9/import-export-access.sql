-- Kapitel 9: Abfragen zu den Fallbeispielen Tabellenimport (Auftrag04) und Garten, Access-SQL
-- Ausführen: Erstellen > Abfrageentwurf > SQL-Ansicht. Ungetestet in Access.
-- Die Entsprechung zur SQLite-Version: Year() statt strftime, Platzhalter * statt %, Nz() statt COALESCE.
-- Hinweis: In Access sind Datumsfelder echte Datumswerte. Wenn der Excel-Import die Daten als Zahl bringt,
-- das Feld im Entwurf auf Datum/Uhrzeit umstellen.

-- ===== Fallbeispiel Tabellenimport (Auftrag04) =====

-- A1: Umsatz der Kunden im Jahr 1998 (VK * Menge)
SELECT k.Ku_Name, Round(Sum(a.VK * b.MENGE), 2) AS Umsatz
FROM ((Bestellzeile AS b
  INNER JOIN Auftrag AS au ON au.Auf_NR = b.AUF_NR)
  INNER JOIN Artikel AS a ON a.ART_NR = b.ART_NR)
  INNER JOIN Kunde AS k ON k.Ku_NR = au.Ku_NR
WHERE Year(au.Auf_Dat) = 1998
GROUP BY k.Ku_Name
ORDER BY k.Ku_Name;

-- A2: Anzahl Aufträge pro Kunde, mehr als 10 (Aufgabe). Die Musterlösung nutzt >= 3.
SELECT k.Ku_Name, Count(*) AS anzahl_auftraege
FROM Auftrag AS au
INNER JOIN Kunde AS k ON k.Ku_NR = au.Ku_NR
GROUP BY k.Ku_NR, k.Ku_Name
HAVING Count(*) > 10;

-- A3: Anzahl Artikel pro Artikelart und Verkaufswert (Summe der VK-Preise)
SELECT Artikelart, Round(Sum(VK), 2) AS verkaufswert, Count(*) AS anzahl_artikel
FROM Artikel
GROUP BY Artikelart
ORDER BY Artikelart;

-- ===== Fallbeispiel Garten =====

-- G3.1: Anzahl Geräte pro Lieferant
SELECT l.Lief_name AS lieferant, Count(*) AS anzahl_geraete
FROM Ger_te AS g
INNER JOIN Lieferanten AS l ON l.Lief_nr = g.Lief_nr
GROUP BY l.Lief_name
ORDER BY l.Lief_name;

-- G3.2: Jahresumsatz je Kunde
SELECT k.[Kunden-Nummer], k.Name, k.Vorname,
       Round(Sum(Nz(kf.[Gerät-Menge],0) * Nz(g.[g-Preis],0) + Nz(kf.[PF-Menge],0) * Nz(p.[pf-Preis],0)), 2) AS umsatz
FROM (((kauft AS kf
  INNER JOIN Kunden AS k ON k.[Kunden-Nummer] = kf.KNR)
  LEFT JOIN Ger_te AS g ON g.Art_nr = kf.GerätNr)
  LEFT JOIN Pflanzen AS p ON p.Pflanzen_nr = kf.PflanzenNr)
GROUP BY k.[Kunden-Nummer], k.Name, k.Vorname
ORDER BY 4 DESC;

-- G3.4: Wie oft wurden Bäume verkauft?
SELECT Count(*) AS anzahl_baeume
FROM kauft AS kf
INNER JOIN Pflanzen AS p ON p.Pflanzen_nr = kf.PflanzenNr
WHERE p.Bezeichnung Like "*Baum*";

-- G3.6: Gerät mit der höchsten Menge von Hans Huber (mit Lieferant)
SELECT gt.Bezeichnung AS geraet, l.Lief_name AS lieferant, Sum(kf.[Gerät-Menge]) AS menge
FROM (((kauft AS kf
  INNER JOIN Kunden AS k ON k.[Kunden-Nummer] = kf.KNR)
  INNER JOIN Ger_te AS gt ON gt.Art_nr = kf.GerätNr)
  INNER JOIN Lieferanten AS l ON l.Lief_nr = gt.Lief_nr)
WHERE k.Name = "Huber" AND k.Vorname = "Hans"
GROUP BY gt.Bezeichnung, l.Lief_name
ORDER BY Sum(kf.[Gerät-Menge]) DESC;

-- G3.7: Durchschnittlicher Pflanzenpreis
SELECT Round(Avg([pf-Preis]), 2) AS durchschnitt_pflanzenpreis FROM Pflanzen;

-- G3.8: Anzahl Kunden pro Ortschaft
SELECT Ort, Count(*) AS anzahl_kunden FROM Kunden GROUP BY Ort ORDER BY Ort;
