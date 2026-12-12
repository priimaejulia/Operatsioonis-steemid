# Praktikum nr 13

Operatsioonisüsteemide kursuse 13. praktikumis kirjutasin Linuxi käsureaskripte. Lisaks kasutasin tehisaru: Gemini lahendas 7. ülesande, ShellCheckiga parandasin vigase skripti ja Ollamaga käivitasin oma virtuaalmasinas lokaalse keelemudeli. 


# ülesanded 13-1 kuni 13-3:

<img width="548" height="570" alt="ülesanne 13-1" src="https://github.com/user-attachments/assets/64beeef2-3d09-4c1d-b006-718a6f44c543" />

Skript: 

```bash
#!/bin/sh
echo "Tere, tali!!"

if [ -n "$1" ]; then
    echo "Tere, $1!"
fi

echo "Sisesta oma nimi:"
read -r nimi
echo "Sisesta oma eriala:"
read -r eriala
echo "Sisesta oma matriklinumber:"
read -r matrikkel

echo ""
echo "Nimi: $nimi"
echo "Eriala: $eriala"
echo "Matriklinumber: $matrikkel"
```

# ülesanne 13-4

<img width="638" height="717" alt="ülesanne 13-4" src="https://github.com/user-attachments/assets/7f2ecc68-2fb2-4f98-9506-d90ac94c1207" />

Skript:

```bash
#!/bin/bash

laiend1=".$1"
laiend2=".$2"

for i in *
do
    if [ "${i##*.}" = "$1" ]; then
        mv "$i" "${i/%$laiend1/$laiend2}"
        echo "$i -> ${i/%$laiend1/$laiend2}"
    fi
done
```




# ülesanne 13-5


<img width="958" height="559" alt="ülesanne13-5" src="https://github.com/user-attachments/assets/bce72901-002c-4e44-baf9-c874167b2a41" />


Skript:
```bash
#!/bin/bash

IFS=$'\n'

for line in $(ps -A)
do
     pid=$(echo " "$line | tr -s ' ' | cut -d ' ' -f2)
     nimi=$(echo " "$line | tr -s ' ' | cut -d ' ' -f5)
     if [ "$nimi" = "$1" ]; then
          echo "PID: $pid  Nimi: $nimi"
     fi
done
```




# ülesanne 13-6


<img width="535" height="357" alt="ülesanne13-6" src="https://github.com/user-attachments/assets/d42c61dc-0012-4546-af79-49edfe57ef9d" />


Skript: 

```bash
#!/bin/bash

aste () {
    alus=$1
    astendaja=$2
    tulemus=1
    i=0
    while [ "$i" -lt "$astendaja" ]; do
        tulemus=$((tulemus * alus))
        i=$((i + 1))
    done
    echo "$tulemus"
}

echo "9^5 = $(aste 9 5)"
```



# ülesanne 13-7

<img width="950" height="593" alt="ülesanne13-7a" src="https://github.com/user-attachments/assets/93edc600-19b9-46b7-a0d8-75dfd685c64c" />

<img width="953" height="592" alt="ülesanne13-7b" src="https://github.com/user-attachments/assets/035253e1-3111-434c-a234-5142938b026a" />



# ülesanne 13-8


<img width="597" height="461" alt="ülesanne 18-8" src="https://github.com/user-attachments/assets/e714e021-fb9b-41ab-8ea4-297cc5da74a4" />


# ülesanne 13-9 





<img width="640" height="461" alt="ülesanne 13-9" src="https://github.com/user-attachments/assets/a2f2f319-acae-453c-a668-fbcc93dd9015" />





<img width="739" height="681" alt="ülesanne 13 9bb" src="https://github.com/user-attachments/assets/f2f347e4-82a6-4819-b7f7-faba8a9c961d" />




