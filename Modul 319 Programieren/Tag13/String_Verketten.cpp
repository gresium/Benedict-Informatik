// ***************************************************
// Projekt:      Zwei Strings verketten
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: String_Verketten.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <string>

using namespace std;

// Prototyp-Funktion
string verketten(string text1, string text2);

int main() {
    string eingabe1;
    string eingabe2;
    string ganzerText;

    cout << "Zwei Strings verketten\n";
    cout << "**********************\n\n";
    cout << "Geben Sie den Text 1 ein: ";
    getline(cin, eingabe1);
    cout << "Geben Sie den Text 2 ein: ";
    getline(cin, eingabe2);

    // An die Funktion uebergeben
    ganzerText = verketten(eingabe1, eingabe2);
    cout << "\nDas ist der verkettete String: " << ganzerText << "\n\n";

    system("PAUSE");
    return 0;
}

// C++: Strings werden mit + verkettet
// (in C waere es strcat(text1, text2) aus string.h)
string verketten(string text1, string text2) {
    return text1 + text2;
}
