# Tag14 – Arrays, vector und string (C++)

Autor: Gresa Hisa

## Zusammenfassung mit Code

### vector – das dynamische Array
Ein `vector` kann seine Grösse zur Laufzeit ändern. Neue `int`-Elemente sind 0.

```cpp
#include <vector>

std::vector<int> zahlen(5);   // 5 Elemente, alle 0
zahlen[0] = 12345;            // ohne Grenzprüfung
zahlen.push_back(7);          // hinten anhängen
std::cout << zahlen.size();   // 6
```

### [] und at()
`[]` prüft den Index nicht: ein falscher Index ist undefiniertes Verhalten
(Pufferüberlauf, Datenmüll oder Absturz). `at()` prüft und wirft `std::out_of_range`.

### try und catch
```cpp
#include <stdexcept>

try {
    std::cout << zahlen.at(20);
} catch (const std::out_of_range& fehler) {
    std::cerr << "Fehler: " << fehler.what() << '\n';
}
```
Eine Division durch 0 mit `int` wirft **keine** Exception. Man muss vorher mit `if` prüfen.

### string und getline
`cin >> text` liest nur bis zum ersten Leerzeichen, `getline` liest die ganze Zeile.

```cpp
#include <string>

std::string name;
std::getline(std::cin, name);
std::string gruss = "Hallo " + name;   // verketten
gruss += "!";                          // anhängen
```

| Methode | Wirkung |
|---|---|
| `size()` / `length()` | Anzahl Zeichen |
| `empty()` | true, wenn leer |
| `clear()` | Inhalt löschen |
| `resize(n)` | Länge ändern |
| `swap(anderer)` | Inhalte tauschen |

Nach `cin >> zahl` bleibt der Zeilenumbruch im Puffer. Vor `getline` deshalb
`std::cin.ignore(1000, '\n');` aufrufen.

### Arrays und Funktionen
Ein klassisches Array wird als Zeiger übergeben, die Anzahl muss mitgegeben werden.

```cpp
void ausgeben(const int* werte, int anzahl) {
    for (int i = 0; i < anzahl; i++) std::cout << werte[i] << ' ';
}
```

## Übungen

| Ordner | Inhalt |
|---|---|
| `01_Bussgeld` | Funktionen, do-while, Eingabeprüfung, Dokumentation |
| `02_Caesar` | Ver- und Entschlüsseln mit Schlüssel 1–25 |
| `03_EAN13` | Prüfziffer berechnen und prüfen |
| `04_Schlaufen_Arrays` | Aufgaben 01–09 |
| `05_Waehrungsmanager` | struct, Funktionen, Runden auf 0.05, Struktogramm |

Kompilieren, Beispiel: `g++ -std=c++17 Caesar.cpp -o Caesar`

---

<div align="center">

**Author / Gresa Hisa**

</div>
