#include <chrono>
#include <iostream>
int main() {
    using namespace std::chrono;
    int t, m, j, h, min;
    std::cout << "Tag Monat Jahr Stunde Minute: ";
    if (!(std::cin >> t >> m >> j >> h >> min) || j < 1 || j > 9999 ||
        m < 1 || m > 12 || t < 1 || t > 31 || h < 0 || h > 23 || min < 0 || min > 59) {
        std::cerr << "Ungültige Eingabe.\n"; return 1;
    }
    const year_month_day datum{year{j}, month{static_cast<unsigned>(m)},
                               day{static_cast<unsigned>(t)}};
    if (!datum.ok()) { std::cerr << "Ungültiges Datum.\n"; return 1; }
    const auto ziel = sys_days{year{2027}/12/31} + hours{23} + minutes{59};
    const auto start = sys_days{datum} + hours{h} + minutes{min};
    if (start > ziel) { std::cout << "Der Zieltermin ist bereits vorbei.\n"; return 0; }
    const auto minuten = duration_cast<minutes>(ziel - start).count();
    std::cout << minuten / 1440 << " Tage, " << minuten % 1440 / 60
              << " Stunden und " << minuten % 60 << " Minuten bis 31.12.2027, 23:59 UTC\n";
}
