# Praktikum 11


Operatsioonisüsteemide kursuse 11. praktikumis ehitasin Virtualboxis kolmest Linuxi virtuaalmasinast väikese võrgu. Andsin masinatele staatilised IP-aadressid ning kontrollisin käsuga ping, kas masinad on üksteisega ühenduses. Seejärel lisasin marsruudid ja lülitasin ruuterites sisse pakettide edastamise, et paketid liiguksid võrkude vahel. Masinas ruuter1 lülitasin sisse NAT-i, et vastused internetist jõuaksid tagasi. Lõpuks seadistasin kliendile DNS-i ja jälgisin käsuga mtr paketi teekonda läbi mõlema ruuteri internetti.



# ülesanne 11 - 1:

| Masin | Liides | IP / prefiks | Võrgumask | Võrguaadress | Leviaadress |
|---|---|---|---|---|---|
| ruuter1 | eth0 | DHCP (10.0.21.3/24) | – | – | – |
| ruuter1 | eth1 | 192.168.21.1/24 | 255.255.255.0 | 192.168.21.0 | 192.168.21.255 |
| ruuter2 | eth0 | 192.168.21.2/24 | 255.255.255.0 | 192.168.21.0 | 192.168.21.255 |
| ruuter2 | eth1 | 192.168.22.65/26 | 255.255.255.192 | 192.168.22.64 | 192.168.22.127 |
| klient | eth0 | 192.168.22.66/26 | 255.255.255.192 | 192.168.22.64 | 192.168.22.127 |




<img width="989" height="303" alt="Kuvatõmmis 2026-11-30 145209" src="https://github.com/user-attachments/assets/059a7a63-b0f3-4808-9f8d-e1d06c2368f0" />



# ülesanne 11 - 2: 

Ruuter 1: 



<img width="356" height="413" alt="pingruuter1" src="https://github.com/user-attachments/assets/13f481fb-d9db-4c7d-a338-27a530fdde2b" />










Ruuter 2:



<img width="320" height="307" alt="pingruuter2" src="https://github.com/user-attachments/assets/40e7f8a1-e9af-48b1-9a59-3debaac822b2" />









Vastus küsimusele: ruuter 2 teab ainult kahte võrku, millega ta on otse ühendatud. Aadress 8.8.8.8 ei kuulu kumbagi neist ja ruuter2-l pole default route'i, mis ütleks kuhu tundmatud paketid saata. Seepärast ei tea ruuter2, kuhu paketti saata, ja annab vea " Network is unreachable".


# ülesanne 11 - 3:

Ilma NAT - ita saatsid ruuter2 ja klient oma paketid internetti oma privaatse IP -aadressiga ( nt 192.168.22.66). Internet ja Virtualboxi NAT - võrk ei tea, et need aadressid on ruuter1 omad, seega ei leidnud vastuspaketid teed tagasi ja läksid jaduma. NAT ( MASQUERADE) asendab väljuvate pakettide saatja aadressi ruuter1 enda välise aadressiga (10.0.21.3), mistõttu vastused tulevad ruuter1- le, kes saadab need edasi õigele sisevõrgu masinale. 


# ülesanne 11 - 4: 




<img width="320" height="307" alt="ülesanne 11-4" src="https://github.com/user-attachments/assets/81a6bac9-b12b-490a-9a65-d191b46b19e0" />

