// ***************************************************
// Projekt:      Groessere Zahl (Prototyp-Funktion)
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Groessere_Zahl.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

using namespace std;

// Prototyp der Funktion, die Definition steht unter main()
unsigned int groessereZahl(unsigned int zahl1, unsigned int zahl2);

int main() {
    cout << "----------------------------" << endl;
    cout << " Die groessere Zahl finden" << endl;
    cout << "----------------------------" << endl << endl;

    unsigned int erg1 = groessereZahl(61, 95);

    cout << "Von den beiden Zahlen 61 und 95 ist " << erg1 << " die groessere." << endl << endl;

    system("PAUSE");
    return 0;
}

// Gibt von zwei positiven Ganzzahlen die groessere zurueck
unsigned int groessereZahl(unsigned int zahl1, unsigned int zahl2) {
    if (zahl1 > zahl2) {
        return zahl1;
    } else {
        return zahl2;
    }
}
