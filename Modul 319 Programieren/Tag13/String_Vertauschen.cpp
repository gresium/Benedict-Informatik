// ***************************************************
// Projekt:      Zwei Strings vertauschen
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: String_Vertauschen.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <string>

using namespace std;

// Die Strings werden als Referenz (&) uebergeben,
// damit die Aenderung auch in main() ankommt
void vertauschen(string &text1, string &text2) {
    text1.swap(text2);
}

int main() {
    string eingabe1;
    string eingabe2;

    cout << "Zwei Strings vertauschen\n";
    cout << "************************\n\n";
    cout << "Geben Sie den Text 1 ein: ";
    getline(cin, eingabe1);
    cout << "Geben Sie den Text 2 ein: ";
    getline(cin, eingabe2);

    // Die Funktion aufrufen
    vertauschen(eingabe1, eingabe2);

    cout << "\nJetzt ist Text 1: " << eingabe1 << "\n";
    cout << "Und Text 2 ist:   " << eingabe2 << "\n\n";

    system("PAUSE");
    return 0;
}
