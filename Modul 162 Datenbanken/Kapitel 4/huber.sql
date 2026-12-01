-- Fallbeispiel Huber GmbH (SQL-Variante, getestet mit SQLite)
-- Start: sqlite3 huber.db < huber.sql
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS bearbeitet;
DROP TABLE IF EXISTS enthaelt;
DROP TABLE IF EXISTS artikel;
DROP TABLE IF EXISTS auftrag;
DROP TABLE IF EXISTS mitarbeiter;
DROP TABLE IF EXISTS lieferant;

CREATE TABLE lieferant (
    lnr        INTEGER PRIMARY KEY,
    liefname   VARCHAR(50) NOT NULL,
    adresse    VARCHAR(100),
    plz        CHAR(4),
    ort        VARCHAR(50)
);

CREATE TABLE mitarbeiter (
    mnr        INTEGER PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    lohn       DECIMAL(10,2)
);

CREATE TABLE auftrag (
    aufnr      INTEGER PRIMARY KEY,
    datum      INTEGER,               -- In der Vorlage nur das Jahr (1998). Richtig wäre DATE.
    kunde      VARCHAR(100)           -- Vorlage: "Müller AG, Lenzburg". Besser in Kunde und Ort aufteilen.
);

CREATE TABLE artikel (
    artnr      INTEGER PRIMARY KEY,
    bezeichnung VARCHAR(100) NOT NULL,
    vk_preis   DECIMAL(10,2),
    lnr        INTEGER NOT NULL,
    FOREIGN KEY (lnr) REFERENCES lieferant (lnr)
);

-- Beziehung: Auftrag enthält Artikel (m:n), Schlüssel = Kombination
CREATE TABLE enthaelt (
    aufnr      INTEGER NOT NULL,
    artnr      INTEGER NOT NULL,
    menge      DECIMAL(10,3),
    PRIMARY KEY (aufnr, artnr),
    FOREIGN KEY (aufnr) REFERENCES auftrag (aufnr),
    FOREIGN KEY (artnr) REFERENCES artikel (artnr)
);

-- Beziehung: Mitarbeiter bearbeitet Auftrag (m:n)
CREATE TABLE bearbeitet (
    mnr            INTEGER NOT NULL,
    aufnr          INTEGER NOT NULL,
    anfang_datum   DATE,
    end_datum      DATE,
    PRIMARY KEY (mnr, aufnr),
    FOREIGN KEY (mnr) REFERENCES mitarbeiter (mnr),
    FOREIGN KEY (aufnr) REFERENCES auftrag (aufnr)
);

INSERT INTO lieferant VALUES (15, 'Rotronic', 'Bassersdorferstrasse 325', '8302', 'Kloten');
INSERT INTO mitarbeiter VALUES (100, 'Hans Bertelsmann', 6430.50);
INSERT INTO auftrag VALUES (315, 1998, 'Müller AG, Lenzburg');
INSERT INTO artikel VALUES (20, 'Draht, 4.5 mm', 5.20, 15);
INSERT INTO enthaelt VALUES (315, 20, 1256.325);
INSERT INTO bearbeitet VALUES (100, 315, '1999-05-06', '1999-06-10');

-- Kontrollabfragen
-- 1. Welcher Mitarbeiter hat welchen Auftrag bearbeitet?
SELECT m.name, b.aufnr, b.anfang_datum, b.end_datum
FROM bearbeitet b
JOIN mitarbeiter m ON m.mnr = b.mnr;

-- 2. Welche Artikel stehen in welchem Auftrag, und von welchem Lieferanten kommen sie?
SELECT e.aufnr, a.bezeichnung, e.menge, l.liefname
FROM enthaelt e
JOIN artikel a   ON a.artnr = e.artnr
JOIN lieferant l ON l.lnr   = a.lnr;

-- 3. Gesamtwert eines Auftrags (Menge * VK-Preis)
SELECT e.aufnr, ROUND(SUM(e.menge * a.vk_preis), 2) AS auftragswert
FROM enthaelt e
JOIN artikel a ON a.artnr = e.artnr
GROUP BY e.aufnr;
