// ***************************************************
// Projekt:      String-Funktionen und Klassen
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: String_Funktionen.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <string>

using namespace std;

int main() {
    // satz ist ein Objekt der Klasse string (OOP)
    string satz;
    char zeichen;
    size_t pos;   // size_t passt zum Rueckgabewert von find() und string::npos

    satz = "Das ist";
    cout << satz << endl;

    // Vergleichen mit != und ==
    if (satz != "Hallo") {
        cout << "ungleich" << endl;
    }
    if (satz == "Das ist") {
        cout << "gleich" << endl;
    }

    // Verketten mit +
    satz = satz + " ein Satz";
    cout << satz << endl;

    // Einzelne Zeichen aendern wie bei einem Array
    zeichen = 'd';
    satz[0] = zeichen;
    satz[12] = 's';
    cout << satz << endl;

    // Laenge mit length() und size(), beide liefern denselben Wert
    cout << satz.length() << " Zeichen (length)" << endl;
    cout << satz.size() << " Zeichen (size)" << endl;

    // Suchen mit find(), string::npos heisst "nicht gefunden"
    pos = satz.find("ist");
    if (pos != string::npos) {
        cout << "Position von 'ist': " << pos << endl;
    }

    pos = satz.find("war");
    if (pos != string::npos) {
        cout << "Position von 'war': " << pos << endl;
    } else {
        cout << "'war' kommt im Satz nicht vor" << endl;
    }

    // Teilstrings mit substr(Start, Anzahl)
    cout << "Teilstring: " << satz.substr(0, 3) << endl;
    cout << "Teilstring: " << satz.substr(12) << endl;

    cout << endl;
    system("PAUSE");
    return 0;
}
