#include <iostream>
#include <string>
struct person { std::string name, vorname; int alter = 0; double schuhgroesse = 0; };
person eingabe() {
    person p;
    std::cout << "Nachname, Vorname, Alter, Schuhgrösse: ";
    if (!(std::cin >> p.name >> p.vorname >> p.alter >> p.schuhgroesse) ||
        p.alter < 0 || p.schuhgroesse <= 0) std::cin.setstate(std::ios::failbit);
    return p;
}
int main() {
    const person erste = eingabe();
    const person zweite = eingabe();
    if (!std::cin) { std::cerr << "Ungültige Eingabe.\n"; return 1; }
    if (erste.alter == zweite.alter) std::cout << "Beide sind gleich alt.\n";
    else {
        const person& aeltere = erste.alter > zweite.alter ? erste : zweite;
        std::cout << aeltere.vorname << ' ' << aeltere.name << " ist älter.\n";
    }
}
