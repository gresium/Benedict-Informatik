// ***************************************************
// Projekt:      Schuhkarton
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Schuhkarton.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <limits>

using namespace std;

// Prototypen
double eingabe(const char *text);
double berechneLiter(double laenge, double breite, double hoehe);
void ausgabe(double liter);

int main() {
    cout << "**********************" << endl;
    cout << "Schuhkarton berechnen." << endl;
    cout << "**********************" << endl;

    double L = eingabe("Geben Sie die Laenge in cm ein: ");
    double B = eingabe("Geben Sie die Breite in cm ein: ");
    double H = eingabe("Geben Sie die Hoehe in cm ein: ");

    double liter = berechneLiter(L, B, H);
    ausgabe(liter);

    system("PAUSE");
    return 0;
}

// Liest eine positive Zahl ein und fragt bei einer falschen Eingabe nochmals
double eingabe(const char *text) {
    double wert;
    while (true) {
        cout << text;
        if (cin >> wert && wert > 0) {
            return wert;
        }
        if (cin.eof()) {
            exit(1);   // keine Eingabe mehr vorhanden
        }
        cout << "Bitte eine positive Zahl eingeben." << endl;
        cin.clear();
        cin.ignore(numeric_limits<streamsize>::max(), '\n');
    }
}

// Alle Berechnungen: Volumen in cm3, danach in Liter (1000 cm3 = 1 Liter)
double berechneLiter(double laenge, double breite, double hoehe) {
    double kubikzentimeter = laenge * breite * hoehe;
    return kubikzentimeter / 1000.0;
}

// Ausgabe des Resultats
void ausgabe(double liter) {
    cout << endl;
    cout << "Das Ergebnis in Liter lautet: " << liter << endl;
    cout << endl;
}
