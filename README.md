# NOVATECH – IT Infrastructure Lab

Laboratorium infrastruktury IT fikcyjnego przedsiębiorstwa z czterema działami i docelowo 50 pracownikami. Projekt obejmuje Microsoft Hyper-V, Windows Server 2022 oraz Windows 10 Enterprise Evaluation.

![Architektura](diagrams/infrastructure.png)

## Zakres wdrożenia

| Obszar | Dokumentacja |
|---|---|
| Hyper-V i architektura | [Architektura](documentation/architecture.md) |
| DNS, DHCP i adresacja | [Sieć](documentation/network.md) |
| AD DS, OU, grupy, AGDLP | [Active Directory](documentation/active-directory.md) |
| SMB, NTFS i DFS | [Serwer plików](documentation/file-server.md) |
| GPO | [Zasady grupowe](documentation/group-policy.md) |
| IIS | [Intranet](documentation/intranet.md) |
| iSCSI | [Pamięć masowa](documentation/storage.md) |
| PowerShell | [Automatyzacja](documentation/automation.md) |
| Diagnostyka | [Rozwiązane problemy](documentation/troubleshooting.md) |

## Model organizacyjny i uprawnienia

![Struktura](diagrams/organization.png)

![AGDLP](diagrams/permissions-agdlp.png)

## Wyniki i ograniczenia

Potwierdzono członkostwo PC01 w domenie, konfigurację DHCP/DNS, mapowanie dysku K:, zagnieżdżenie grup księgowości, uprawnienia SMB/NTFS, dostęp oraz odmowę dostępu do udziałów, stronę IIS i podłączenie iSCSI 100 GB. Model organizacyjny zakłada 50 kont; aktualna liczebność wymaga ponownego audytu (na zrzutach księgowości jest 9 kont zamiast 10). Import masowy wykonano w laboratorium, ale bieżący stan wszystkich grup i końcowy raport nie zostały potwierdzone.

[Lista kontroli przed publikacją](documentation/verification.md) · [Zrzuty ekranu](screenshots/README.md) · [Skrypty](scripts/README.md)

Środowisko edukacyjne: jeden host fizyczny i dwie maszyny wirtualne. Nie wdrożono klastra, MPIO, redundantnej pamięci masowej ani pełnego rozwiązania backupu. Dane pracowników są fikcyjne. Zrzuty przedstawiają laboratorium, nie infrastrukturę pracodawcy.
