// ***************************************************
// Projekt:      String kopieren
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: String_Kopieren.cpp
// ***************************************************

#define _CRT_SECURE_NO_WARNINGS   // damit Visual Studio strcpy() erlaubt

#include <iostream>
#include <cstdlib>
#include <cstring>   // fuer strcpy (C)
#include <string>    // fuer die Klasse string (C++)

using namespace std;

// Prototyp
void kopierenUndAusgeben(const char quelle[]);

int main() {
    char eingabe[100];

    cout << "String kopieren\n";
    cout << "***************\n\n";
    cout << "Geben Sie einen Text ein: ";
    cin.getline(eingabe, 100);

    kopierenUndAusgeben(eingabe);

    system("PAUSE");
    return 0;
}

// Der Hauptteil: den Text auf zwei Arten kopieren und ausgeben
void kopierenUndAusgeben(const char quelle[]) {
    // C-Variante mit strcpy, das Ziel muss gross genug sein
    char kopieC[100];
    strcpy(kopieC, quelle);

    // C++-Variante: ein string wird einfach mit = kopiert
    string original = quelle;
    string kopieCpp;
    kopieCpp = original;

    cout << endl;
    cout << "Original:            " << quelle << endl;
    cout << "Kopie mit strcpy():  " << kopieC << endl;
    cout << "Kopie mit string =:  " << kopieCpp << endl << endl;
}
