// Aufgabe 06: Zahlen-Pyramide
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    for (int zeile = 1; zeile <= 5; zeile++) {
        for (int leer = 0; leer < 5 - zeile; leer++) {
            cout << ' ';
        }
        for (int zahl = 1; zahl <= 2 * zeile - 1; zahl++) {
            cout << zahl;
        }
        cout << '\n';
    }
    return 0;
}
