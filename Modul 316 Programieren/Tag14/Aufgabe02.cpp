// Aufgabe 02: Alphabet ABCDE
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    for (int zeile = 0; zeile < 5; zeile++) {
        for (char buchstabe = 'A'; buchstabe <= 'E'; buchstabe++) {
            cout << buchstabe;
        }
        cout << '\n';
    }
    return 0;
}
