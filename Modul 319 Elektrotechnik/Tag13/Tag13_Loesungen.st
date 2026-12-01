(* Erstellt mit KI-Hilfe (Claude Haiku 5.5). Nicht von der Verfasserin selbst gelöst. *)
(* ==========================================================
   Tag 13 - Lösungen CODESYS (Structured Text)
   Jedes PROGRAM ist eine eigene Aufgabe.
   ========================================================== *)


(* ----------------------------------------------------------
   Treppenlichtsteuerung (TP + TOF + Retrigger)
   Ablauf: Taster -> TP (1 s Impuls) -> TOF (2 s Ausschaltverzögerung)
   Retrigger: Ein neuer Tastendruck während der TOF-Zeit startet
   den Timer neu, weil TOF.IN wieder TRUE wird.
   Hinweis: Während des 1-s-Impulses wird ein Druck nicht neu
   gezählt (TP ist nicht retriggerbar). Der Impuls läuft voll durch.
   ---------------------------------------------------------- *)
PROGRAM P_Treppenlicht
VAR
    S1, S2, S3 : BOOL;            (* Taster, z. B. aus Visualisierung *)
    E1, E2, E3 : BOOL;            (* Lampen *)
    Trig       : R_TRIG;          (* Flankenerkennung: jeder Tastendruck *)
    Impuls     : BOOL;
    TP_Imp     : TP;              (* Impulsdauer 1 s *)
    TOF_Aus    : TOF;             (* Ausschaltverzögerung 2 s *)
END_VAR

Trig(CLK := S1 OR S2 OR S3);
Impuls := Trig.Q;

TP_Imp(IN := Impuls, PT := T#1S);
TOF_Aus(IN := TP_Imp.Q, PT := T#2S);

E1 := TOF_Aus.Q;
E2 := TOF_Aus.Q;
E3 := TOF_Aus.Q;


(* ----------------------------------------------------------
   Teil 1 - Aufgabe 1: Garagentor
   Nur eine Lampe darf leuchten. Beide Taster gleichzeitig -> keine.
   ---------------------------------------------------------- *)
PROGRAM P_Garagentor
VAR
    AUF, ZU                       : BOOL;
    Lampe_Offen, Lampe_Geschlossen : BOOL;
END_VAR

Lampe_Offen       := AUF AND NOT ZU;
Lampe_Geschlossen := ZU AND NOT AUF;


(* ----------------------------------------------------------
   Teil 1 - Aufgabe 2: Sicherheitsschaltung mit NOT
   Maschine läuft nur, wenn Start gedrückt UND Not-Aus NICHT gedrückt.
   ---------------------------------------------------------- *)
PROGRAM P_Sicherheit
VAR
    Start, NotAus : BOOL;         (* NotAus = TRUE, wenn gedrückt *)
    Maschine      : BOOL;
END_VAR

Maschine := Start AND NOT NotAus;


(* ----------------------------------------------------------
   Teil 1 - Aufgabe 3: Zwei Wege, eine Lampe (OR)
   ---------------------------------------------------------- *)
PROGRAM P_ZweiWege
VAR
    Schalter1, Schalter2 : BOOL;
    Lampe                : BOOL;
END_VAR

Lampe := Schalter1 OR Schalter2;


(* ----------------------------------------------------------
   Teil 1 - Aufgabe 4: Treppenhaus mit 3 Schaltern
   Jeder Schalter kann die Lampe ein- und ausschalten.
   Das ist eine Ungleichheits-Logik (ungerade Anzahl TRUE = Lampe an).
   Explizit geschrieben, weil es keine einfache XOR-Kette ist.
   ---------------------------------------------------------- *)
PROGRAM P_Treppenhaus
VAR
    EG, Stock1, Stock2 : BOOL;
    Lampe              : BOOL;
END_VAR

Lampe := (EG AND NOT Stock1 AND NOT Stock2)
      OR (NOT EG AND Stock1 AND NOT Stock2)
      OR (NOT EG AND NOT Stock1 AND Stock2)
      OR (EG AND Stock1 AND Stock2);


(* ----------------------------------------------------------
   Teil 1 - Aufgabe 5: Alarmanlage
   Sirene an, wenn Anlage EIN und (Tür ODER Fenster offen).
   ---------------------------------------------------------- *)
PROGRAM P_Alarmanlage
VAR
    Anlage_EIN, Tuer_offen, Fenster_offen : BOOL;
    Sirene                                : BOOL;
END_VAR

Sirene := Anlage_EIN AND (Tuer_offen OR Fenster_offen);


(* ----------------------------------------------------------
   Teil 1 - Aufgabe 6: Produktionslinie
   Förderband läuft, wenn Material DA, Freigabe EIN und
   Lichtschranke NICHT unterbrochen.
   ---------------------------------------------------------- *)
PROGRAM P_Produktionslinie
VAR
    Material_DA, Freigabe, LS_unterbrochen : BOOL;
    Foerderband                            : BOOL;
END_VAR

Foerderband := Material_DA AND Freigabe AND NOT LS_unterbrochen;


(* ----------------------------------------------------------
   Teil 2 - Aufgabe 1: Wasserversorgung
   Pumpe läuft, wenn Wasserstand niedrig UND Schalter EIN.
   ---------------------------------------------------------- *)
PROGRAM P_Wasserversorgung
VAR
    Wasserstand_niedrig, Pumpen_Schalter : BOOL;
    Pumpe                                : BOOL;
END_VAR

Pumpe := Wasserstand_niedrig AND Pumpen_Schalter;


(* ----------------------------------------------------------
   Teil 2 - Aufgabe 2: Heizungssteuerung
   ---------------------------------------------------------- *)
PROGRAM P_Heizung
VAR
    Temp_niedrig, Heizungs_Regler : BOOL;
    Heizung                       : BOOL;
END_VAR

Heizung := Temp_niedrig AND Heizungs_Regler;


(* ----------------------------------------------------------
   Teil 2 - Aufgabe 3: Kühlprozesssteuerung
   ---------------------------------------------------------- *)
PROGRAM P_Kuehlung
VAR
    Kuehl_hoch, Kuehl_Regler : BOOL;
    Kuehlanlage              : BOOL;
END_VAR

Kuehlanlage := Kuehl_hoch AND Kuehl_Regler;


(* ----------------------------------------------------------
   Teil 2 - Aufgabe 4: Lüftungssteuerung
   ---------------------------------------------------------- *)
PROGRAM P_Lueftung
VAR
    CO2_hoch, Luefter_Schalter : BOOL;
    Luefter                    : BOOL;
END_VAR

Luefter := CO2_hoch AND Luefter_Schalter;


(* ----------------------------------------------------------
   Teil 2 - Aufgabe 5: Sicherheitsüberwachung
   ---------------------------------------------------------- *)
PROGRAM P_Sicherheitsueberwachung
VAR
    Bewegung, Alarm_Schalter : BOOL;
    Alarm_Sirene             : BOOL;
END_VAR

Alarm_Sirene := Bewegung AND Alarm_Schalter;
