PRAGMA foreign_keys = ON;
CREATE TABLE kunden (ku_nr INTEGER PRIMARY KEY, name TEXT, vorname TEXT, plz TEXT);
CREATE TABLE auftrag (auf_nr INTEGER PRIMARY KEY, ku_nr INTEGER NOT NULL REFERENCES kunden(ku_nr), r_betrag NUMERIC);
INSERT INTO kunden VALUES (1,'Meier','Peter','3000'),(2,'Huber','Anna','8000');
INSERT INTO auftrag VALUES (10,1,2500),(11,1,3400),(12,2,7800);
SELECT k.name, a.auf_nr FROM kunden AS k INNER JOIN auftrag AS a ON a.ku_nr = k.ku_nr ORDER BY a.auf_nr;
SELECT plz, SUM(r_betrag) AS summe FROM kunden k JOIN auftrag a ON a.ku_nr = k.ku_nr GROUP BY plz;
SELECT COUNT(*) FROM auftrag WHERE r_betrag BETWEEN 3400 AND 7800;
SELECT name FROM kunden WHERE name LIKE 'Me%';
