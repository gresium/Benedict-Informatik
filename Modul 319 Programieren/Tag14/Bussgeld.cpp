// Programm: Bussgeld
// Autor:    Gresa Hisa
// Zweck:    Schwere einer Geschwindigkeitsuebertretung und Busse bestimmen

#include <iostream>
#include <sstream>
#include <string>
#include <cstdlib>

using namespace std;

enum Vergehen { KEIN, LEICHT, MITTEL, SCHWER };

// Prototypen
void kopfAusgeben();
string zeileLesen(const string& frage);
int zahlLesen(const string& frage, int minimum, int maximum);
char zeichenLesen(const string& frage, char erste, char zweite);
Vergehen vergehenBestimmen(int gemessen, int limit, int toleranz);
void ergebnisAusgeben(Vergehen vergehen);

int main() {
    kopfAusgeben();

    char geraet = zeichenLesen("Messgeraet: (A)lt +5 oder (N)eu/Laser +3 > ", 'A', 'N');
    int toleranz = (geraet == 'N') ? 3 : 5;
    int limit = zahlLesen("Geschwindigkeitslimit in km/h (20-120) > ", 20, 120);

    char nochmals;
    do {
        int gemessen = zahlLesen("\nGemessene Geschwindigkeit in km/h (0-400) > ", 0, 400);
        ergebnisAusgeben(vergehenBestimmen(gemessen, limit, toleranz));
        nochmals = zeichenLesen("\nWollen Sie noch eine Berechnung durchfuehren? J/N > ", 'J', 'N');
    } while (nochmals == 'J');

    cout << "\nDanke dass Sie mit diesem Programm gearbeitet haben\nAuf Wiedersehen!\n";
    return 0;
}

void kopfAusgeben() {
    cout << "---------------------------------------------------------------\n"
         << "Programm: Bussgeld                          Autor: Gresa Hisa\n"
         << "---------------------------------------------------------------\n"
         << "Berechnet abhaengig von der Schwere der Geschwindigkeits-\n"
         << "uebertretung das Bussgeld.\n\n";
}

// Liest eine ganze Zeile; beendet das Programm, wenn keine Eingabe mehr kommt
string zeileLesen(const string& frage) {
    cout << frage;
    string zeile;
    if (!getline(cin, zeile)) {
        cout << "\nEingabe beendet.\n";
        exit(1);
    }
    return zeile;
}

// Wiederholt die Frage, bis eine ganze Zahl im Bereich eingegeben wurde
int zahlLesen(const string& frage, int minimum, int maximum) {
    while (true) {
        istringstream eingabe(zeileLesen(frage));
        int wert;
        char rest;
        if (eingabe >> wert && !(eingabe >> rest) && wert >= minimum && wert <= maximum) {
            return wert;
        }
        cout << "  Ungueltige Eingabe.\n";
    }
}

// Akzeptiert nur zwei Buchstaben (gross oder klein)
char zeichenLesen(const string& frage, char erste, char zweite) {
    while (true) {
        string zeile = zeileLesen(frage);
        if (zeile.size() == 1) {
            char zeichen = static_cast<char>(toupper(static_cast<unsigned char>(zeile[0])));
            if (zeichen == erste || zeichen == zweite) {
                return zeichen;
            }
        }
        cout << "  Bitte " << erste << " oder " << zweite << " eingeben.\n";
    }
}

Vergehen vergehenBestimmen(int gemessen, int limit, int toleranz) {
    if (gemessen < limit + toleranz) return KEIN;
    if (gemessen < limit + 10) return LEICHT;
    if (gemessen < limit + 25) return MITTEL;
    return SCHWER;
}

void ergebnisAusgeben(Vergehen vergehen) {
    switch (vergehen) {
        case KEIN:
            cout << "  ... Glueck gehabt, keine Geschwindigkeitsuebertretung\n";
            break;
        case LEICHT:
            cout << "  ... leichte Uebertretung - Busse ist 100 Fr.\n";
            break;
        case MITTEL:
            cout << "  ... mittlere Uebertretung - Busse ist 200 Fr.\n";
            break;
        case SCHWER:
            cout << "  ... schwere Uebertretung - Busse ist 500 Fr.\n"
                 << "      und Fuehrerscheinentzug\n";
            break;
    }
}
