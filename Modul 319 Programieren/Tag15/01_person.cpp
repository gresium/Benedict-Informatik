#include <iostream>
#include <string>
struct Person { std::string name; int alter; };
int main() {
    const Person p1{"Luis", 18};
    std::cout << "Name: " << p1.name << "\nAlter: " << p1.alter << " Jahre\n";
    std::cout << "Die Person ist ein junger Erwachsener.\n";
}
