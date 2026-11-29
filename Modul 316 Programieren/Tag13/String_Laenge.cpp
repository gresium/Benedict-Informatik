// ***************************************************
// Projekt:      Laenge einer Zeichenkette
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: String_Laenge.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>
#include <cstring>   // fuer strlen (C)
#include <string>    // fuer die Klasse string (C++)

using namespace std;

// Prototypen
int laengeC(const char text[]);
int laengeCpp(string text);

int main() {
    char eingabe[100];

    cout << "Laenge einer Zeichenkette\n";
    cout << "*************************\n\n";
    cout << "Geben Sie einen Text ein: ";
    cin.getline(eingabe, 100);   // liest die ganze Zeile, auch mit Leerzeichen

    int laenge1 = laengeC(eingabe);
    int laenge2 = laengeCpp(eingabe);   // das char-Array wird automatisch zu einem string

    cout << endl;
    cout << "Laenge mit strlen():  " << laenge1 << " Zeichen" << endl;
    cout << "Laenge mit length():  " << laenge2 << " Zeichen" << endl << endl;

    system("PAUSE");
    return 0;
}

// C-Variante: strlen zaehlt die Zeichen bis zum '\0'
int laengeC(const char text[]) {
    return (int)strlen(text);
}

// C++-Variante: Methode length() der Klasse string
int laengeCpp(string text) {
    return (int)text.length();
}
