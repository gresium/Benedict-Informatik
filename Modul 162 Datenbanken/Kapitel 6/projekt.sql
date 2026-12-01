-- Übung Nr. 1 (Projekt): Access-SQL (DDL), passend zur Projekt.accdb
-- Ausführen: Access > Erstellen > Abfrageentwurf > SQL-Ansicht, Code einfügen, Ausführen.
-- Ungetestet, da hier kein Access verfügbar ist. Bei Fehlern die Tabellen im Entwurf anlegen.
-- Hinweis: Access nennt den Autowert-Datentyp COUNTER.

CREATE TABLE Abteilung (
    ABT_Nr    COUNTER NOT NULL,
    ABT_Name  TEXT(25) NOT NULL,
    CONSTRAINT pk_abteilung PRIMARY KEY (ABT_Nr)
);

CREATE TABLE Mitarbeiter (
    MNR       COUNTER NOT NULL,
    ABT_Nr    LONG,
    Nachname  TEXT(25) NOT NULL,
    Vorname   TEXT(25),
    CONSTRAINT pk_mitarbeiter PRIMARY KEY (MNR),
    CONSTRAINT fk_mitarbeiter_abteilung FOREIGN KEY (ABT_Nr) REFERENCES Abteilung (ABT_Nr)
);

CREATE TABLE Projekt (
    PROJ_Nr    COUNTER NOT NULL,
    PROJ_Name  TEXT(25) NOT NULL,
    CONSTRAINT pk_projekt PRIMARY KEY (PROJ_Nr)
);

CREATE TABLE [Mitarbeiter-Projekt] (
    MNR        LONG NOT NULL,
    PROJ_Nr    LONG NOT NULL,
    PROJ_Zeit  SINGLE,
    CONSTRAINT pk_mitarbeiter_projekt PRIMARY KEY (MNR, PROJ_Nr),
    CONSTRAINT fk_mp_mitarbeiter FOREIGN KEY (MNR) REFERENCES Mitarbeiter (MNR),
    CONSTRAINT fk_mp_projekt FOREIGN KEY (PROJ_Nr) REFERENCES Projekt (PROJ_Nr)
);

-- Beispieldaten (entsprechen der Projekt.accdb)
INSERT INTO Abteilung (ABT_Name) VALUES ('Programmierung');
INSERT INTO Abteilung (ABT_Name) VALUES ('Entwicklung');
INSERT INTO Abteilung (ABT_Name) VALUES ('Modellierung');
INSERT INTO Projekt (PROJ_Name) VALUES ('AA-10');
INSERT INTO Projekt (PROJ_Name) VALUES ('DB');
INSERT INTO Projekt (PROJ_Name) VALUES ('Banking');
