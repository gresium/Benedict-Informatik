#include <algorithm>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
struct Buch { std::string titel, autor, isbn, genre; int seiten = 0; };
void anzeigen(const Buch& b) {
    std::cout << b.titel << " von " << b.autor << " | " << b.isbn
              << " | " << b.seiten << " Seiten | " << b.genre << '\n';
}
auto suchen(const std::vector<Buch>& sammlung, const std::string& isbn) {
    return std::find_if(sammlung.begin(), sammlung.end(), [&](const Buch& b) {
        return b.isbn == isbn;
    });
}
void einfuegen(std::vector<Buch>& sammlung) {
    Buch b;
    std::cout << "Titel, Autor, ISBN, Genre und Seitenzahl (je eine Zeile):\n";
    std::string zeile;
    if (!std::getline(std::cin, b.titel) || !std::getline(std::cin, b.autor) ||
        !std::getline(std::cin, b.isbn) || !std::getline(std::cin, b.genre) ||
        !std::getline(std::cin, zeile)) return;
    std::istringstream eingabe(zeile);
    char rest;
    if (b.titel.empty() || b.autor.empty() || b.isbn.empty() || b.genre.empty() ||
        !(eingabe >> b.seiten) || (eingabe >> rest) || b.seiten <= 0 ||
        suchen(sammlung, b.isbn) != sammlung.end()) {
        std::cout << "Ungültige Daten oder doppelte ISBN.\n";
        return;
    }
    sammlung.push_back(b);
}
int main() {
    std::vector<Buch> sammlung;
    std::string wahl;
    while (std::cout << "1 Einfügen | 2 Liste | 3 ISBN-Suche | 4 Durchschnitt | 0 Ende\n",
           std::getline(std::cin, wahl) && wahl != "0") {
        if (wahl == "1") einfuegen(sammlung);
        else if (wahl == "2") {
            if (sammlung.empty()) std::cout << "Sammlung leer.\n";
            for (const auto& b : sammlung) anzeigen(b);
        } else if (wahl == "3") {
            std::cout << "ISBN: ";
            std::string isbn;
            if (!std::getline(std::cin, isbn)) break;
            auto treffer = suchen(sammlung, isbn);
            if (treffer == sammlung.end()) std::cout << "Kein Treffer.\n";
            else anzeigen(*treffer);
        } else if (wahl == "4") {
            if (sammlung.empty()) { std::cout << "Sammlung leer.\n"; continue; }
            const double summe = std::accumulate(sammlung.begin(), sammlung.end(), 0.0,
                [](double summe, const Buch& b) { return summe + b.seiten; });
            std::cout << summe / sammlung.size() << " Seiten im Durchschnitt\n";
        } else std::cout << "Unbekannte Auswahl.\n";
    }
}
