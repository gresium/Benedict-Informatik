// Aufgabe 05: Sterne rechtsbuendig
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    for (int zeile = 1; zeile <= 5; zeile++) {
        for (int leer = 0; leer < 5 - zeile; leer++) {
            cout << ' ';
        }
        for (int stern = 0; stern < zeile; stern++) {
            cout << '*';
        }
        cout << '\n';
    }
    return 0;
}
