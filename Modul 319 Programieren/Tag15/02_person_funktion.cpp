#include <iostream>
#include <string>
struct Person { std::string name; int alter; };
void ausgabePerson(Person p) {
    std::cout << "Hallo! Ich heisse " << p.name << " und bin " << p.alter << " Jahre alt.\n";
}
int main() {
    ausgabePerson({"Tom", 25});
    std::cout << "Das ist ein erwachsener Mensch.\n";
}
