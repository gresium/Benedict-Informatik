#include <iostream>
#include <string>
#include <vector>

struct Messwert {
    std::string raum;
    double temperatur;
};

bool erreichtGrenzwert(const Messwert& messwert, double grenze) {
    return messwert.temperatur >= grenze;
}

int main() {
    const std::vector<Messwert> messwerte{
        {"Werkstatt", 19.5},
        {"Lager", 16.0},
        {"Büro", 22.0},
    };
    const double grenze = 20.0;

    for (const auto& messwert : messwerte) {
        if (erreichtGrenzwert(messwert, grenze)) {
            std::cout << messwert.raum << ": "
                      << messwert.temperatur << " Grad Celsius\n";
        }
    }
}
