# Intranet – Internet Information Services

W IIS na DC01 uruchomiono Default Web Site dostępny dla klienta przez `http://intranet.novatech.test`. DNS kieruje nazwę na 192.168.0.1. Strona domyślna IIS potwierdza działanie serwera WWW; nie jest to gotowa aplikacja intranetowa.

![IIS](../screenshots/iis/iis-manager.png)

Użytkownik może mieć dostęp do intranetu przez skrót na Pulpicie. 

![IIS](../screenshots/gpo/intranet-shortcut.png)

![Klient](../screenshots/iis/intranet-client.png)

Połączenie HTTP nie jest szyfrowane (widoczne ostrzeżenie przeglądarki). HTTPS, uwierzytelnianie i treść biznesowa nie zostały wdrożone ani zweryfikowane. W produkcji wymagałyby osobnego projektu.
