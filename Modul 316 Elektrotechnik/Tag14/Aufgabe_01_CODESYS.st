(* Tag 14 - Aufgabe 1 - CODESYS (ST)
   Einfuegen: POU -> Programm -> Sprache ST, Inhalt einfuegen.
   A1 = (NOT E3 AND NOT E2 AND E1) OR (E2 AND NOT E4) OR (E4 AND NOT E1 AND E3) *)
PROGRAM P_Aufgabe1
VAR
    E1 : BOOL;   (* Schalter E1 *)
    E2 : BOOL;   (* Schalter E2 *)
    E3 : BOOL;   (* Schalter E3 *)
    E4 : BOOL;   (* Schalter E4 *)
    A1 : BOOL;   (* Lampe A1    *)
END_VAR

A1 := (NOT E3 AND NOT E2 AND E1)
   OR (E2 AND NOT E4)
   OR (E4 AND NOT E1 AND E3);
END_PROGRAM
