// Aufgabe 01: Zahlen 12345
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    for (int zeile = 0; zeile < 5; zeile++) {
        for (int zahl = 1; zahl <= 5; zahl++) {
            cout << zahl;
        }
        cout << '\n';
    }
    return 0;
}
