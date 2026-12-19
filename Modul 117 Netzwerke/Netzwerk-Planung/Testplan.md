# Testplan

Die Tests werden nach dem Aufbau mit den jeweiligen Benutzerkonten durchgeführt. Datum, beobachtetes Ergebnis und Status werden bei der Abnahme eingetragen.

| Nr. | Test | Erwartetes Ergebnis | Status |
| ---: | --- | --- | --- |
| 1 | Kabel und Link-LEDs am Switch prüfen | Neun LAN-Verbindungen aktiv | Offen |
| 2 | IPv4-Konfiguration jedes PCs mit `ipconfig /all` prüfen | Eindeutige Adresse gemäss Konzept, Maske /24 und Gateway 192.168.10.1 | Offen |
| 3 | Von jedem PC Gateway und Fileserver prüfen | Gateway erreichbar, SMB-Verbindung zu FS-01 auf TCP-Port 445 möglich | Offen |
| 4 | Von jedem PC eine externe Website per HTTPS aufrufen | DNS-Auflösung und Internetzugang funktionieren | Offen |
| 5 | Von einem Arbeitsplatz je eine Testseite drucken | Beide Netzwerkdrucker geben die Testseite aus | Offen |
| 6 | In Projekte mit allen fünf Konten eine Testdatei erstellen, ändern und löschen | Alle fünf Konten können die Aktionen ausführen | Offen |
| 7 | Termine mit allen fünf Konten lesen und eine Testdatei erstellen | Alle können lesen; nur Adrian kann schreiben | Offen |
| 8 | Abrechnungen mit allen fünf Konten öffnen und eine Testdatei ändern | Silvia und Monika können schreiben; die übrigen drei Konten erhalten keinen Zugriff | Offen |
| 9 | Mit jedem Konto den eigenen und fremde persönliche Ordner öffnen | Eigener Ordner beschreibbar; fremde persönliche Ordner gesperrt | Offen |
| 10 | Eine gesicherte Testdatei an einen separaten Ort wiederherstellen | Datei lässt sich öffnen und entspricht dem gesicherten Inhalt | Offen |

---

<div align="center">

**Author / Gresa Hisa**

</div>
