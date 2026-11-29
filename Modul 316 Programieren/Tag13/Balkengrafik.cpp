// ***************************************************
// Projekt:      Balkengrafik
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Balkengrafik.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

using namespace std;

int main() {
    // Die Werte sind in einem Array gespeichert
    int werte[7] = { 2, 4, 6, 8, 6, 4, 2 };

    cout << "****************************\n";
    cout << "* Eine kleine Balkengrafik *\n";
    cout << "****************************\n\n";

    // Aeussere Schlaufe: eine Zeile pro Wert
    for (int i = 0; i < 7; i++) {
        // Innere Schlaufe: so viele Zeichen, wie der Wert gross ist
        for (int j = 0; j < werte[i]; j++) {
            cout << (char)254;   // ASCII 254 = Block-Zeichen in der Windows-Konsole
        }
        cout << " " << werte[i] << " Prozent" << endl;
    }

    cout << endl;
    system("PAUSE");
    return 0;
}
