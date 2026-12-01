-- Kapitel 1: Adressverwaltung (fiktive Daten)
-- Getestet mit SQLite: sqlite3 adressen.db < adressen.sql

DROP TABLE IF EXISTS adressen;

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

INSERT INTO adressen (satz, code, anrede, name, vorname, strasse, plz, ort, lohn) VALUES
    (1, 'W', 'Frau', 'Meier',        'Doris',  'Bahnhofstrasse', '3000', 'Bern',      3215),
    (2, 'M', 'Herrn', 'Huber',       'Felix',  'Florastrasse',   '9000', 'St.Gallen', 5430),
    (3, 'M', 'Herrn', 'Meier',       'Hans',   'Rübenweg',       '3500', 'Langnau',   5740),
    (4, 'W', 'Frau',  'Hugentobler', 'Rita',   'Kanalstrasse',   '8050', 'Zürich',    2890),
    (5, 'W', 'Frau',  'Krähenbühl',  'Maria',  'Wildisbach',     '3000', 'Bern',      4620),
    (6, 'M', 'Herrn', 'Hauer',       'Moritz', 'Baumallee',      '4000', 'Basel',     6385);

-- Abfrage 1: Personen in Bern, alphabetisch
SELECT name, vorname, ort
FROM adressen
WHERE ort = 'Bern'
ORDER BY name;

-- Abfrage 2: Durchschnittlicher Lohn
SELECT AVG(lohn) AS durchschnittslohn
FROM adressen;

-- Abfrage 3: Anzahl Personen pro Ort
SELECT ort, COUNT(*) AS anzahl
FROM adressen
GROUP BY ort
ORDER BY anzahl DESC, ort;
