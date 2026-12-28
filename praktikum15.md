# Praktikum 15

Operatsioonisüsteemide kursuse 15. praktikumis lõin Azure'i pilves Windows 11 Pro virtuaalmasina, andsin sellele DNS-nime ja ühendusin sellega RDP, PowerShell Remotingu ja SSH kaudu. Pilvemasinasse paigaldasin WSL 2 koos Debianiga ja jõudsin oma arvutist ühe käsuga (ssh -J) läbi Windowsi otse Debiani käsureale, kus leidsin find ja grep abil repositooriumi paljude failide seast peidetud paroolid. Lõpuks uurisin kulusid: praktikum maksis 10,01 €, millest suurema osa moodustas ketas. 


# ülesanne 15-1:

<img width="1273" height="254" alt="ülesanne15-1o" src="https://github.com/user-attachments/assets/5b225e52-0267-4f82-9aaf-7456b2cde6d5" />




# ülesanne 15-2:


<img width="1074" height="491" alt="ülesanne15-2" src="https://github.com/user-attachments/assets/2637bed8-dbd5-419e-99c7-2d06092ea10d" />


# ülesanne 15-3:


<img width="949" height="559" alt="ülesanne15-3" src="https://github.com/user-attachments/assets/bcd57fc5-a4fc-441d-8966-d72fbc125f06" />


# ülesanne 15-4:


<img width="1907" height="1063" alt="image" src="https://github.com/user-attachments/assets/ce977957-1dbd-4f57-b1d6-ece9f6a0bea4" />


# ülesanne 15-5:

<img width="1304" height="782" alt="image" src="https://github.com/user-attachments/assets/2f91c4e4-9668-4ffd-aa96-91ecdf79f0d3" />


# ülesanne 15-6:
Skript:

```bash
git clone https://github.com/AndresNamm/accident.git
cd accident
find . -name "puhkus*.md" -size +0 -exec grep -H "" {} +
```
Käsk leidis paroolid `parool1` ja `parool2`. Mõlemad on failis `puhkus300.md`.


<img width="959" height="622" alt="image" src="https://github.com/user-attachments/assets/81780c1b-e19f-4a70-87e0-0156fe362804" />


# vabatahtlik ülesanne 15-7:

Praktikumi 15 tegemiseks kulus detsembris kokku 10,01 eurot. Suurema osa kulust moodustas ketas, mitte masina töötamine. Kui masin peatada ( Stop -> Stopped (deallocated)), lõpeb ainult arvutusaja arvestus, ketta ja avaliku IP-aadressi eest makstakse edasi. 

| Teenus | Kulu |
|---|---|
| Storage (Premium SSD ketas) | 8,25 € |
| Virtual Network (avalik IP-aadress) | 1,42 € |
| Virtual Machines (arvutusaeg) | 0,34 € |
| Bandwidth (võrguliiklus) | < 0,01 € |

<img width="952" height="475" alt="image" src="https://github.com/user-attachments/assets/1508299b-fe2f-4002-8060-82253836e04a" />
