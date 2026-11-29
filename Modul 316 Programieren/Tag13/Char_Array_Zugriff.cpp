// ***************************************************
// Projekt:      Char-Array Zugriff
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Char_Array_Zugriff.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

using namespace std;

int main() {
    // Ein char-Array wird mit einer Zeichenkette initialisiert.
    // Die Groesse wird automatisch berechnet: 17 Zeichen + '\0' = 18
    char mstring[] = "das ist ein Test.";

    cout << "Text: " << mstring << endl;
    cout << "Groesse des Arrays: " << sizeof(mstring) << " (17 Zeichen + '\\0')" << endl << endl;

    // Einzelne Zeichen auslesen, wie bei jedem anderen Array
    cout << "erstes Zeichen:   " << mstring[0] << endl;
    cout << "fuenftes Zeichen: " << mstring[4] << endl;
    cout << "letztes Zeichen:  " << mstring[16] << endl;

    // Ein Zeichen veraendern
    mstring[0] = 'D';
    cout << endl << "Nach der Aenderung: " << mstring << endl << endl;

    system("PAUSE");
    return 0;
}
