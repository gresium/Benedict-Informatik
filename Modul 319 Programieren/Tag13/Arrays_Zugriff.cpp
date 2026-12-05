// ***************************************************
// Projekt:      Arrays Zugriff
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Arrays_Zugriff.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

using namespace std;

int main() {
    int MeineDaten[10] = { 12, 22, 554, 947, 11, 45, 88, 76, 610, 77 };

    // Verschiedene Arten, wie man auf die Daten des Arrays zugreift

    // Der Name des Arrays ist die Adresse des ersten Elements
    cout << "Adresse des Arrays:            " << MeineDaten << "\n";

    // Zugriff ueber den Index (das letzte Element hat Index 9)
    cout << "Element mit Index 9:           " << MeineDaten[9] << "\n";

    // Mit & bekommt man ebenfalls die Adresse (gleicher Wert wie oben)
    cout << "Adresse mit &:                 " << &MeineDaten << "\n";

    // Zeiger-Schreibweise: *(MeineDaten + 2) ist dasselbe wie MeineDaten[2]
    cout << "Element mit Index 2 (Zeiger):  " << *(MeineDaten + 2) << "\n";

    cout << "\n";
    system("PAUSE");
    return 0;
}
