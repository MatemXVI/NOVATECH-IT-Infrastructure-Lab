# Active Directory Domain Services

Domena `novatech.test` odwzorowuje cztery działy przedsiębiorstwa. OU oddzielają typy obiektów i umożliwiają celowane stosowanie GPO; nie przyznają automatycznie dostępu do plików.

```text
novatech.test
└── NOVATECH
    ├── Administracja
    ├── Grupy
    │   ├── Dzialy
    │   └── Uprawnienia
    ├── Komputery
    │   ├── Kadry
    │   ├── Ksiegowosc (PC01)
    │   ├── Logistyka
    │   └── Sprzedaz
    ├── KontaNieaktywne
    ├── Pracownicy
    │   ├── Kadry
    │   ├── Ksiegowosc
    │   ├── Logistyka
    │   └── Sprzedaz
    └── Serwery
```

![OU](../screenshots/active-directory/ou-structure.png)

| Dział | Plan kont |
|---|---:|
| Ksiegowosc | 10 |
| Sprzedaz | 20 |
| Kadry | 5 |
| Logistyka | 15 |

Zrzuty pokazują 9 kont w OU Ksiegowosc oraz 9 członków GG_Ksiegowosc. Brakuje prawdopodobnie Krzysztofa Mazura; generator loginu może kolidować z Katarzyną Mazur (`k.mazur`). To hipoteza do sprawdzenia, nie potwierdzona przyczyna.

![Konta księgowości](../screenshots/active-directory/accounting-users.png)

## AGDLP

Grupy globalne (GG) opisują role organizacyjne, lokalne domenowe (DL) – uprawnienia do zasobów. NTFS odwołuje się do grupy DL, dzięki czemu zmiany kadrowe nie wymagają edycji ACL.

![Model](../diagrams/permissions-agdlp.png)

![GG](../screenshots/active-directory/global-membership.png)

![DL](../screenshots/active-directory/domain-local-membership.png)

Potwierdzono zagnieżdżenie `GG_Ksiegowosc` w `DL_Ksiegowosc_RW`. Pozostałe grupy działowe i DL są widoczne na listach; ich pełne członkostwo wymaga audytu. Docelowo `GG_WszyscyPracownicy` należy do `DL_Publiczny_RO`, a odpowiednie GG do pozostałych DL działowych. Nazwy techniczne OU i grup bez polskich znaków ułatwiają automatyzację.
