#$nr:    küsimuse number
#$param: mis parameetriga tegemist (võimalikult lühidalt)
#$sisu:  väljastatav sisu
function valjasta{
        param ($nr, $param, $sisu)
        $fail = ".\julia_priimae.out.txt"
        $aeg = Get-Date -Format "HH:mm:ss.fff"
        if($sisu -eq $null){
                $rida = "$nr.   $aeg    ${param}:       NULL"
                Write-Output $rida
                $rida | Out-File -FilePath $fail -Append
        }elseif($sisu.GetType().Name -eq "Object[]"){
                $rida = "$nr.   $aeg    ${param}:"
                Write-Output $rida $sisu
                $rida | Out-File -FilePath $fail -Append
                $sisu | Out-File -FilePath $fail -Append
        }else{
                $rida = "$nr.   $aeg    ${param}:       $sisu"
                Write-Output $rida
                $rida | Out-File -FilePath $fail -Append
        }
}

# Algusaeg, et lõpus arvutada skripti ajakulu
$aegA = Get-Date
Valjasta 0 "ALGUS" ("Aeg: "+(Get-Date -Format "dddd MM/dd/yyyy HH:mm K")+" Teostaja: Julia Priimäe")

# 1. Masina nimi, PowerShelli versioon ja Windowsi versioon
Valjasta 1 "host" (hostname)
# $PSVersionTable on süsteemne objekt, punktiga saab välja konkreetse välja
Valjasta 1 "PowerShell" $PSVersionTable.PSVersion
# Windowsi nimi ja versioon tulevad WMI klassist Win32_OperatingSystem
$os = Get-WmiObject Win32_OperatingSystem
Valjasta 1 "Windows" ($os.Caption + " " + $os.Version)

# 2. Võrgukonfiguratsioon
# Filter jätab alles ainult võrgukaardid, millel on IP-aadress
$vork = Get-WmiObject Win32_NetworkAdapterConfiguration -Filter "IPEnabled='True'" |
    Select-Object IPAddress, IPSubnet, DefaultIPGateway, DHCPEnabled, MACAddress |
    Format-List
Valjasta 2 "vork" $vork

# 3. Protsessor ja põhimälu
# Protsessori kirjeldus klassist Win32_Processor
Valjasta 3 "protsessor" (Get-WmiObject Win32_Processor).Name
# RAM klassist Win32_ComputerSystem, baidid teisendame GB-deks (1GB) ja ümardame
$ram = [math]::Round((Get-WmiObject Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
Valjasta 3 "RAM" "$ram GB"

# 4. Graafikakaart
# DriverDate on WMI kuupäevakujul, ConvertToDateTime teeb sellest loetava kuupäeva
$video = Get-WmiObject Win32_VideoController |
    Select-Object Name, DriverVersion,
        @{Name="DriverDate"; Expression={$_.ConvertToDateTime($_.DriverDate).ToString("dd.MM.yyyy")}},
        @{Name="Eraldusvoime"; Expression={"$($_.CurrentHorizontalResolution) x $($_.CurrentVerticalResolution)"}} |
    Format-List
Valjasta 4 "graafikakaart" $video

# 5. Kõvakettad
# Get-Disk näitab partitsioonitabelit (PartitionStyle = GPT/MBR) ja mahtu
$kettad = Get-Disk |
    Select-Object Number, FriendlyName, PartitionStyle,
        @{Name="Maht(GB)"; Expression={[math]::Round($_.Size / 1GB, 1)}} |
    Format-Table -AutoSize
Valjasta 5 "kettad" $kettad
# Measure-Object -Sum liidab kõikide ketaste mahud kokku
$kokku = [math]::Round((Get-Disk | Measure-Object -Property Size -Sum).Sum / 1GB, 1)
Valjasta 5 "kogumaht" "$kokku GB"
# Vaba ruum C:-kettal klassist Win32_LogicalDisk
$cvaba = [math]::Round((Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace / 1GB, 1)
Valjasta 5 "C vaba" "$cvaba GB"

# 6. PCI-siini seadmete draiverid (PDF-juhendi näide)
# Jätame alles seadmed, mille DeviceID algab "PCI"
$pci = Get-WmiObject -Class Win32_PnpSignedDriver |
    Where-Object {$_.DeviceID -like "PCI*"} |
    Select-Object Description, Manufacturer, DriverVersion |
    Sort-Object Description |
    Format-Table -AutoSize
Valjasta 6 "PCI draiverid" $pci

# 7. Kasutajad
# Format-List, et kõik neli välja mahuksid faili (tabel jääks liiga laiaks)
$kasutajad = Get-WmiObject Win32_UserAccount |
    Select-Object Name, Description, LocalAccount, Disabled |
    Format-List
Valjasta 7 "kasutajad" $kasutajad

# 8. Käimasolevate protsesside arv
# .Count loeb kokku, mitu protsessi Get-Process tagastas
Valjasta 8 "protsesse" (Get-Process).Count

# 9. 10 viimasena käivitatud protsessi
# Jätame välja protsessid, mille StartTime pole loetav,
# sorteerime uuemad ette ja võtame 10 esimest
$viimased = Get-Process |
    Where-Object {$_.StartTime} |
    Sort-Object StartTime -Descending |
    Select-Object -First 10 Name, Id, StartTime |
    Format-Table -AutoSize
Valjasta 9 "viimased protsessid" $viimased

# 10. Kuupäev ja kellaaeg kujul 16.05.2026 15:26:56
Valjasta 10 "kuupaev" (Get-Date -Format "dd.MM.yyyy HH:mm:ss")

# Kulunud aeg millisekundites (lõpuaeg miinus algusaeg)
$ajakulu = [math]::Round(((Get-Date) - $aegA).TotalMilliseconds)

Valjasta "*" "TEHTUD" "$ajakulu ms`n`n"