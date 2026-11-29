// ***************************************************
// Projekt:      define Makro
// Author:       Gresa Hisa
// Datum:        26.11.2026
// Programmname: Makro.cpp
// ***************************************************

#include <iostream>
#include <cstdlib>

// define kann man als Konstante und als "Funktion" (Makro) einsetzen.
// Der Praeprozessor ersetzt den Namen vor dem Kompilieren durch den Text.

// Eine Konstante: jedes "Zahl" im Code wird durch 12 ersetzt
#define Zahl 12

// Ein Makro, das eine ganze Anweisung ersetzt
#define Text cout << "Das ist auch ein Beispiel mit define: " << Zahl << endl

// Ein Makro mit Parameter, die Klammern sind wichtig!
#define QUADRAT(x) ((x) * (x))

using namespace std;

int main() {
    cout << "Das ist ein Beispiel mit define: " << Zahl << endl;
    Text;

    cout << "QUADRAT(5)     = " << QUADRAT(5) << endl;
    // Ohne Klammern im Makro waere das 2 + 3 * 2 + 3 = 11 statt 25
    cout << "QUADRAT(2 + 3) = " << QUADRAT(2 + 3) << endl;

    cout << endl;
    system("PAUSE");
    return 0;
}

// Wenn #define wie eine Funktion eingesetzt wird, nennt man das ein Makro.
