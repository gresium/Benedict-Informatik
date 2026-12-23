# Namens- und Adressierungskonzept

Das Büro erhält das private IPv4-Netz **192.168.10.0/24** mit der Maske **255.255.255.0**, der Broadcast-Adresse **192.168.10.255** und dem Standardgateway **192.168.10.1**. Für dieses kleine Netz plane ich feste Adressen. DHCP bleibt im Büro-LAN deaktiviert. Der Router leitet DNS-Anfragen an die konfigurierten DNS-Server weiter; die Endgeräte verwenden **192.168.10.1** als DNS-Server.

| Gerätename | IPv4-Adresse | Aufgabe |
| --- | --- | --- |
| RTR-01 | 192.168.10.1 | Internetrouter und DNS-Weiterleitung |
| FS-01 | 192.168.10.10 | Fileserver |
| PC-BUERO-01 | 192.168.10.50 | Arbeitsplatz 1 |
| PC-BUERO-02 | 192.168.10.51 | Arbeitsplatz 2 |
| PC-BUERO-03 | 192.168.10.52 | Arbeitsplatz 3 |
| PC-BUERO-04 | 192.168.10.53 | Arbeitsplatz 4 |
| PC-BUERO-05 | 192.168.10.54 | Arbeitsplatz 5 |
| DR-BUERO-01 | 192.168.10.100 | Drucker 1 |
| DR-BUERO-02 | 192.168.10.101 | Drucker 2 |
| SW-CORE-01 | – | Zentraler Switch im Layer-2-Betrieb ohne Management-IP |

Gerätenamen bestehen aus Typ, bei Bedarf Standort oder Funktion und einer zweistelligen Nummer. Dabei steht `PC` für Arbeitsplatz-PCs, `DR` für Drucker, `FS` für Fileserver, `SW` für Switches und `RTR` für Router.

Für weitere Geräte reserviere ich **.11–.19** für Server, **.55–.79** für PCs und **.102–.119** für Drucker. Die WAN-Konfiguration richtet sich nach dem Internetanbieter.

---

<div align="center">

**Author | Gresa Hisa**

</div>
