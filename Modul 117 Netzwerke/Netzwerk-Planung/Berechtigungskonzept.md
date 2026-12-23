# Berechtigungskonzept

Die Daten liegen auf `FS-01` unter `D:\Daten`. Der Fileserver stellt für jeden gemeinsamen und persönlichen Ordner eine eigene SMB-Freigabe bereit.

| Freigabe | Laufwerk | Vollzugriff | Lesen |
| --- | --- | --- | --- |
| `\\FS-01\Projekte` | P: | Alle fünf Mitarbeitenden | – |
| `\\FS-01\Termine` | T: | Arbeitsplatz 1 (Adrian) | Arbeitsplätze 2–5 |
| `\\FS-01\Abrechnungen` | A: | Arbeitsplätze 2 und 3 (Silvia und Monika) | – |
| Je ein persönlicher Ordner | H: | Die zugehörige Person | – |

Die Arbeitsplatznummern dienen hier der Zuordnung. Die Berechtigungen werden an **Benutzerkonten** gebunden und gelten damit auch bei der Anmeldung an einem anderen PC. Benutzernamen folgen dem Muster aus den ersten zwei Buchstaben des Vornamens und dem Nachnamen in Kleinbuchstaben, zum Beispiel `adamstutz`.

Ich vergebe die Rechte für gemeinsame Ordner über Gruppen und setze sie auf der SMB-Freigabe sowie auf dem NTFS-Ordner. Mitarbeitende ohne Eintrag erhalten keinen Zugriff. Die Serveradministration behält die für Betrieb und Wiederherstellung nötigen Rechte. A: wird nur den beiden berechtigten Personen verbunden, H: verweist je nach Konto auf den eigenen Ordner.

---

<div align="center">

**Author | Gresa Hisa**

</div>
