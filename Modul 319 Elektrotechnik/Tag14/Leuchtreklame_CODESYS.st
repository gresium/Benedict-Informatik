(* Tag 14 - Leuchtreklame MUELLER - CODESYS (ST)
   Ablauf: Start -> Buchstaben 1..6 je 3 s einzeln -> alle an 10 s -> alle aus.
   Gesamtdauer: 6 * 3 s + 10 s = 28 s
   Einfuegen: POU -> Programm -> Sprache ST, Inhalt einfuegen. *)
PROGRAM P_Leuchtreklame
VAR
    Start      : BOOL;                 (* Startknopf            *)
    Aktiv      : BOOL;                 (* Durchlauf laeuft      *)
    Flanke     : R_TRIG;               (* Flanke am Startknopf  *)
    Uhr        : TON;                  (* Ablaufzeit            *)
    Buchstabe  : ARRAY[1..6] OF BOOL;  (* 1=M, 2=U, 3=L, 4=L, 5=E, 6=R *)
    i          : INT;
END_VAR

Flanke(CLK := Start);
IF Flanke.Q THEN
    Aktiv := TRUE;
END_IF;

(* Timer laeuft nur bei Aktiv; bei FALSE setzt sich ET auf 0 zurueck *)
Uhr(IN := Aktiv, PT := T#30S);

FOR i := 1 TO 6 DO
    Buchstabe[i] := FALSE;
END_FOR;

IF Aktiv THEN
    IF    Uhr.ET < T#3S  THEN Buchstabe[1] := TRUE;   (*  0- 3 s : M *)
    ELSIF Uhr.ET < T#6S  THEN Buchstabe[2] := TRUE;   (*  3- 6 s : U *)
    ELSIF Uhr.ET < T#9S  THEN Buchstabe[3] := TRUE;   (*  6- 9 s : L *)
    ELSIF Uhr.ET < T#12S THEN Buchstabe[4] := TRUE;   (*  9-12 s : L *)
    ELSIF Uhr.ET < T#15S THEN Buchstabe[5] := TRUE;   (* 12-15 s : E *)
    ELSIF Uhr.ET < T#18S THEN Buchstabe[6] := TRUE;   (* 15-18 s : R *)
    ELSIF Uhr.ET < T#28S THEN                         (* 18-28 s : alle an *)
        FOR i := 1 TO 6 DO
            Buchstabe[i] := TRUE;
        END_FOR;
    ELSE
        Aktiv := FALSE;                               (* nach 28 s: alle aus, bereit *)
    END_IF;
END_IF;
END_PROGRAM
