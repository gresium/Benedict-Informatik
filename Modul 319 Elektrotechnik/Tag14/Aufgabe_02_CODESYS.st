(* Tag 14 - Aufgabe 2 - CODESYS (ST)
   Einfuegen: POU -> Programm -> Sprache ST, Inhalt einfuegen.
   A1 = (NOT E2 AND NOT E1) OR (E1 AND NOT E3) *)
PROGRAM P_Aufgabe2
VAR
    E1 : BOOL;   (* Schalter E1 *)
    E2 : BOOL;   (* Schalter E2 *)
    E3 : BOOL;   (* Schalter E3 *)
    A1 : BOOL;   (* Lampe A1    *)
END_VAR

A1 := (NOT E2 AND NOT E1) OR (E1 AND NOT E3);
END_PROGRAM
