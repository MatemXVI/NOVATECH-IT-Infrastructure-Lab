# NOVATECH – IT Infrastructure Lab

Projekt wdrożenia infrastruktury informatycznej fikcyjnego przedsiębiorstwa zatrudniającego 50 pracowników. Środowisko laboratoryjne zostało zbudowane w oparciu o Microsoft Hyper-V, Windows Server 2022 oraz Windows 10 Pro.

Celem projektu było praktyczne wdrożenie usług domenowych, centralnego zarządzania użytkownikami, udostępniania zasobów, sieciowej pamięci masowej oraz automatyzacji zadań administracyjnych.

![Windows Server](https://img.shields.io/badge/Windows_Server-2022-0078D4) ![Hyper-V](https://img.shields.io/badge/Virtualization-Hyper--V-0078D4) ![PowerShell](https://img.shields.io/badge/Automation-PowerShell-5391FE) ![Environment](https://img.shields.io/badge/Environment-Lab-64748B)

## Projekt w liczbach

| Parametr | Wartość |
|---|---:|
| Konta pracowników | 50 |
| Działy przedsiębiorstwa | 4 |
| Maszyny wirtualne | 2 |
| Skrypty administracyjne | 2 |
| Domeny Active Directory | 1 |

## Architektura infrastruktury

```mermaid
flowchart TD
    H[Host fizyczny – Hyper-V] --> V[NOVATECH-LAN – Internal vSwitch]
    V --> S[Windows Server 2022]
    V --> C[Windows 10 Pro – klient domenowy]
    S --- A[AD DS / DNS / DHCP]
    S --- F[SMB / NTFS / DFS]
    S --- G[Group Policy]
    S --- I[IIS – intranet]
    S --- T[iSCSI Target]
    S --- P[PowerShell – automatyzacja]
    C -. Dostęp do zasobów .-> F
    C -. iSCSI Initiator .-> T
```

| Element | Konfiguracja |
|---|---|
| Platforma wirtualizacji | Microsoft Hyper-V |
| System serwerowy | Windows Server 2022 Standard Evaluation |
| System kliencki | Windows 10 Pro |
| Domena | `novatech.test` |
| Adres IP serwera | `192.168.0.1` |
| Sieć wirtualna | `NOVATECH-LAN` – Internal |
| Adresacja klienta | DHCP |

## Struktura przedsiębiorstwa

| Dział | Liczba pracowników |
|---|---:|
| Księgowość | 10 |
| Sprzedaż | 20 |
| Kadry | 5 |
| Logistyka | 15 |
| **Łącznie** | **50** |

Struktura Active Directory odzwierciedla podział organizacyjny przedsiębiorstwa. Konta użytkowników, komputerów i grup zostały rozdzielone na jednostki organizacyjne (OU).

## Zakres wdrożenia

| Obszar | Zrealizowane zadania |
|---|---|
| Hyper-V | Konfiguracja maszyn wirtualnych i przełącznika wewnętrznego |
| Active Directory Domain Services | Utworzenie domeny, jednostek OU, kont użytkowników i grup zabezpieczeń |
| DNS | Obsługa rozwiązywania nazw w domenie |
| DHCP | Automatyczne przydzielanie konfiguracji sieciowej |
| SMB i NTFS | Udostępnianie zasobów działowych i kontrola dostępu |
| DFS Namespace | Centralna przestrzeń nazw zasobów sieciowych |
| Group Policy | Mapowanie dysków sieciowych według przynależności do grup oraz dystrybucja skrótu do intranetu |
| IIS | Uruchomienie firmowego intranetu |
| iSCSI | Konfiguracja targetu, inicjatora i dysku dostępnego przez sieć |
| PowerShell | Masowe tworzenie kont na podstawie CSV oraz przygotowanie automatycznych raportów AD |

## Zarządzanie dostępem – AGDLP

Dostęp do zasobów działowych oparto na modelu **AGDLP** (Accounts, Global Groups, Domain Local Groups, Permissions). Uprawnienia do zasobów są przypisywane grupom, zamiast bezpośrednio poszczególnym użytkownikom.

```mermaid
flowchart LR
    A[Anna Kowalska] --> G[GG_Ksiegowosc]
    G --> D[DL_Ksiegowosc_RW]
    D --> P[NTFS: Modify]
```

Przykładowy scenariusz: pracownik księgowości otrzymuje dostęp do zasobów własnego działu poprzez członkostwo w odpowiednich grupach. Zasoby pozostałych działów są niedostępne bez dodatkowych uprawnień.

## Automatyzacja PowerShell

| Skrypt | Przeznaczenie |
|---|---|
| `Create-ADUsers.ps1` | Import pracowników z CSV, generowanie loginów, tworzenie kont w odpowiednich OU i przypisywanie grup |
| `Generate-ADReport.ps1` | Eksport użytkowników, komputerów, grup, członkostwa w grupach i jednostek OU do plików CSV |

Raporty są projektowane tak, aby każde uruchomienie zapisywało wyniki w osobnym katalogu oznaczonym datą i godziną. Harmonogram zadań Windows przewidziano do cyklicznego uruchamiania raportowania.

## Weryfikacja działania

W ramach laboratorium sprawdzono między innymi:

- Dołączenie stacji roboczej do domeny.
- Logowanie użytkownika domenowego.
- Automatyczne mapowanie dysków sieciowych.
- Dostęp do zasobu własnego działu oraz odmowę dostępu do zasobów innych działów na przykładzie konta księgowości.
- Dostęp do zasobu publicznego w trybie odczytu.
- Dystrybucję skrótu do intranetu przez GPO.
- Podłączenie dysku iSCSI do stacji roboczej.
- Masowe tworzenie użytkowników i weryfikację liczebności czterech działów.

## Diagnostyka i rozwiązywanie problemów

| Problem | Działania i rezultat |
|---|---|
| Problemy z usługami domenowymi po zmianie nazwy kontrolera domeny | Diagnostyka AD i DNS, następnie odbudowa środowiska. Dokładna przyczyna awarii nie została potwierdzona. |
| Brak dostępu do udziału sieciowego | Weryfikacja członkostwa w grupach i ponowne logowanie w celu odświeżenia tokenu dostępu. |
| Błędy podczas importowania pracowników | Izolacja problemu w PowerShell i wykrycie pustego wiersza przed nagłówkiem CSV. |
| Niezgodność nazw jednostek OU ze skryptem | Ujednolicenie nazw technicznych bez polskich znaków. |

## Dokumentacja repozytorium

Planowana organizacja materiałów:

| Katalog | Zawartość |
|---|---|
| `diagrams/` | Diagramy architektury, struktury organizacyjnej i uprawnień |
| `documentation/` | Dokumentacja konfiguracji usług oraz diagnostyki |
| `screenshots/` | Zrzuty konfiguracji i testów działania |
| `scripts/` | Skrypty PowerShell i przykładowe dane wejściowe |
| `reports/` | Przykładowe raporty Active Directory |

## Ograniczenia i dalszy rozwój

Projekt stanowi środowisko laboratoryjne, a nie infrastrukturę produkcyjną. Ze względu na ograniczone zasoby sprzętowe wiele ról serwerowych działa na jednej maszynie wirtualnej. Środowisko nie zapewnia wysokiej dostępności ani redundancji sprzętowej.

Możliwe kierunki rozbudowy:

- Kopie zapasowe i testy odtwarzania.
- Rozdzielenie ról serwerowych na osobne maszyny wirtualne.
- Wydzielona sieć dla ruchu iSCSI i konfiguracja MPIO.
- Drugi kontroler domeny oraz klaster Hyper-V.
- Rozbudowa walidacji danych i obsługi błędów w skryptach administracyjnych.

## Informacje o projekcie

Projekt edukacyjny ukierunkowany na administrację systemami Windows, infrastrukturę IT, wirtualizację oraz automatyzację. Nazwa przedsiębiorstwa i dane pracowników są fikcyjne. Projekt nie wykorzystuje danych infrastruktury rzeczywistych pracodawców.
