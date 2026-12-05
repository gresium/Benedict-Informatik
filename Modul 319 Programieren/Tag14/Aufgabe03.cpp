// Aufgabe 03: Zahlen-Gruppen
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    for (int zahl = 5; zahl >= 1; zahl--) {
        for (int i = 0; i < 5; i++) {
            cout << zahl;
        }
        cout << '\n';
    }
    return 0;
}
