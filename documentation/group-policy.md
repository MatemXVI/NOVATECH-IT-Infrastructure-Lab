# Group Policy

## Zakres

GPO użytkowników są powiązane z OU `Pracownicy`. Na zrzucie widoczne są `GPO_Intranet` i zasada mapowania dysków. Zasada intranetu jest połączona z OU Pracownicy, z filtrem Authenticated Users.

![GPO](../screenshots/gpo/gpo-links.png)

## Mapowanie dysków

Założenie: Group Policy Preferences > Drive Maps, filtrowanie według członkostwa w grupie działowej. Plan liter: K: księgowość, S: sprzedaż, H: kadry, L: logistyka, P: publiczny. Zrzut klienta potwierdza K: oraz dostęp do jego zawartości, nie wszystkie mapowania ani konfigurację item-level targeting.

![Dyski](../screenshots/gpo/mapped-drives.png)

![Zawartość K:](../screenshots/gpo/mapped-drive-contents.png)

## Skrót intranetu

![Skrót](../screenshots/gpo/intranet-shortcut.png)

Dystrybucja skrótu została skonfigurowana w projekcie. Zrzut pokazuje wynik, a nie definicję preferencji. Weryfikacja: `gpresult /r` na PC01, kontrola ustawień Drive Maps i Shortcuts w GPMC. Zmiana członkostwa w grupach może wymagać ponownego logowania, nie tylko `gpupdate`.
