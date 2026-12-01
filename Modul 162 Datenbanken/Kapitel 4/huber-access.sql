-- Fallbeispiel Huber GmbH: Access-SQL (DDL)
-- Ausführen: Access > Erstellen > Abfrageentwurf > Schliessen > SQL-Ansicht, Code einfügen, Ausführen.
-- Hinweis: Ungetestet, da hier kein Access verfügbar ist. Wenn eine Zeile fehlschlägt, die Tabelle
-- im Entwurf anlegen (siehe Anleitung in kapitel-huber.md).
-- "Name" ist in Access ein reserviertes Wort und wird deshalb in eckige Klammern gesetzt.

CREATE TABLE Lieferant (
    LNr        LONG NOT NULL,
    LiefName   TEXT(50) NOT NULL,
    Adresse    TEXT(100),
    PLZ        TEXT(4),
    Ort        TEXT(50),
    CONSTRAINT pk_lieferant PRIMARY KEY (LNr)
);

CREATE TABLE Mitarbeiter (
    MNr        LONG NOT NULL,
    [Name]     TEXT(50) NOT NULL,
    Lohn       CURRENCY,
    CONSTRAINT pk_mitarbeiter PRIMARY KEY (MNr)
);

CREATE TABLE Auftrag (
    AufNr      LONG NOT NULL,
    Datum      LONG,
    Kunde      TEXT(100),
    CONSTRAINT pk_auftrag PRIMARY KEY (AufNr)
);

CREATE TABLE Artikel (
    ArtNr        LONG NOT NULL,
    Bezeichnung  TEXT(100) NOT NULL,
    VK_Preis     CURRENCY,
    LNr          LONG NOT NULL,
    CONSTRAINT pk_artikel PRIMARY KEY (ArtNr),
    CONSTRAINT fk_artikel_lieferant FOREIGN KEY (LNr) REFERENCES Lieferant (LNr)
);

CREATE TABLE enthaelt (
    AufNr      LONG NOT NULL,
    ArtNr      LONG NOT NULL,
    Menge      DOUBLE,
    CONSTRAINT pk_enthaelt PRIMARY KEY (AufNr, ArtNr),
    CONSTRAINT fk_enthaelt_auftrag FOREIGN KEY (AufNr) REFERENCES Auftrag (AufNr),
    CONSTRAINT fk_enthaelt_artikel FOREIGN KEY (ArtNr) REFERENCES Artikel (ArtNr)
);

CREATE TABLE bearbeitet (
    MNr            LONG NOT NULL,
    AufNr          LONG NOT NULL,
    Anfang_Datum   DATETIME,
    End_Datum      DATETIME,
    CONSTRAINT pk_bearbeitet PRIMARY KEY (MNr, AufNr),
    CONSTRAINT fk_bearbeitet_mitarbeiter FOREIGN KEY (MNr) REFERENCES Mitarbeiter (MNr),
    CONSTRAINT fk_bearbeitet_auftrag FOREIGN KEY (AufNr) REFERENCES Auftrag (AufNr)
);

-- Beispieldaten
INSERT INTO Lieferant (LNr, LiefName, Adresse, PLZ, Ort) VALUES (15, 'Rotronic', 'Bassersdorferstrasse 325', '8302', 'Kloten');
INSERT INTO Mitarbeiter (MNr, [Name], Lohn) VALUES (100, 'Hans Bertelsmann', 6430.50);
INSERT INTO Auftrag (AufNr, Datum, Kunde) VALUES (315, 1998, 'Müller AG, Lenzburg');
INSERT INTO Artikel (ArtNr, Bezeichnung, VK_Preis, LNr) VALUES (20, 'Draht, 4.5 mm', 5.20, 15);
INSERT INTO enthaelt (AufNr, ArtNr, Menge) VALUES (315, 20, 1256.325);
INSERT INTO bearbeitet (MNr, AufNr, Anfang_Datum, End_Datum) VALUES (100, 315, #5/6/1999#, #6/10/1999#);
