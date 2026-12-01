-- Kapitel 9: Abfragen zu den Fallbeispielen Tabellenimport (Auftrag04) und Garten
-- Getestet mit SQLite. Die Excel-Daten sind als Tabellen geladen. Datumswerte sind Excel-Seriennummern.

-- ===== Fallbeispiel Tabellenimport (Auftrag04) =====

-- A1: Umsatz der Kunden im Jahr 1998 (Umsatz = VK * Menge)
SELECT k.Ku_Name, ROUND(SUM(a.VK * b.MENGE), 2) AS Umsatz
FROM Bestellzeile b
JOIN Auftrag au ON au.Auf_NR = b.AUF_NR
JOIN Artikel a  ON a.ART_NR = b.ART_NR
JOIN Kunde k    ON k.Ku_NR = au.Ku_NR
WHERE strftime('%Y', (au.Auf_Dat - 25569) * 86400, 'unixepoch') = '1998'
GROUP BY k.Ku_Name
ORDER BY k.Ku_Name;

-- A2: Anzahl Aufträge pro Kunde (Aufgabe: nur Kunden mit mehr als 10 Aufträgen)
SELECT k.Ku_Name, COUNT(*) AS anzahl_auftraege
FROM Auftrag au
JOIN Kunde k ON k.Ku_NR = au.Ku_NR
GROUP BY k.Ku_NR, k.Ku_Name
HAVING COUNT(*) > 10;
-- Hinweis: Mit dieser Bedingung bleibt die Ausgabe leer. Die Musterlösung nutzt >= 3 (17 Kunden).

-- A3: Anzahl Artikel pro Artikelart und Verkaufswert (Summe der VK-Preise je Artikel)
SELECT Artikelart, ROUND(SUM(VK), 2) AS verkaufswert, COUNT(*) AS anzahl_artikel
FROM Artikel
GROUP BY Artikelart
ORDER BY Artikelart;

-- ===== Fallbeispiel Garten =====

-- G3.1: Anzahl Geräte pro Lieferant
SELECT l.Lief_name AS lieferant, COUNT(*) AS anzahl_geraete
FROM Ger_te g
JOIN Lieferanten l ON l.Lief_nr = g.Lief_nr
GROUP BY l.Lief_name
ORDER BY lieferant;

-- G3.2: Jahresumsatz je Kunde (Geräte-Menge * Gerätepreis + Pflanzen-Menge * Pflanzenpreis)
--       nach Kundennummer gruppiert, damit zwei Kunden mit gleichem Namen getrennt bleiben
SELECT k."Kunden-Nummer", k.Name, k.Vorname,
       ROUND(SUM(COALESCE(kf."Gerät-Menge",0) * COALESCE(g."g-Preis",0)
               + COALESCE(kf."PF-Menge",0)  * COALESCE(p."pf-Preis",0)), 2) AS umsatz
FROM kauft kf
JOIN Kunden k ON k."Kunden-Nummer" = kf.KNR
LEFT JOIN Ger_te g    ON g.Art_nr = kf.GerätNr
LEFT JOIN Pflanzen p  ON p.Pflanzen_nr = kf.PflanzenNr
GROUP BY k."Kunden-Nummer", k.Name, k.Vorname
ORDER BY umsatz DESC;

-- G3.2 (Teil 2): Anzahl Kunden mit Jahresumsatz über 15'000
SELECT COUNT(*) AS kunden_ueber_15000
FROM (
  SELECT kf.KNR,
         SUM(COALESCE(kf."Gerät-Menge",0) * COALESCE(g."g-Preis",0)
           + COALESCE(kf."PF-Menge",0)  * COALESCE(p."pf-Preis",0)) AS umsatz
  FROM kauft kf
  LEFT JOIN Ger_te g   ON g.Art_nr = kf.GerätNr
  LEFT JOIN Pflanzen p ON p.Pflanzen_nr = kf.PflanzenNr
  GROUP BY kf.KNR
  HAVING umsatz > 15000
);

-- G3.3: Gewinn je Gerät ist in den Daten nicht enthalten (kein Einkaufspreis). Nicht lösbar mit diesen Tabellen.

-- G3.4: Wie oft wurden Bäume verkauft (Bezeichnung enthält „Baum“)?
SELECT COUNT(*) AS anzahl_baeume
FROM kauft kf
JOIN Pflanzen p ON p.Pflanzen_nr = kf.PflanzenNr
WHERE p.Bezeichnung LIKE '%Baum%';

-- G3.5: Umsatz des Kunden, der eine Schere und den Ficus Benjamin gekauft hat
SELECT k.Vorname, k.Name,
       ROUND(SUM(COALESCE(kf."Gerät-Menge",0) * COALESCE(g."g-Preis",0)
               + COALESCE(kf."PF-Menge",0)  * COALESCE(p."pf-Preis",0)), 2) AS umsatz
FROM kauft kf
JOIN Kunden k ON k."Kunden-Nummer" = kf.KNR
LEFT JOIN Ger_te g   ON g.Art_nr = kf.GerätNr
LEFT JOIN Pflanzen p ON p.Pflanzen_nr = kf.PflanzenNr
WHERE kf.KNR IN (SELECT kf2.KNR FROM kauft kf2 JOIN Ger_te g2 ON g2.Art_nr = kf2.GerätNr WHERE g2.Bezeichnung LIKE '%Schere%')
  AND kf.KNR IN (SELECT kf3.KNR FROM kauft kf3 JOIN Pflanzen p3 ON p3.Pflanzen_nr = kf3.PflanzenNr WHERE p3.Bezeichnung = 'Ficus Benjamin')
GROUP BY k."Kunden-Nummer", k.Vorname, k.Name;

-- G3.6: Von welchem Gerät hat Hans Huber am meisten gekauft (mit Lieferant)?
SELECT gt.Bezeichnung AS geraet, l.Lief_name AS lieferant, SUM(kf."Gerät-Menge") AS menge
FROM kauft kf
JOIN Kunden k ON k."Kunden-Nummer" = kf.KNR
JOIN Ger_te gt ON gt.Art_nr = kf.GerätNr
JOIN Lieferanten l ON l.Lief_nr = gt.Lief_nr
WHERE k.Name = 'Huber' AND k.Vorname = 'Hans'
GROUP BY gt.Bezeichnung, l.Lief_name
ORDER BY menge DESC;

-- G3.7: Durchschnittlicher Pflanzenpreis
SELECT ROUND(AVG("pf-Preis"), 2) AS durchschnitt_pflanzenpreis FROM Pflanzen;

-- G3.8: Anzahl Kunden pro Ortschaft
SELECT Ort, COUNT(*) AS anzahl_kunden FROM Kunden GROUP BY Ort ORDER BY Ort;
