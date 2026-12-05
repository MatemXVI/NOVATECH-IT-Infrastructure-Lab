# Sieć, DNS i DHCP

## Adresacja potwierdzona zrzutami

| Parametr | Wartość |
|---|---|
| Podsieć | 192.168.0.0/24 |
| Maska | 255.255.255.0 |
| DC01 / DNS / DHCP | 192.168.0.1 |
| Pula DHCP | 192.168.0.10–192.168.0.100 |
| PC01 (dzierżawa) | 192.168.0.10 |
| Brama PC01 | brak |
| Sufiks domeny | novatech.test |

![Pula](../screenshots/dns-dhcp/dhcp-scope.png)

![Konfiguracja PC01](../screenshots/dns-dhcp/ipconfig.png)

## DNS

Strefa `novatech.test` zawiera rekordy A, w tym `dc01` i `intranet` wskazujące na 192.168.0.1. Istnieje strefa `_msdcs.novatech.test` i strefa odwrotna `0.168.192.in-addr.arpa`. Zrzut nazwany pierwotnie dns-reverse pokazuje wybraną strefę _msdcs, nie rekordy PTR. Nie potwierdza ich zawartości.

![DNS](../screenshots/dns-dhcp/dns-forward.png)

## Uzasadnienie

Klient domenowy korzysta z DNS kontrolera domeny, aby odnajdywać usługi AD. DHCP centralizuje przydział adresów. Brak bramy ogranicza komunikację klienta poza lokalną podsieć. Nie należy zmieniać ustawień hosta fizycznego tylko na potrzeby zrzutów.

## Weryfikacja

```powershell
ipconfig /all
nslookup dc01.novatech.test
nslookup 192.168.0.1
```

![nslookup](../screenshots/dns-dhcp/nslookup.png)

Powyższy zrzut ekranu wykazuje poprawnośc konfiguracji rekordu A i PTR w DNS,
