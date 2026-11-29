// ***************************************************
// Projekt:      ABC mit Zeiger ausgeben
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: ABC_mit_Zeiger.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

using namespace std;

// Bekommt einen ZEIGER auf die Zeile und gibt sie Zeichen fuer Zeichen aus
void zeileAusgeben(const char *zeile) {
    while (*zeile != '\0') {   // bis zum Ende-Zeichen
        cout << *zeile;        // Zeichen an der Adresse ausgeben
        zeile++;               // Zeiger auf das naechste Zeichen schieben
    }
    cout << endl;
}

int main() {
    char zeile[11];   // 10 Zeichen + '\0'
    int pos = 0;

    cout << "***************************\n";
    cout << "* Das kleine abc ausgeben *\n";
    cout << "***************************\n\n";

    // ASCII 97 = 'a' bis ASCII 122 = 'z'
    for (int ascii = 97; ascii <= 122; ascii++) {
        zeile[pos] = (char)ascii;
        pos++;

        // Nach 10 Zeichen ist die Zeile voll und wird uebergeben
        if (pos == 10) {
            zeile[pos] = '\0';
            zeileAusgeben(zeile);   // der Array-Name ist die Adresse (Zeiger)
            pos = 0;
        }
    }

    // Die letzte Zeile hat nur noch 6 Zeichen (u bis z)
    if (pos > 0) {
        zeile[pos] = '\0';
        zeileAusgeben(zeile);
    }

    cout << endl;
    system("PAUSE");
    return 0;
}
