# Serwer plików: SMB, NTFS, DFS

## Udziały

Na DC01 widoczne są udziały `Kadry`, `Ksiegowosc`, `Logistyka`, `Publiczny`, `Sprzedaz`, `Server`, `Test` oraz systemowe `NETLOGON` i `SYSVOL`. Zasoby działowe znajdują się w `C:\Shares`. Udziały testowe i systemowe nie są częścią modelu uprawnień działowych.

![Udziały](../screenshots/file-server-dfs/smb-shares.png)

## Uprawnienia

Dla `C:\Shares\Ksiegowosc` potwierdzono SMB: Authenticated Users – Zmień; NTFS: SYSTEM i Administrators – pełna kontrola, DL_Ksiegowosc_RW – Modyfikacja. Dziedziczenie jest wyłączone (przycisk włączenia dziedziczenia widoczny na zrzucie). Dostęp przez sieć podlega jednocześnie uprawnieniom udziału i NTFS.

![SMB](../screenshots/file-server-dfs/smb-permissions.png)

![NTFS](../screenshots/file-server-dfs/ntfs-permissions.png)

## Testy klienta

![Dostęp do Sprzedaz](../screenshots/file-server-dfs/access-allowed.png)

![Odmowa dostępu do Ksiegowosc](../screenshots/file-server-dfs/access-denied.png)

Zrzuty pokazują wejście do Sprzedaz i odmowę dla Ksiegowosc. Nie potwierdzają tożsamości zalogowanego użytkownika w tym momencie. Test zapisu i odczytu publicznego wymaga osobnego dowodu. Widoczność udziału nie oznacza dostępu do danych.

## DFS Namespace

DFS ma zapewniać logiczną przestrzeń nazw niezależną od fizycznych ścieżek udziałów. Zrzut klienta pokazuje `Serwer > Novatech_dane` i `.DFSFolderLink`; sam nie dowodzi poprawnej konfiguracji celów DFS ani dostępu przez domenową ścieżkę UNC. Należy sprawdzić konsolę DFS Management i właściwe ścieżki. Nie wdrażano DFS Replication.

![Zrzut klienta DFS](../screenshots/file-server-dfs/dfs-client.png)
