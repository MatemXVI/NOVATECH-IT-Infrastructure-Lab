# Diagnostyka i rozwiązane problemy

| Incydent | Objaw | Działania i wniosek |
|---|---|---|
| Zmiana nazwy DC po promocji | Problemy logowania i rozwiązywania nazw | Diagnostyka AD/DNS, następnie odbudowa środowiska. Dokładna przyczyna niepotwierdzona. Nazwę hosta najlepiej ustalić przed promocją; planować backup. |
| Brak dostępu do udziału | Użytkownik bez odpowiedniego tokenu grupowego | Sprawdzenie członkostwa i ponowne logowanie. Sam gpupdate nie zastępuje nowej sesji logowania. |
| Import CSV | Brak wartości kolumny Imie | Sprawdzenie danych wejściowych i usunięcie pustej linii przed nagłówkiem. |
| Niezgodne OU | Błąd ścieżki docelowej | Ujednolicenie nazw technicznych bez polskich znaków. |
| Brak dziesiątego konta księgowości | 9 kont i 9 członków GG na zrzutach | Otwarty problem. Podejrzenie kolizji k.mazur; sprawdzić rzeczywiste konta przed zmianami. |

Opis incydentów opiera się na przebiegu ćwiczeń i dostępnych zrzutach, a nie na kompletnym eksporcie logów zdarzeń.
