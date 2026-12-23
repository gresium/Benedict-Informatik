# Kapitel 8: Diagramme in Excel

Die Datei `diagramme.xlsx` enthält alle Übungen mit eigenen Tabellen und echten Excel-Diagrammen. Jedes Blatt ist nach der Aufgabe benannt.

## 8.1 Diagrammtypen und ihre Verwendung

| Typ | Wann verwenden | Beispiel |
|---|---|---|
| Säulen (vertikal) | Vergleich von Werten über Kategorien oder Zeit | Jahresumsätze |
| Balken (horizontal) | Viele oder lange Kategorienamen | Umsatz nach Produkt |
| Gruppiert | Mehrere Reihen nebeneinander vergleichen | Schulformen pro Jahr |
| Gestapelt | Anteile am Ganzen zeigen | Frauen und Männer im Nationalrat |
| Kreis | Anteile eines einzigen Ganzen, wenige Kategorien | Sitzverteilung |
| Linie | Entwicklung über die Zeit | Wachstum, Arbeitslosenquote |
| Kombination | Zwei Grössen mit verschiedenen Einheiten | Erwerbstätige (Anzahl) und Quote (%) |

## 8.2 Excel: Diagramm erstellen

1. Daten markieren, inkl. Spaltenüberschriften.
2. Einfügen → Diagramme → passenden Typ wählen.
3. Diagramm anklicken → **Diagrammentwurf** → Diagrammtitel, Achsentitel und Datenbeschriftungen anpassen.
4. **Diagrammblatt**: Rechtsklick auf das Diagramm → Diagramm verschieben → „Als neues Blatt“. Das ergibt ein eigenes Blatt ohne Zellen.
5. **Eingebettetes Diagramm**: Diagramm bleibt auf dem Tabellenblatt und lässt sich frei verschieben.

## 8.3 Kombidiagramm (Säulen + Linie auf zweiter Achse)

1. Diagramm mit allen Reihen erstellen.
2. Die Reihe mit der anderen Einheit anklicken → Rechtsklick → **Datenreihen formatieren** → **Sekundärachse**.
3. Diagrammtyp dieser Reihe auf **Linie** ändern.
4. Die Sekundärachse mit Prozentformat anzeigen.

## 8.4 Berechnungen in der Tabelle

Die Männer-Zeile ist nicht eingegeben, sondern berechnet: `=$B$4-B7` (Sitztotal minus Frauen). Die Zelle `$B$4` wird mit `$` fixiert, damit beim Kopieren der Formel nach rechts immer der Sitztotal gilt.

## 8.5 Übungen und Ergebnisse

### Schulen 1970-1985

Blatt „1 Schulen“ und Diagrammblatt „1 Schulen Diagrammblatt“. Gruppierte Säulen: je Jahr vier Schulformen nebeneinander. Die Grund-/Hauptschulen gehen von 6.35 Mio. (1970) auf 3.83 Mio. (1985) zurück, die Gymnasien steigen bis 1980.

### Sitzverteilung (3D-Kreis)

Blatt „2 Sitzverteilung“. Die Vorlage gibt für CVP, FdP und SPS je 88 Sitze an. Das Kreisdiagramm zeigt deshalb drei gleich grosse Teile. **Achtung:** Diese Zahlen sind vermutlich fehlerhaft, denn 3 × 88 ergibt 264 Sitze, der Nationalrat hat 200. Die Werte vor dem Abgeben prüfen.

### Warenhaus Minor (Säulen)

Blatt „3 Minor“. Jahresumsätze 1990 bis 1994 als Säulen. Der Umsatz steigt von 10.5 Mio. CHF (1990) auf 11.98 Mio. CHF (1994), mit einem kleinen Rückgang 1992.

### Frauen im Nationalrat (gestapelt)

Blatt „4 Frauenanteil“. Männer = 200 − Frauen, über die Formel berechnet. Die Frauen steigen von 11 (1971) auf 35 (1991). Die Vorlage hat die 200 direkt in die Formel geschrieben. Besser ist der Verweis auf eine Zelle, damit sich der Wert zentral ändern lässt.

### Erwerbstätigkeit (Kombidiagramm)

Blatt „5 Verbund“. Erwerbstätige als Säulen, Wachstum BSP und Arbeitslosenquote als Linien auf der Prozent-Achse. **Achtung:** Die Quelltabelle enthält nur die Jahre 1970 bis 1973, der Titel nennt 1970 bis 1986. Die fehlenden Jahre müssen ergänzt werden, sonst ist der Titel falsch.

### Umsatz nach Produkt (Balken)

Blatt „6 Umsatz“. Die Daten stammen aus der Access-Abfrage „Abfrage6“. Balken sind horizontal, weil die Produktnamen lang sind. Die Abkantmaschine (250'200) und die Ständerbohrmaschine (180'810) sind die grössten Werte. Für diese Übung gibt es keine Lösungsdatei, die Umsetzung ist frei.

## 8.6 Typische Fehler

- **Kreisdiagramm mit vielen Kategorien**: Mehr als fünf Teile werden unlesbar. Dann besser Balken.
- **Abgeschnittene Achse**: Eine Säulenachse, die nicht bei 0 beginnt, verzerrt den Vergleich.
- **Falsche Einheit auf einer Achse**: Anzahl und Prozent gehören auf verschiedene Achsen, sonst ist eine Linie unsichtbar.
- **Titel passt nicht zu den Daten**: Wie beim Verbund-Diagramm, wo der Zeitraum nicht stimmt.
- **Hardcodierte Zahlen in Formeln**: Besser auf eine Zelle verweisen.

## 8.7 Zusammenfassung

- Diagrammtyp nach Aussage wählen, nicht nach Optik.
- Kombidiagramme nur bei zwei verschiedenen Einheiten.
- Eingebettet oder als Blatt, je nach Verwendung.
- Vor dem Abgeben Titel und Daten gegenprüfen.

## Übungen

1. Warum wirkt ein Kreisdiagramm mit 3 × 88 Sitzen irreführend, wenn das Parlament nur 200 Sitze hat?
2. Erstelle ein gestapeltes Säulendiagramm mit prozentualen Anteilen statt absoluten Zahlen.
3. Wie würdest du die Säulenachse beim Warenhaus-Diagramm beschriften, damit die Aussage klar ist?

---

<div align="center">

**Author | Gresa Hisa**

</div>
