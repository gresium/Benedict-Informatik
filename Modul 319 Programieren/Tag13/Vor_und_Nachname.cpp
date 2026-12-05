// ***************************************************
// Projekt:      Begruessung mit 2D-Array
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Vor_und_Nachname.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <iomanip>
#include <string>

using namespace std;

int main() {
    // 2D-Array 20x2: zwei Namen (Vorname und Nachname) mit je 20 Zeichen
    // name[0] = Vorname, name[1] = Nachname (max. 19 Buchstaben + '\0')
    char name[2][20];
    char geschlecht = ' ';
    string anrede;

    cout << "***************\n";
    cout << "* Begruessung *\n";
    cout << "***************\n\n";

    // So lange fragen, bis m oder w eingegeben wird
    do {
        cout << "Sind Sie maennlich (m) oder weiblich (w)? ";
        cin >> geschlecht;
    } while (cin && geschlecht != 'm' && geschlecht != 'w');

    if (geschlecht == 'm') {
        anrede = "Herr";
    } else {
        anrede = "Frau";
    }

    cout << "Geben Sie Ihren Vor- und Nachnamen ein: ";
    // setw(20) sorgt dafuer, dass nicht mehr als 19 Zeichen ins Feld kommen
    cin >> setw(20) >> name[0] >> setw(20) >> name[1];

    cout << endl;
    cout << "Guten Tag " << anrede << " " << name[0] << " " << name[1] << "!" << endl << endl;
    cout << "Vorname:  " << name[0] << endl;
    cout << "Nachname: " << name[1] << endl << endl;

    system("PAUSE");
    return 0;
}
