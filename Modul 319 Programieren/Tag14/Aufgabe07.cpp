// Aufgabe 07: Array umgekehrt ausgeben
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    int ar[5] = {10, 20, 50, 40, 60};

    cout << "Element in reverse order is given below\n";
    for (int i = 4; i >= 0; i--) {
        cout << ar[i] << '\n';
    }
    return 0;
}
