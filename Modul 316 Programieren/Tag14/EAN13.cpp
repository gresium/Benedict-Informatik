// Programm: EAN-13 Pruefziffer berechnen und pruefen
// Autor:    Gresa Hisa

#include <iostream>
#include <string>
#include <cstdlib>

using namespace std;

string zeileLesen(const string& frage);
bool istGueltigeEingabe(const string& code);
int pruefzifferBerechnen(const string& code);

int main() {
    cout << "=== EAN-13 Pruefung ===\n";

    while (true) {
        string code = zeileLesen("\n13-stelligen EAN-Code eingeben (0 = Ende) > ");
        if (code == "0") break;

        if (!istGueltigeEingabe(code)) {
            cout << "Ungueltig: genau 13 Ziffern ohne Leerzeichen.\n";
            continue;
        }

        int berechnet = pruefzifferBerechnen(code);
        int eingegeben = code[12] - '0';

        if (berechnet == eingegeben) {
            cout << "OK: Pruefziffer " << eingegeben << " ist korrekt.\n";
        } else {
            cout << "\a!!! WARNUNG: Pruefziffer falsch (eingegeben " << eingegeben
                 << ", berechnet " << berechnet << ")\n";
        }
    }
    return 0;
}

string zeileLesen(const string& frage) {
    cout << frage;
    string zeile;
    if (!getline(cin, zeile)) exit(0);
    return zeile;
}

bool istGueltigeEingabe(const string& code) {
    return code.size() == 13 && code.find_first_not_of("0123456789") == string::npos;
}

int pruefzifferBerechnen(const string& code) {
    int summe = 0;
    for (int i = 0; i < 12; i++) {
        int ziffer = code[i] - '0';
        // Index 1, 3, 5, ... entspricht der 2., 4., 6. Ziffer: mal 3
        summe += (i % 2 == 0) ? ziffer : ziffer * 3;
    }
    return (10 - summe % 10) % 10;
}
