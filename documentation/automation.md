# Automatyzacja PowerShell

Pierwotnie w OU znajdowało się łacznie 8 użytkowników stworzonych ręcznie, po dwóch na każdy dział. Wykorzystanie automatyzacji za pomocą PowerShellu zwiększyło liczbę kont do 49.

Import pracowników z CSV z separatorem średnikowym pozwala tworzyć konta w odpowiednich OU i przypisywać grupy działowe. Pierwotny skrypt generował login jako pierwszą literę imienia i nazwisko. Wykonanie importu potwierdzono podczas ćwiczeń; zrzuty nie potwierdzają wszystkich kont ani końcowego raportu.

## Ryzyka wykryte w projekcie

- Pusty wiersz przed nagłówkiem CSV powodował niepoprawne nazwy kolumn.
- Rozbieżność nazwy OU i nazwy działu powodowała błędy ścieżek LDAP.
- Generator może tworzyć identyczne loginy dla dwóch osób (np. Katarzyna i Krzysztof Mazur).
- Utworzenie konta i dodanie go do grup to odrębne operacje. Błąd w połowie procesu wymaga audytu członkostwa.

## Skrypty

W katalogu `scripts` znajduje się przygotowany do weryfikacji skrypt audytu tylko do odczytu. Nie jest to dowód jego uruchomienia. Oryginalny skrypt importu oraz skrypt raportowania należy skopiować z faktycznego środowiska po przeglądzie kodu i usunięciu sekretów. Harmonogram zadań pozostaje niepotwierdzony.

[Lista kontroli](verification.md)
