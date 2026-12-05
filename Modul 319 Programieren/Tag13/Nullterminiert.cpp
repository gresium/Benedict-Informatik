// ***************************************************
// Projekt:      Nullterminierte Strings
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Nullterminiert.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <cstring>

using namespace std;

int main() {
    // Feld mit 100 Plaetzen, genutzt werden nur 5 Zeichen + '\0'
    char gross[100] = "Hallo";
    cout << "Text: " << gross << endl;
    cout << "Groesse des Feldes (sizeof): " << sizeof(gross) << endl;
    cout << "Laenge des Textes (strlen):  " << strlen(gross) << endl;
    // strlen zaehlt nur bis zum Ende-Zeichen '\0'
    cout << endl;

    // Das Ende-Zeichen selbst setzen
    char text[10] = "abcdefg";
    cout << "Vorher:  " << text << endl;
    text[3] = '\0';   // hier endet der String jetzt
    cout << "Nachher: " << text << endl;
    // Die Zeichen "efg" sind noch im Speicher, werden aber nicht mehr ausgegeben
    cout << endl;

    system("PAUSE");
    return 0;
}
