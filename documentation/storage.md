# Pamięć masowa – iSCSI

| Parametr | Stan potwierdzony |
|---|---|
| Target | iscsi-dysk |
| Serwer | DC01 |
| Plik | `C:\iSCSIVirtualDisks\LUN01.vhdx` |
| Pojemność logiczna | 100 GB |
| Inicjator | PC01 (IQN pc01.novatech.test) |
| Stan | Podłączono |

![Target](../screenshots/iscsi/iscsi-target.png)

![Rozmiar VHDX](../screenshots/iscsi/vhdx-size.png)

![Dysk I: na kliencie](../screenshots/gpo/mapped-drives.png)

Dysk iSCSI jest dostępny dla systemu klienta jako urządzenie blokowe, w odróżnieniu od udziału SMB udostępniającego pliki. Pojemność logiczna 100 GB znacznie przekracza rozmiar pliku VHDX w momencie wykonania zrzutu, co jest zgodne z dynamiczną alokacją. Należy monitorować wolną przestrzeń na woluminie hostującym VHDX: przydział logiczny nie tworzy fizycznej pojemności.

W projekcie nie skonfigurowano niezależnej macierzy SAN, klastra, MPIO ani dedykowanej sieci storage. Nie należy montować tego samego LUN z zapisem na wielu niezależnych hostach bez odpowiedniego systemu koordynacji dostępu.
