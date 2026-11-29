# Praktikum 11

# ülesanne 11 - 1:

Masin	Liides	IP / prefiks	netmask	network	broadcast
ruuter1	eth0	DHCP (NAT-võrgust)	–	–	–
ruuter1	eth1	192.168.21.1/24	255.255.255.0	192.168.21.0	192.168.21.255
ruuter2	eth0	192.168.21.2/24	255.255.255.0	192.168.21.0	192.168.21.255
ruuter2	eth1	192.168.22.65/26	255.255.255.192	192.168.22.64	192.168.22.127
klient	eth0	192.168.22.66/26	255.255.255.192	192.168.22.64	192.168.22.127



| Masin | Liides | IP / prefiks | Võrgumask | Võrguaadress | Leviaadress |
|---|---|---|---|---|---|
| ruuter1 | eth0 | DHCP (10.0.21.3/24) | – | – | – |
| ruuter1 | eth1 | 192.168.21.1/24 | 255.255.255.0 | 192.168.21.0 | 192.168.21.255 |
| ruuter2 | eth0 | 192.168.21.2/24 | 255.255.255.0 | 192.168.21.0 | 192.168.21.255 |
| ruuter2 | eth1 | 192.168.22.65/26 | 255.255.255.192 | 192.168.22.64 | 192.168.22.127 |
| klient | eth0 | 192.168.22.66/26 | 255.255.255.192 | 192.168.22.64 | 192.168.22.127 |


# ülesanne 11 - 2: 

Ruuter 1: 



<img width="356" height="413" alt="pingruuter1" src="https://github.com/user-attachments/assets/13f481fb-d9db-4c7d-a338-27a530fdde2b" />










Ruuter 2:



<img width="320" height="307" alt="pingruuter2" src="https://github.com/user-attachments/assets/40e7f8a1-e9af-48b1-9a59-3debaac822b2" />









Vastus küsimusele: ruuter 2 teab ainult kahte võrku, millega ta on otse ühendatud. Aadress 8.8.8.8 ei kuulu kumbagi neist ja ruuter2-l pole default route'i, mis ütleks kuhu tundmatud paketid saata. Seepärast ei tea ruuter2, kuhu paketti saata, ja annab vea " Network is unreachable".


# ülesanne 11 - 3:

Ilma NAT - ita saatsid ruuter2 ja klient omapaketid internetti oma privaatse IP -aadressiga ( nt 192.168.22.66). Internet ja Virtualboxi NAT - võrk ei tea, et need aadressid asuvad ruuter1 taga, seega ei leidnud vastusaketid teed tagasi ja läskid jaduma. NAT ( MASQUERADE) asendab väljuvate pakettide saatja aadressi ruuter1 enda välise aadressiga (10.0.21.3), mistõttu vastused tulevad ruuter1- le, kes saadab need edasi õigele sisevõrgu masinale. 


# ülesanne 11 - 4: 




<img width="320" height="307" alt="ülesanne 11-4" src="https://github.com/user-attachments/assets/81a6bac9-b12b-490a-9a65-d191b46b19e0" />

