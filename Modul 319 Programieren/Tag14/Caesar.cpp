// Programm: Caesar-Verschluesselung
// Autor:    Gresa Hisa
// Erlaubt:  Grossbuchstaben A-Z und Leerzeichen, Schluessel 1-25

#include <iostream>
#include <sstream>
#include <string>
#include <cstdlib>

using namespace std;

const int ALPHABET = 26;

string zeileLesen(const string& frage);
string textLesen();
int schluesselLesen();
void verschieben(string& text, int schluessel);

int main() {
    cout << "=== Caesar-Verschluesselung ===\n";

    while (true) {
        cout << "\n1 = Verschluesseln\n2 = Entschluesseln\n0 = Beenden\n";
        string wahl = zeileLesen("Ihre Wahl > ");

        if (wahl == "0") break;
        if (wahl != "1" && wahl != "2") {
            cout << "Bitte 1, 2 oder 0 eingeben.\n";
            continue;
        }

        string text = textLesen();
        int schluessel = schluesselLesen();

        // Entschluesseln = um (26 - Schluessel) weiterschieben
        verschieben(text, wahl == "1" ? schluessel : ALPHABET - schluessel);
        cout << "Ergebnis: " << text << '\n';
    }
    return 0;
}

string zeileLesen(const string& frage) {
    cout << frage;
    string zeile;
    if (!getline(cin, zeile)) exit(0);
    return zeile;
}

string textLesen() {
    while (true) {
        string text = zeileLesen("Text (nur A-Z und Leerzeichen) > ");
        if (!text.empty() &&
            text.find_first_not_of("ABCDEFGHIJKLMNOPQRSTUVWXYZ ") == string::npos) {
            return text;
        }
        cout << "Ungueltig: nur Grossbuchstaben ohne Umlaute und Leerzeichen.\n";
    }
}

int schluesselLesen() {
    while (true) {
        istringstream eingabe(zeileLesen("Schluessel (1-25) > "));
        int schluessel;
        char rest;
        if (eingabe >> schluessel && !(eingabe >> rest) &&
            schluessel >= 1 && schluessel < ALPHABET) {
            return schluessel;
        }
        cout << "Ungueltiger Schluessel.\n";
    }
}

// Referenz: der Text wird direkt veraendert, es entsteht keine Kopie
void verschieben(string& text, int schluessel) {
    for (char& zeichen : text) {
        if (zeichen != ' ') {
            zeichen = static_cast<char>('A' + (zeichen - 'A' + schluessel) % ALPHABET);
        }
    }
}
