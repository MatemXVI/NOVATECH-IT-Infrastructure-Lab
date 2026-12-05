# Architektura infrastruktury

## Cel

Centralne zarządzanie tożsamością, zasobami plikowymi oraz usługami sieciowymi fikcyjnej firmy. Ograniczenia hosta uzasadniają konsolidację ról w jednej VM.

![Diagram](../diagrams/infrastructure.png)

| Element | Stan |
|---|---|
| Host | Microsoft Hyper-V |
| Serwer | DC01, Windows Server 2022 Standard Evaluation (wg konfiguracji projektu) |
| Klient | PC01, Windows 10 Enterprise Evaluation (widoczny na zrzutach) |
| Domena | novatech.test |
| Sieć | wewnętrzna; właściwa nazwa i przypisania kart do potwierdzenia |

DC01 pełni role AD DS, DNS, DHCP, serwera plików, IIS i iSCSI Target. PC01 korzysta z zasobów domeny i jest inicjatorem iSCSI. GPO zarządza ustawieniami użytkowników. Host ma dostęp do sieci typu Internal, w odróżnieniu od Private.

![Maszyny wirtualne](../screenshots/hyper-v/machines.png)

Brak drugiego hosta, niezależnej macierzy, HA i wydzielonej sieci iSCSI. Nie jest to projekt produkcyjny. Konfigurację vSwitch należy potwierdzić zgodnie z [listą kontroli](verification.md).
