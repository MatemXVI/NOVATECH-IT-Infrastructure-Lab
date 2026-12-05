# Kontrola przed publikacją

## Najważniejsze otwarte punkty

1. Zliczyć konta w czterech OU. Księgowość ma na zrzucie 9 kont, a plan to 10. Sprawdzić Krzysztofa i Katarzynę Mazur oraz kolizję `k.mazur`. Nie usuwać ani nie nadpisywać istniejącego konta.
2. Sprawdzić wszystkie grupy GG/DL i odświeżyć zrzuty po ewentualnych poprawkach.
3. W Menedżerze przełączników wybrać przełącznik `Wewnętrzna` (nie Default Switch), potwierdzić nazwę i typ oraz sprawdzić przypisanie obu VM.
4. Zaznaczyć strefę odwrotną DNS i pokazać jej rekordy PTR. Zrzut opcji DHCP uzupełni konfigurację.
5. Otworzyć DFS Management, pokazać namespace, foldery i cele; sprawdzić dostęp przez pełną ścieżkę UNC.
6. Pokazać konfigurację Drive Maps z filtrowaniem wg grupy, wykonać `gpresult /r`.
7. Sprawdzić inicjatora iSCSI (Connected) i Zarządzanie dyskami PC01.
8. Uruchomić raport AD, dodać skrypty źródłowe i przykładowe raporty bez sekretów. Nie deklarować harmonogramu jako wdrożonego bez sprawdzenia.

## Polecenia odczytu

Na DC01 (PowerShell z modułem ActiveDirectory):

```powershell
Get-ADUser -Filter 'Surname -eq "Mazur"' -Properties Department | Select Name,SamAccountName,Department,DistinguishedName
Get-ADGroupMember GG_Ksiegowosc | Select Name,SamAccountName
Get-ADGroupMember DL_Ksiegowosc_RW | Select Name,objectClass
```

Na hoście Hyper-V:

```powershell
Get-VMSwitch | Select Name,SwitchType
Get-VMNetworkAdapter -VMName * | Select VMName,SwitchName
```

Wszystkie powyższe polecenia są odczytowe. Nie wykonują zmian w systemie.
