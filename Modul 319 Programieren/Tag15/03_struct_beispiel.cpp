#include <iostream>
#include <string>
struct Raum { std::string name; };
struct Messung {
    Raum raum;
    double temperatur;
    bool warm() const { return temperatur >= 20.0; }
};
int main() {
    const Messung messungen[]{{{"Lager"}, 17.5}, {{"Werkstatt"}, 21.0}};
    const Messung* aktuell = &messungen[1];
    std::cout << aktuell->raum.name << ": " << aktuell->temperatur
              << (aktuell->warm() ? " (warm)\n" : " (kühl)\n");
}
