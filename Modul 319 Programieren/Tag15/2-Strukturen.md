# Strukturen in C++

Ein `struct` bündelt Daten, die zusammengehören. Bei `struct` sind Mitglieder standardmässig öffentlich, bei `class` privat. Beide können Methoden und Konstruktoren enthalten.

- Mit `objekt.feld` greifst du auf ein Mitglied zu, mit `zeiger->feld` über einen Zeiger.
- Eine Struktur kann weitere Strukturen enthalten. Ein Array oder Vektor kann mehrere Datensätze speichern.
- Ein Funktionsparameter `Person p` erzeugt eine Kopie. `const Person& p` erlaubt lesenden Zugriff ohne Kopie. `Person& p` erlaubt Änderungen am Original.
- Eine freie Funktion wird etwa mit `anzeigen(objekt)` aufgerufen. Eine Methode gehört zum Typ und wird etwa mit `objekt.anzeigen()` aufgerufen.
- `vector::at` prüft den Index und löst bei einem ungültigen Zugriff eine Ausnahme aus.

---

<div align="center">

**Author | Gresa Hisa**

</div>
