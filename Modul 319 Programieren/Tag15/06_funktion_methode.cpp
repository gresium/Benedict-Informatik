#include <algorithm>
#include <cctype>
#include <iostream>
#include <string>
std::string kleinbuchstaben(std::string text) {
    std::transform(text.begin(), text.end(), text.begin(), [](unsigned char c) {
        return static_cast<char>(std::tolower(c));
    });
    return text;
}
int main() {
    const std::string titel = "C++ Lernen";
    std::cout << kleinbuchstaben(titel) << '\n';
    std::cout << titel.size() << " Zeichen im Beispieltext\n";
}
