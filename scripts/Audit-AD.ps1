Import-Module ActiveDirectory -ErrorAction Stop
$ErrorActionPreference = 'Stop'
$base = 'OU=Pracownicy,OU=NOVATECH,DC=novatech,DC=test'
$expected = [ordered]@{ Ksiegowosc=10; Sprzedaz=20; Kadry=5; Logistyka=15 }
$result = foreach ($dept in $expected.Keys) {
    $ou = "OU=$dept,$base"
    $users = @(Get-ADUser -Filter * -SearchBase $ou -SearchScope OneLevel)
    $members = @(Get-ADGroupMember -Identity "GG_$dept" | Where-Object objectClass -eq 'user')
    $missing = @($users | Where-Object { $_.DistinguishedName -notin $members.DistinguishedName })
    $extra = @($members | Where-Object { $_.DistinguishedName -notin $users.DistinguishedName })
    [pscustomobject]@{
        Dzial=$dept; Plan=$expected[$dept]; Konta=$users.Count
        CzlonkowieGG=$members.Count; BrakujacyWGg=($missing.SamAccountName -join ', ')
        DodatkowiWGg=($extra.SamAccountName -join ', ')
    }
}
$result | Format-Table -AutoSize
Write-Host ('Laczna liczba kont w czterech OU: ' + ($result | Measure-Object Konta -Sum).Sum)
Get-ADUser -Filter 'Surname -eq "Mazur"' -Properties Department | Select-Object Name,SamAccountName,Department,DistinguishedName | Format-Table -AutoSize
foreach ($dept in $expected.Keys) {
    Write-Host "DL_${dept}_RW"
    Get-ADGroupMember -Identity "DL_${dept}_RW" | Select-Object Name,objectClass | Format-Table -AutoSize
}
Write-Host 'DL_Publiczny_RO'
Get-ADGroupMember -Identity 'DL_Publiczny_RO' | Select-Object Name,objectClass | Format-Table -AutoSize
