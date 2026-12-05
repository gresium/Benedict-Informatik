(* Erstellt mit KI-Hilfe (Claude Haiku 5.5). Nicht von der Verfasserin selbst gelöst. *)
(* ==========================================================
   Übungen mit Logiktabellen (Grundbausteine) - Lösungen
   Jedes PROGRAM entspricht einer Aufgabe.
   Hinweis Aufgabe 4: Die Verschaltung ist im Bild nicht ganz eindeutig.
   Hier gelesen als: Z1 = E1 AND E2, Z2 = Z1 OR E3 OR E4, A = Z2 AND E5.
   ========================================================== *)


(* Aufgabe 1: Masse am zweiten OR entspricht FALSE, also Z2 = Z1 *)
PROGRAM P_Log_Aufgabe1
VAR
    E1, E2, E3 : BOOL;
    Z1, Z2, A  : BOOL;
END_VAR

Z1 := E1 OR E2;
Z2 := Z1 OR FALSE;      (* Masse = 0 *)
A  := Z2 OR E3;         (* = E1 OR E2 OR E3 *)


(* Aufgabe 2: zwei OR-Gatter, dann AND *)
PROGRAM P_Log_Aufgabe2
VAR
    E1, E2, E3, E4 : BOOL;
    Z1, Z2, A      : BOOL;
END_VAR

Z1 := E1 OR E2;
Z2 := E3 OR E4;
A  := Z1 AND Z2;        (* = (E1 OR E2) AND (E3 OR E4) *)


(* Aufgabe 3: AND, dann OR mit E3 *)
PROGRAM P_Log_Aufgabe3
VAR
    E1, E2, E3 : BOOL;
    Z1, A      : BOOL;
END_VAR

Z1 := E1 AND E2;
A  := Z1 OR E3;         (* = (E1 AND E2) OR E3 *)


(* Aufgabe 4: AND, dann OR, dann AND *)
PROGRAM P_Log_Aufgabe4
VAR
    E1, E2, E3, E4, E5 : BOOL;
    Z1, Z2, A          : BOOL;
END_VAR

Z1 := E1 AND E2;
Z2 := Z1 OR E3 OR E4;
A  := Z2 AND E5;        (* = ((E1 AND E2) OR E3 OR E4) AND E5 *)
