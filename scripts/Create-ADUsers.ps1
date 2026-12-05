Import-Module ActiveDirectory

$pracownicy = Import-Csv -Path "C:\Scripts\pracownicy.csv" -Delimiter ";" -Encoding UTF8

$haslo = Read-Host "Podaj haslo poczatkowe" -AsSecureString

foreach ($p in $pracownicy) {

    $login = ($p.Imie.Substring(0,1) + "." + $p.Nazwisko).ToLower()
    $upn = "$login@novatech.test"
    $nazwa = "$($p.Imie) $($p.Nazwisko)"
    $ou = "OU=$($p.Dzial),OU=Pracownicy,OU=NOVATECH,DC=novatech,DC=test"
    $grupa = "GG_$($p.Dzial)"

    if (Get-ADUser -Filter {SamAccountName -eq $login}) {
        Write-Host "Uzytkownik $login juz istnieje" -ForegroundColor Yellow
        continue
    }

    $parametry = @{
        Name = $nazwa
        GivenName = $p.Imie
        Surname = $p.Nazwisko
        DisplayName = $nazwa
        SamAccountName = $login
        UserPrincipalName = $upn
        Department = $p.Dzial
        Title = $p.Stanowisko
        Company = "NOVATECH"
        Path = $ou
        AccountPassword = $haslo
        Enabled = $true
        ChangePasswordAtLogon = $true
    }

    try {
        New-ADUser @parametry -ErrorAction Stop

        Add-ADGroupMember -Identity $grupa -Members $login -ErrorAction Stop
        Add-ADGroupMember -Identity "GG_WszyscyPracownicy" -Members $login -ErrorAction Stop

        Write-Host "Utworzono: $login" -ForegroundColor Green
    }
    catch {
        Write-Host "Blad podczas konfiguracji $login" -ForegroundColor Red
        Write-Host $_.Exception.Message
    }
}
