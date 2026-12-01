(* Tag 14 - Migros-Parkplatz - CODESYS (ST)
   B1 = Einfahrt (Taster), B2 = Ausfahrt (Taster)
   E1 = Ampel Rot (alle 10 Plaetze belegt), E2 = Ampel Gruen (freie Plaetze)
   Einfuegen: POU -> Programm -> Sprache ST, Inhalt einfuegen. *)
PROGRAM P_Migros
VAR
    B1      : BOOL;      (* Einfahrt-Taster (Lichtschranke) *)
    B2      : BOOL;      (* Ausfahrt-Taster (Lichtschranke) *)
    Reset   : BOOL;      (* Zaehler zuruecksetzen           *)
    E1      : BOOL;      (* Ampel Rot                       *)
    E2      : BOOL;      (* Ampel Gruen                     *)
    Zaehler : CTUD;      (* Vorwaerts-/Rueckwaerts-Zaehler  *)
END_VAR

Zaehler(CU := B1, CD := B2, RESET := Reset, LOAD := FALSE, PV := 10);

E1 := Zaehler.QU;          (* TRUE, wenn CV >= 10 *)
E2 := NOT Zaehler.QU;      (* Gruen, solange freie Plaetze da sind *)
END_PROGRAM
