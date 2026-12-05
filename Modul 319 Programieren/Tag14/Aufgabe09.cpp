// Aufgabe 09: Array als Bar Chart
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    const int MAXIMUM = 100;
    int werte[MAXIMUM] = {0};
    int anzahl = 0;

    cout << "Enter total number of entities : ";
    if (!(cin >> anzahl) || anzahl < 1 || anzahl > MAXIMUM) {
        cout << "Ungueltig: 1 bis " << MAXIMUM << ".\n";
        return 1;
    }

    for (int i = 0; i < anzahl; i++) {
        cout << "Enter value for entity [" << i + 1 << "] : ";
        if (!(cin >> werte[i]) || werte[i] < 0 || werte[i] > 70) {
            cout << "Ungueltig: 0 bis 70.\n";
            return 1;
        }
    }

    cout << "\n  BAR CHART\n\n";
    for (int i = 0; i < anzahl; i++) {
        cout << '[' << i + 1 << "]  ";
        for (int j = 0; j < werte[i]; j++) {
            cout << '#';
        }
        cout << "\n\n";
    }
    return 0;
}
