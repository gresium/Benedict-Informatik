-- Kapitel 2: Lohnübersicht nach Abteilung (fiktive Daten)
-- Getestet mit SQLite: sqlite3 lohn.db < lohn.sql
-- Tippfehler aus der Quelle bereinigt: Peler->Peter, lvlartin->Martin, Eberriard->Eberhard
-- Klein Dietrich: Kinderanzahl "D" -> 0

DROP TABLE IF EXISTS mitarbeiter;

CREATE TABLE mitarbeiter (
    id             INTEGER PRIMARY KEY,
    name           VARCHAR(50) NOT NULL,
    vorname        VARCHAR(50) NOT NULL,
    abt            CHAR(2) NOT NULL,
    gehalt         DECIMAL(10,2) NOT NULL,
    famstand       VARCHAR(20) NOT NULL,
    kinder         INTEGER NOT NULL DEFAULT 0,
    kinderzulage   DECIMAL(10,2) NOT NULL DEFAULT 0
);

INSERT INTO mitarbeiter (id, name, vorname, abt, gehalt, famstand, kinder, kinderzulage) VALUES
    (1,  'Klein',     'Peter',   'AV', 4550,    'ledig',       1, 180),
    (2,  'Pfaff',     'Karl',    'AV', 4250,    'verheiratet', 1, 180),
    (3,  'Weber',     'Eberhard','AV', 3428,    'ledig',       0, 0),
    (4,  'Hark',      'Stefan',  'BH', 6215,    'verheiratet', 2, 360),
    (5,  'Binsen',    'Hans',    'BH', 3842.45, 'ledig',       0, 0),
    (6,  'Meier',     'Heinz',   'BH', 3550,    'ledig',       0, 0),
    (7,  'Schulz',    'Martin',  'BH', 3432,    'ledig',       0, 0),
    (8,  'Nink',      'Stefan',  'BH', 2921.84, 'ledig',       1, 180),
    (9,  'Weisslich', 'Holger',  'DP', 3812,    'ledig',       0, 0),
    (10, 'Muscheid',  'Eberhard','DP', 3500,    'verheiratet', 3, 540),
    (11, 'Heineke',   'Michael', 'DV', 3560,    'verheiratet', 0, 0),
    (12, 'Braatz',    'Matthias','EK', 5833,    'verheiratet', 2, 360),
    (13, 'Braun',     'Thomas',  'EK', 4188.22, 'geschieden',  1, 180),
    (14, 'Klein',     'Dietrich','EK', 3923,    'ledig',       0, 0),
    (15, 'Muster',    'Gerhard', 'EK', 3856.55, 'geschieden',  0, 0),
    (16, 'Schreiber', 'Philip',  'EK', 2731,    'verheiratet', 0, 0),
    (17, 'Trautner',  'Karl',    'LA', 4320,    'verheiratet', 2, 360),
    (18, 'Hansen',    'Gregor',  'LA', 4280,    'ledig',       0, 0),
    (19, 'Atzinger',  'Dietrich','LA', 3800,    'ledig',       0, 0),
    (20, 'Thomann',   'Bert',    'VK', 2690.50, 'verheiratet', 1, 180),
    (21, 'Saftig',    'Herrmann','VK', 3950,    'geschieden',  0, 0),
    (22, 'Kuntz',     'Stefan',  'VK', 3854.21, 'verwitwet',   3, 540),
    (23, 'Konrad',    'Friedrich','VK', 3820,   'verheiratet', 1, 180),
    (24, 'Seeler',    'Gerhard', 'VK', 3645.94, 'verheiratet', 2, 360),
    (25, 'Gründel',   'Georg',   'VK', 3248.44, 'ledig',       0, 0);

-- Abfrage 1: Gesamtlohnsumme (Gehalt) und Summe der Kinderzulagen
SELECT SUM(gehalt) AS gehaltssumme,
       SUM(kinderzulage) AS kinderzulagen,
       SUM(gehalt + kinderzulage) AS gesamt_inkl_zulage
FROM mitarbeiter;

-- Abfrage 2: Lohnsumme pro Abteilung
SELECT abt,
       COUNT(*) AS anzahl,
       SUM(gehalt) AS gehaltssumme,
       SUM(kinderzulage) AS kinderzulagen,
       SUM(gehalt + kinderzulage) AS summe_inkl_zulage
FROM mitarbeiter
GROUP BY abt
ORDER BY abt;

-- Abfrage 3: Anteil jeder Abteilung an der Gesamtlohnsumme (in Prozent)
SELECT abt,
       ROUND(100.0 * SUM(gehalt) / (SELECT SUM(gehalt) FROM mitarbeiter), 2) AS anteil_prozent
FROM mitarbeiter
GROUP BY abt
ORDER BY anteil_prozent DESC;

-- Abfrage 4 (Fehlerfinder): Kinderzulage mit der Anzahl Kinder multiplizieren
-- ist FALSCH, wenn kinderzulage bereits der Gesamtbetrag ist (z. B. 540 bei 3 Kindern).
-- Diese Abfrage zeigt den typischen Fehler:
SELECT name, vorname, kinder, kinderzulage,
       gehalt + kinderzulage * kinder AS falsch_berechnet,
       gehalt + kinderzulage          AS richtig_berechnet
FROM mitarbeiter
WHERE kinder > 1;
