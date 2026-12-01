from openpyxl import Workbook
from openpyxl.chart import BarChart, LineChart, PieChart3D, Reference
from openpyxl.chart.label import DataLabelList
from openpyxl.styles import Font

wb = Workbook()
wb.remove(wb.active)

def title(ws, text, sub=None):
    ws["A1"] = text; ws["A1"].font = Font(bold=True, size=13)
    if sub: ws["A2"] = sub; ws["A2"].font = Font(italic=True, color="666666")

# 1. Schulen: Balkendiagramm, eingebettet und als Diagrammblatt
ws = wb.create_sheet("1 Schulen")
title(ws, "Schüler im allgemeinen Schulwesen 1970-1985",
      'Quelle: "Leistung in Zahlen", Bundesministerium für Wirtschaft, 1986')
rows = [["Jahr", "Grund-/Hauptschulen", "Realschulen", "Gymnasien", "Sonderschulen"],
        [1970, 6347451, 863450, 1379455, 322037],
        [1975, 6425116, 1147217, 1863479, 393800],
        [1980, 5044424, 1351070, 2119019, 345316],
        [1985, 3827875, 1049010, 1750377, 217424]]
for r in rows: ws.append(r)
for c in ws[3]: c.font = Font(bold=True)
def school_chart():
    ch = BarChart(); ch.type = "col"; ch.grouping = "clustered"
    ch.title = "Schüler im allgemeinen Schulwesen"
    ch.y_axis.title = "Anzahl Schüler"; ch.x_axis.title = "Jahr"
    data = Reference(ws, min_col=2, max_col=5, min_row=1, max_row=5)
    cats = Reference(ws, min_col=1, min_row=2, max_row=5)
    ch.add_data(data, titles_from_data=True); ch.set_categories(cats)
    ch.width, ch.height = 18, 10
    return ch
ws.add_chart(school_chart(), "G2")
cs = wb.create_chartsheet("1 Schulen Diagrammblatt")
cs.add_chart(school_chart())

# 2. Sitzverteilung: 3D-Kreisdiagramm
ws = wb.create_sheet("2 Sitzverteilung")
title(ws, "Wahlergebnis / Sitzverteilung")
ws.append([]); ws.append(["Partei", "Sitze"])
for p, s in [("CVP", 88), ("FdP", 88), ("SPS", 88)]: ws.append([p, s])
pie = PieChart3D(); pie.title = "Sitzverteilung"
pie.add_data(Reference(ws, min_col=2, min_row=3, max_row=6), titles_from_data=True)
pie.set_categories(Reference(ws, min_col=1, min_row=4, max_row=6))
pie.dataLabels = DataLabelList(); pie.dataLabels.showPercent = True
pie.width, pie.height = 14, 9
ws.add_chart(pie, "D3")

# 3. Warenhaus Minor: Säulendiagramm
ws = wb.create_sheet("3 Minor")
title(ws, "Warenhaus Minor - Jahresumsätze")
ws.append([]); ws.append(["Jahr", "Umsatz (CHF)"])
for y, u in zip([1990, 1991, 1992, 1993, 1994], [10500000, 11000000, 10900000, 11400000, 11980000]):
    ws.append([y, u])
for row in ws.iter_rows(min_row=4, min_col=2, max_col=2):
    for c in row: c.number_format = '#,##0'
bc = BarChart(); bc.type = "col"; bc.title = "Warenhaus Minor - Jahresumsätze"
bc.y_axis.title = "CHF"; bc.x_axis.title = "Jahr"
bc.add_data(Reference(ws, min_col=2, min_row=3, max_row=8), titles_from_data=True)
bc.set_categories(Reference(ws, min_col=1, min_row=4, max_row=8))
bc.legend = None; bc.width, bc.height = 16, 9
ws.add_chart(bc, "D3")

# 4. Frauen im Nationalrat: Berechnung + gestapeltes Säulendiagramm
ws = wb.create_sheet("4 Frauenanteil")
title(ws, "Frauen im Nationalrat", "Quelle: BFS")
ws["A4"] = "Sitztotal"; ws["B4"] = 200
ws.append([])
ws.append(["", 1971, 1975, 1979, 1983, 1987, 1991])
ws.append(["Frauen", 11, 14, 21, 22, 28, 35])
ws.append(["Männer"] + [f"=$B$4-{c}7" for c in "BCDEFG"])
for c in ws[6]: c.font = Font(bold=True)
sc = BarChart(); sc.type = "col"; sc.grouping = "stacked"; sc.overlap = 100
sc.title = "Frauen und Männer im Nationalrat"; sc.y_axis.title = "Sitze"
sc.add_data(Reference(ws, min_col=1, max_col=7, min_row=7, max_row=8), from_rows=True, titles_from_data=True)
sc.set_categories(Reference(ws, min_col=2, max_col=7, min_row=6))
sc.width, sc.height = 16, 9
ws.add_chart(sc, "A11")

# 5. Verbund: Kombidiagramm (Säulen + Linien auf zweiter Achse)
ws = wb.create_sheet("5 Verbund")
title(ws, "Erwerbstätigkeit, Wachstum und Arbeitslosigkeit BRD 1970-1973",
      "Hinweis: Quelldaten enthalten nur 1970-1973, Titel nennt 1970-1986.")
ws.append([]); ws.append(["Jahr", "Erwerbstätige", "Wachstum BSP", "Arbeitslosenquote"])
for r in [[1970, 26560000, 0.0504, 0.0067], [1971, 26721000, 0.03, 0.0081],
          [1972, 26661000, 0.042, 0.0108], [1973, 26849000, 0.0469, 0.0118]]:
    ws.append(r)
for row in ws.iter_rows(min_row=4, max_row=7, min_col=3, max_col=4):
    for c in row: c.number_format = '0.00%'
bar = BarChart(); bar.title = "Erwerbstätige, Wachstum und Arbeitslosigkeit"
bar.add_data(Reference(ws, min_col=2, min_row=3, max_row=7), titles_from_data=True)
bar.set_categories(Reference(ws, min_col=1, min_row=4, max_row=7))
bar.y_axis.title = "Erwerbstätige"
line = LineChart()
line.add_data(Reference(ws, min_col=3, max_col=4, min_row=3, max_row=7), titles_from_data=True)
line.y_axis.axId = 200; line.y_axis.title = "Prozent"; line.y_axis.number_format = '0%'
line.y_axis.crosses = "max"
bar += line
bar.width, bar.height = 18, 10
ws.add_chart(bar, "F3")

# 6. Umsatz: Balkendiagramm
ws = wb.create_sheet("6 Umsatz")
title(ws, "Umsatz nach Produkt", "Quelle: Access-Abfrage „Abfrage6“")
ws.append([]); ws.append(["Bezeichnung", "Umsatz"])
data = [("Abkantmaschine", 250200), ("Bohrerset", 2611), ("Drehbank", 165600),
        ("Elektroschweissgerät", 3165.4), ("Fräse", 166400), ("Hammer 15 Kg", 590.2),
        ("Säge", 11770.2), ("Schleifmaschine", 111215), ("Ständerbohrmaschine", 180810),
        ("Winkelschleifer", 3124)]
for b, u in data: ws.append([b, u])
for row in ws.iter_rows(min_row=4, min_col=2, max_col=2):
    for c in row: c.number_format = '#,##0.00'
uc = BarChart(); uc.type = "bar"; uc.title = "Umsatz nach Produkt"
uc.add_data(Reference(ws, min_col=2, min_row=3, max_row=13), titles_from_data=True)
uc.set_categories(Reference(ws, min_col=1, min_row=4, max_row=13))
uc.legend = None; uc.width, uc.height = 16, 11
ws.add_chart(uc, "D3")

wb.save("/home/claude/kapitel-8/diagramme.xlsx")
print("saved")
