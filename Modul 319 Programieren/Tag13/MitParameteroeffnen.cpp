// ***************************************************
// Projekt:      Mit Parameter oeffnen
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: MitParameteroeffnen.cpp
// ***************************************************

#define _CRT_SECURE_NO_WARNINGS   // damit Visual Studio fopen() erlaubt

#include <iostream>
#include <cstdlib>
#include <cstdio>

using namespace std;

// Aufruf in der Eingabeaufforderung:  MitParameteroeffnen.exe Text.txt
// oder eine Textdatei mit "Oeffnen mit" ueber das Programm oeffnen.
//
// argc = Anzahl Woerter auf der Kommandozeile (mit dem Programmnamen)
// argv = die Woerter selbst: argv[0] ist das Programm, argv[1] die Datei
int main(int argc, char *argv[]) {
    char zeile[900];
    FILE *f;

    if (argc == 2) {
        f = fopen(argv[1], "r");
        if (f == NULL) {
            cout << "Die Datei " << argv[1] << " konnte nicht geoeffnet werden!\n\n";
        } else {
            cout << "Inhalt von: " << argv[1] << "\n\n";
            while (fgets(zeile, sizeof(zeile), f) != NULL) {
                cout << zeile;
            }
            fclose(f);
            cout << "\n\n";
        }
    } else {
        cout << "Sie muessen eine Datei als Parameter angeben!\n\n";
    }

    system("PAUSE");
    return 0;
}
