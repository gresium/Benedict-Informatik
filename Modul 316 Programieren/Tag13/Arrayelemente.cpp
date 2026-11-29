// ***************************************************
// Projekt:      Arrayelemente
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Arrayelemente.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

using namespace std;

int main() {
    int feld[10] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
    feld[4] = 88;
    feld[3] = 2;

    // Zuerst wird feld[3] gelesen (= 2), der Index ist also 7 + 2 = 9.
    // feld[9] ist 10, darum gilt: feld[2] = 2 - 5 * 10 = -48
    feld[2] = feld[3] - 5 * feld[7 + feld[3]];

    // feld[0] ist 1, die Bedingung ist falsch und feld[9] bleibt 10
    if (feld[0] < 1) {
        ++feld[9];
    }

    for (int n = 0; n < 10; ++n) {
        cout << feld[n] << endl;
    }

    system("PAUSE");
    return 0;
}

// Loesung (Ausgabe):
//  1. 1       6. 6
//  2. 2       7. 7
//  3. -48     8. 8
//  4. 2       9. 9
//  5. 88     10. 10
