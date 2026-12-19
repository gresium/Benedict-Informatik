# Tag13 – Lösungswege

| Thema | Vorgehen |
| --- | --- |
| Zahlen, Alphabet, Gruppen und Zuwachs | Nutze eine Schleife über die gewünschten Werte. Bei Gruppen entscheidet der Rest der Division über den Zeilenwechsel. Für feste Zuwächse erhöhe den Schleifenzähler um die gewünschte Schrittweite. |
| Sterne und Pyramide | Die äussere Schleife zählt Zeilen. Innere Schleifen geben Leerzeichen und Sterne aus. In Zeile i einer zentrierten Pyramide stehen 2*i-1 Sterne. |
| Arrays und Balkendiagramm | Lies die Werte in einen Vektor. Für die umgekehrte Ausgabe nutze rbegin/rend. Gib fürs Diagramm pro Wert genau so viele Zeichen wie Einheiten aus. |
| Funktionen | Kapsle eine Berechnung in einer Funktion mit Parametern und Rückgabewert. Prüfe Grenzfälle getrennt. |
| ROT13 | Verschiebe Buchstaben innerhalb ihres jeweiligen ASCII-Alphabets um 13 Positionen, mit Rest modulo 26. Andere Zeichen bleiben gleich. |
| EAN-13 | Prüfe 13 Ziffern. Gewichte die ersten zwölf von links abwechselnd mit 1 und 3. Die Prüfziffer ist (10 - Summe % 10) % 10. |
| Bussgeld | Lagere die Betragsgrenzen in eine geordnete Tabelle aus und prüfe jede Grenze anhand der Aufgabenwerte. |
| Makro | Klammer bei einem Ausdrucksmakro Parameter und Gesamtausdruck. Eine normale oder constexpr-Funktion vermeidet unbeabsichtigte Mehrfachauswertung. |
| Dateiname als Parameter | Prüfe argc vor Zugriff auf argv[1], öffne die Datei mit ifstream und prüfe den Stream vor dem Lesen. |
| Währungsumrechnung | Prüfe zuerst Betrag, Währung und Wechselkurs. Multipliziere oder dividiere gemäss der Richtung des angegebenen Kurses. |

---

<div align="center">

**Author / Gresa Hisa**

</div>
