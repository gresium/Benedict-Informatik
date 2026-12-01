(* Erstellt mit KI-Hilfe (Claude Haiku 5.5). Nicht von der Verfasserin selbst gelöst. *)
(* Tag 10 - Logikbausteine - Loesungen in CODESYS (ST)
   Einfuegen: POU -> Programm -> Sprache ST, je Block einzeln einfuegen.
   Die Logik ist gegenzupruefen (LogicSim oder CODESYS-Simulation). *)


(* ---------------------------------------------------------------------------
   Innenraumlicht, Uebung 1
   Licht an, wenn eine von 4 Tueren oder die Heckklappe offen ist.
   Nur Bausteine mit 2 Eingaengen: Kette aus 4 ODER-Gattern.
   --------------------------------------------------------------------------- *)
PROGRAM P_Innenraumlicht
VAR
    T1, T2, T3, T4 : BOOL;   (* Tuer 1 bis 4 offen   *)
    HK             : BOOL;   (* Heckklappe offen      *)
    Oder1, Oder2, Oder3 : BOOL;
    Licht          : BOOL;
END_VAR

Oder1 := T1 OR T2;
Oder2 := Oder1 OR T3;
Oder3 := Oder2 OR T4;
Licht := Oder3 OR HK;
END_PROGRAM


(* ---------------------------------------------------------------------------
   Innenraumlicht, Uebung 2: Konstante Eingaenge
   UND mit 1: folgt dem Signal. UND mit 0: immer 0.
   ODER mit 0: folgt dem Signal. ODER mit 1: immer 1.
   --------------------------------------------------------------------------- *)
PROGRAM P_Konstante
VAR
    Signal   : BOOL;   (* Schalter am zweiten Eingang *)
    UndMit1  : BOOL;
    UndMit0  : BOOL;
    OderMit0 : BOOL;
    OderMit1 : BOOL;
END_VAR

UndMit1  := TRUE AND Signal;     (* = Signal   *)
UndMit0  := FALSE AND Signal;    (* = immer 0  *)
OderMit0 := FALSE OR Signal;     (* = Signal   *)
OderMit1 := TRUE OR Signal;      (* = immer 1  *)
END_PROGRAM


(* ---------------------------------------------------------------------------
   Spritzgussmaschine, Aufgabe 1
   Ventil Q1 offen nur, wenn alle vier Bedingungen erfuellt sind.
   --------------------------------------------------------------------------- *)
PROGRAM P_Spritzguss
VAR
    FormGeschlossen : BOOL;
    DruckAufgebaut  : BOOL;
    Schutzgitter    : BOOL;   (* unten *)
    Temperatur      : BOOL;   (* Presstemperatur erreicht *)
    Q1              : BOOL;
END_VAR

Q1 := FormGeschlossen AND DruckAufgebaut AND Schutzgitter AND Temperatur;
END_PROGRAM


(* ---------------------------------------------------------------------------
   Genau einer von drei Tastern gedrueckt, Aufgabe 3
   Ein XOR mit 3 Eingaengen waere auch bei 3 Tastern wahr, deshalb hier explizit.
   --------------------------------------------------------------------------- *)
PROGRAM P_GenauEiner
VAR
    A, B, C : BOOL;   (* Taster 1 bis 3 *)
    E1      : BOOL;   (* Leuchte        *)
END_VAR

E1 := (A AND NOT B AND NOT C)
   OR (NOT A AND B AND NOT C)
   OR (NOT A AND NOT B AND C);
END_PROGRAM


(* ---------------------------------------------------------------------------
   7-Segment-Anzeige: Ziffer 0 bis 9 auf die Segmente a bis g
   --------------------------------------------------------------------------- *)
PROGRAM P_7Segment
VAR
    Ziffer : INT;                       (* 0 bis 9 *)
    a, b, c, d, e, f, g : BOOL;         (* Segmente *)
END_VAR

(* Alle Segmente zuerst aus *)
a := FALSE; b := FALSE; c := FALSE; d := FALSE;
e := FALSE; f := FALSE; g := FALSE;

CASE Ziffer OF
    0: a := TRUE; b := TRUE; c := TRUE; d := TRUE; e := TRUE; f := TRUE;
    1: b := TRUE; c := TRUE;
    2: a := TRUE; b := TRUE; d := TRUE; e := TRUE; g := TRUE;
    3: a := TRUE; b := TRUE; c := TRUE; d := TRUE; g := TRUE;
    4: b := TRUE; c := TRUE; f := TRUE; g := TRUE;
    5: a := TRUE; c := TRUE; d := TRUE; f := TRUE; g := TRUE;
    6: a := TRUE; c := TRUE; d := TRUE; e := TRUE; f := TRUE; g := TRUE;
    7: a := TRUE; b := TRUE; c := TRUE;
    8: a := TRUE; b := TRUE; c := TRUE; d := TRUE; e := TRUE; f := TRUE; g := TRUE;
    9: a := TRUE; b := TRUE; c := TRUE; d := TRUE; f := TRUE; g := TRUE;
END_CASE;
END_PROGRAM


(* ---------------------------------------------------------------------------
   SBB-Tuersteuerung: Ministeuerung mit zwei Tastern fuer den Lokfuehrer
   T1 = Oeffnen, T2 = Schliessen.
   Speicher wie RS-Kippglied: Oeffnen setzt, Schliessen setzt zurueck.
   Hinweis: Wenn beide Taster gleichzeitig gedrueckt sind, gewinnt hier Oeffnen.
   --------------------------------------------------------------------------- *)
PROGRAM P_SBB_Tuer
VAR
    T1_Oeffnen   : BOOL;
    T2_Schliessen: BOOL;
    TuerOffen    : BOOL;   (* Speicher *)
END_VAR

TuerOffen := T1_Oeffnen OR (TuerOffen AND NOT T2_Schliessen);
END_PROGRAM
