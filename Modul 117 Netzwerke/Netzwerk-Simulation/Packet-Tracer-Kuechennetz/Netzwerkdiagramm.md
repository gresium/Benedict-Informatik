# Übung: Netzwerkdiagramm

## Aufgabenstellung

> Zeichnen Sie ein Netzwerkdiagramm, das folgendes darstellen soll:
> - Ein Netzwerk mit 6 PCs aufgeteilt in 2 Räume. In jedem Raum sind 3 PCs verbunden mit einem Switch. Daran ist jeweils auch ein Drucker angeschlossen.
> - Ein weiterer Switch verbindet die beiden Räume. Daran ist auch ein Router als Internetzugang angeschlossen.
> - Erstellen Sie ein Namenskonzept für die PCs und Drucker ("Kochrezept" für die Gerätenamen).
> - Beschriften Sie alle PCs und Drucker mit einem eindeutigen Namen und der fixen IP-Adresse. Auch der Router ist mit der IP-Adresse zu beschriften.
>
> Nutzen Sie entweder das Programm "draw.io" oder "Cisco Packet Tracer".

## Was ich umgesetzt habe

Ich habe das Diagramm in **Cisco Packet Tracer** gebaut, mit einem Namenskonzept rund um eine Küche ("Kochrezept"):

- **2 Räume** ("Kuche1" / "Kuche2"), jeder mit einem eigenen **Access-Switch** (Cisco 2950-24).
- In jedem Raum hängen **3 PCs** (Chef1–3 bzw. Chef4–6) und **1 Drucker** (Chefhelfer1 bzw. Chefhelfer2) per Straight-through-Kabel am jeweiligen Switch.
- Ein dritter Switch ("Lager") verbindet die beiden Raum-Switches über Crossover-Kabel (Switch-zu-Switch).
- An diesem zentralen Switch hängt der **Router** ("Kochrezept", Cisco 1841) als Internetzugang, per Straight-through-Kabel.
- **Namenskonzept:** Alle Geräte sind nach dem Küchen-Thema benannt — Köche (PCs), Chefhelfer (Drucker), Küche/Lager (Switches) und Kochrezept (Router).
- **IP-Adressierung:** Alle Geräte liegen im Netz 192.168.1.0 mit der Subnetzmaske 255.255.255.0. Router: .1, PCs: .11 bis .16, Drucker: .21 und .22. Die Switches arbeiten auf Layer 2 und brauchen für die Weiterleitung keine IP-Adresse.

## Geräte- und IP-Übersicht

| Gerät | Typ | Raum / Rolle | Port | IP-Adresse |
|---|---|---|---|---|
| Chef1 | PC | Raum 1 | Fa0 → Kuche1 Fa0/1 | 192.168.1.11 |
| Chef2 | PC | Raum 1 | Fa0 → Kuche1 Fa0/2 | 192.168.1.12 |
| Chef3 | PC | Raum 1 | Fa0 → Kuche1 Fa0/3 | 192.168.1.13 |
| Chefhelfer1 | Drucker | Raum 1 | Fa0 → Kuche1 Fa0/4 | 192.168.1.21 |
| Kuche1 | Switch (2950-24) | Raum 1 | Fa0/5 → Lager Fa0/2 (Crossover) | – (Layer 2) |
| Chef4 | PC | Raum 2 | Fa0 → Kuche2 Fa0/3 | 192.168.1.14 |
| Chef5 | PC | Raum 2 | Fa0 → Kuche2 Fa0/2 | 192.168.1.15 |
| Chef6 | PC | Raum 2 | Fa0 → Kuche2 Fa0/1 | 192.168.1.16 |
| Chefhelfer2 | Drucker | Raum 2 | Fa0 → Kuche2 Fa0/4 | 192.168.1.22 |
| Kuche2 | Switch (2950-24) | Raum 2 | Fa0/5 → Lager Fa0/1 (Crossover) | – (Layer 2) |
| Lager | Switch (2950-24), zentral | verbindet beide Räume | Fa0/3 → Kochrezept Fa0/0 | – (Layer 2) |
| Kochrezept | Router (1841) | Internetzugang | Fa0/0 → Lager Fa0/3 | 192.168.1.1 |

## Diagramm

Siehe `Netzwerkdiagramm.png`.

**Legende:**
- durchgezogene Linie = Straight-through-Kabel (Endgerät ↔ Switch, Switch ↔ Router)
- gestrichelte Linie = Crossover-Kabel (Switch ↔ Switch)

---

<div align="center">

**Author / Gresa Hisa**

</div>
