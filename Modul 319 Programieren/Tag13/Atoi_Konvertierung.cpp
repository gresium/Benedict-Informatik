// ***************************************************
// Projekt:      Typumwandlung mit atoi, atol, atof
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Atoi_Konvertierung.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>   // fuer atoi, atol und atof

using namespace std;

int main() {
    char charNumber1[] = "100";
    char charNumber2[] = "23";
    char charGross[] = "1234567";
    char charKomma[] = "3.75";

    // String zu int
    int number1 = atoi(charNumber1);
    int number2 = atoi(charNumber2);
    int sum = number1 + number2;
    cout << "atoi: " << number1 << " + " << number2 << " = " << sum << endl;

    // String zu long int
    long gross = atol(charGross);
    cout << "atol: " << gross << " * 2 = " << gross * 2 << endl;

    // String zu double
    double komma = atof(charKomma);
    cout << "atof: " << komma << " * 2 = " << komma * 2 << endl;

    cout << endl;
    system("PAUSE");
    return 0;
}
