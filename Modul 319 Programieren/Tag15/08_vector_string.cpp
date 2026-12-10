#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
int main() {
    std::vector<std::string> kurse{"C++", "Netzwerke"};
    std::string kurs;
    std::cout << "Weiterer Kurs: ";
    if (std::getline(std::cin, kurs) && !kurs.empty()) kurse.push_back(kurs);
    for (std::size_t i = 0; i < kurse.size(); ++i)
        std::cout << i << ": " << kurse.at(i) << '\n';
    try { std::cout << kurse.at(kurse.size()) << '\n'; }
    catch (const std::out_of_range&) { std::cout << "Index ausserhalb des Vektors.\n"; }
}
