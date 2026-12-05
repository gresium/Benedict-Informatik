// Aufgabe 04: Zahlen-Zuwachs
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    for (int zeile = 1; zeile <= 5; zeile++) {
        for (int zahl = 1; zahl <= zeile; zahl++) {
            cout << zahl;
        }
        cout << '\n';
    }
    return 0;
}
