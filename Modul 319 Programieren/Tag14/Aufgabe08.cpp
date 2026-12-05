// Aufgabe 08: Array Ein- und Ausgabe
// Autor: Gresa Hisa

#include <iostream>
using namespace std;

int main() {
    int arr[5] = {0};

    cout << "Enter elements of the array -\n";
    for (int i = 0; i < 5; i++) {
        cout << "Enter value for arr[" << i << "] - ";
        if (!(cin >> arr[i])) {
            cout << "\nUngueltige Eingabe.\n";
            return 1;
        }
    }

    cout << "\nContent of the array -\n";
    for (int i = 0; i < 5; i++) {
        cout << "Value at arr[" << i << "] is " << arr[i] << '\n';
    }
    return 0;
}
