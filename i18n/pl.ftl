### Polish translations for com.mitchellh.ghostty package
### Polskie tłumaczenia dla pakietu com.mitchellh.ghostty.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Bartosz Sokorski <b.sokorski@gmail.com>, 2025.
### trag1c <dev@jakubr.me>, 2025.
### Rayzerrek <rayserrek@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Twórcy { -app-name }

global-keybind-unavailable = Globalny skrót klawiszowy jest niedostępny
    .revoked = Skrót klawiszowy został unieważniony przez system.
    .denied = Skrót klawiszowy został odrzucony przez system.

export-io-events-dialog = Wyeksportuj zdarzenia IO terminala
    .accept = Eksportuj
    .cancel = Anuluj

config-editor-window-title = Edytowanie pliku konfiguracyjnego { $path }

clipboard-confirm-dialog = Udziel dostępu do schowka
    .deny = Odmów
    .allow = Zezwól
    .write-body = Aplikacja próbuje zapisać dane w schowku. Poniżej widzisz jego aktualną zawartość.
    .read-body = Aplikacja próbuje odczytać zawartość schowka. Poniżej widzisz jego aktualną zawartość.
    .unsafe-paste-heading = Uwaga: potencjalnie niebezpieczne wklejenie ze schowka
    .unsafe-paste-body = Wklejenie tego tekstu do terminala może być niebezpieczne, ponieważ może spowodować wykonanie poleceń.
    .remember = Zapamiętaj wybór dla tego podziału
    .remember-hint = Wczytaj konfigurację ponownie, aby znów wyświetlić ten komunikat

close-confirm-dialog =
    { $target ->
        [app] Zakończyć { -app-name }?
        [tab] Zamknąć kartę?
        [window] Zamknąć okno?
       *[surface] Zamknąć podział?
    }
    .body =
        { $target ->
            [app] Wszystkie sesje terminala zostaną zakończone.
            [tab] Wszystkie sesje terminala w tej karcie zostaną zakończone.
            [window] Wszystkie sesje terminala w tym oknie zostaną zakończone.
           *[surface] Proces działający w tym podziale zostanie zakończony.
        }
    .cancel = Anuluj
    .close = Zamknij

command-palette =
    .placeholder = Wykonaj polecenie…
    .focus = Przejdź do: { $title }
    .untitled = Bez tytułu

command-finished-notification =
    .finished = Polecenie zakończone
    .succeeded = Polecenie wykonane pomyślnie
    .failed = Polecenie nie powiodło się

child-exited-banner =
    .succeeded = Polecenie wykonane pomyślnie
    .failed = Polecenie nie powiodło się
    .close = Zamknij

config-errors-dialog = Błędy konfiguracji
    .body = Konfiguracja zawiera błędy. Sprawdź je poniżej, a następnie wczytaj konfigurację ponownie lub zignoruj błędy.
    .ignore = Zignoruj
    .reload = Wczytaj konfigurację ponownie

debug-warning = ⚠️ Używasz wersji { -app-name } do debugowania! Wydajność będzie obniżona.

inspector-window = Inspektor terminala { -app-name }

search-overlay =
    .placeholder = Znajdź…
    .previous = Poprzednie dopasowanie
    .next = Następne dopasowanie
    .close = Zamknij

surface-error-page = O nie!
    .description = Nie można uzyskać kontekstu OpenGL do renderowania.

surface-read-only = Tylko do odczytu
    .tooltip = Ten terminal działa w trybie tylko do odczytu. Nadal możesz przeglądać, zaznaczać i przewijać zawartość, ale wprowadzane dane nie będą przesyłane do działającej aplikacji.

surface-context-menu =
    .copy = Kopiuj
    .paste = Wklej
    .notify-on-next-command-finish = Powiadom o zakończeniu następnego polecenia
    .clear = Wyczyść
    .reset = Zresetuj
    .split = Podział
    .change-title = Zmień tytuł…
    .split-up = Podziel w górę
    .split-down = Podziel w dół
    .split-left = Podziel w lewo
    .split-right = Podziel w prawo
    .close-split = Zamknij podział
    .tab = Karta
    .change-tab-title = Zmień tytuł karty…
    .new-tab = Nowa karta
    .close-tab = Zamknij kartę
    .window = Okno
    .change-window-title = Zmień tytuł okna…
    .new-window = Nowe okno
    .close-window = Zamknij okno
    .config = Konfiguracja
    .open-config = Otwórz konfigurację w systemowym edytorze
    .open-config-new-window = Otwórz konfigurację w nowym oknie
    .reload-config = Wczytaj konfigurację ponownie

tab-color-dialog = Kolor karty
    .cancel = Anuluj
    .none = Żaden
    .blue = Niebieski
    .teal = Morski
    .green = Zielony
    .yellow = Żółty
    .orange = Pomarańczowy
    .red = Czerwony
    .pink = Różowy
    .purple = Fioletowy
    .slate = Łupkowy

title-dialog =
    { $target ->
        [tab] Zmień tytuł karty
        [window] Zmień tytuł okna
       *[surface] Zmień tytuł terminala
    }
    .body = Pozostaw puste, by przywrócić domyślny tytuł.
    .cancel = Anuluj
    .ok = OK

window-header =
    .new-tab = Nowa karta
    .new-split = Nowy podział
    .view-open-tabs = Zobacz otwarte karty
    .main-menu = Menu główne

window-toast =
    .config-reloaded = Ponownie wczytano konfigurację
    .copied = Skopiowano do schowka
    .cleared = Wyczyszczono schowek

window-split-menu =
    .split-up = Podziel w górę
    .split-down = Podziel w dół
    .split-left = Podziel w lewo
    .split-right = Podziel w prawo

window-main-menu =
    .copy = Kopiuj
    .paste = Wklej
    .change-window-title = Zmień tytuł okna…
    .new-window = Nowe okno
    .close-window = Zamknij okno
    .change-tab-title = Zmień tytuł karty…
    .new-tab = Nowa karta
    .close-tab = Zamknij kartę
    .split = Podział
    .change-title = Zmień tytuł…
    .split-up = Podziel w górę
    .split-down = Podziel w dół
    .split-left = Podziel w lewo
    .split-right = Podziel w prawo
    .clear = Wyczyść
    .reset = Zresetuj
    .command-palette = Paleta poleceń
    .terminal-inspector = Inspektor terminala
    .config = Konfiguracja
    .open-config = Otwórz konfigurację w systemowym edytorze
    .open-config-new-window = Otwórz konfigurację w nowym oknie
    .reload-config = Wczytaj konfigurację ponownie
    .about = O { -app-name }
    .quit = Zakończ

window-tab-menu =
    .change-tab-title = Zmień tytuł karty…
    .change-tab-color = Zmień kolor karty…

command-reset = Zresetuj terminal
    .description = Zresetuj terminal do czystego stanu.

command-copy-to-clipboard-mixed = Skopiuj do schowka
    .description = Skopiuj zaznaczony tekst do schowka jako zwykły tekst oraz z zachowaniem formatowania.

command-copy-to-clipboard-plain = Skopiuj zaznaczenie jako zwykły tekst do schowka
    .description = Skopiuj zaznaczony tekst do schowka jako zwykły tekst.

command-copy-to-clipboard-vt = Skopiuj zaznaczenie z sekwencjami ANSI do schowka
    .description = Skopiuj zaznaczony tekst do schowka jako sekwencje ucieczki ANSI.

command-copy-to-clipboard-html = Skopiuj zaznaczenie jako HTML do schowka
    .description = Skopiuj zaznaczony tekst do schowka jako HTML.

command-copy-url-to-clipboard = Skopiuj URL do schowka
    .description = Skopiuj URL pod kursorem do schowka.

command-copy-title-to-clipboard = Skopiuj tytuł terminala do schowka
    .description = Skopiuj tytuł terminala do schowka. To polecenie nie zostanie wykonane jeśli terminal nie ma ustawionego tytułu.

command-paste-from-clipboard = Wklej ze schowka
    .description = Wklej zawartość głównego schowka.

command-paste-from-selection = Wklej z zaznaczenia
    .description = Wklej zawartość schowka zaznaczenia.

command-start-search = Rozpocznij wyszukiwanie
    .description = Rozpocznij wyszukiwanie (jeśli nie jest już aktywne).

command-search-selection = Szukaj zaznaczenia
    .description = Rozpocznij wyszukiwanie obecnie zaznaczonego tekstu.

command-end-search = Zakończ wyszukiwanie
    .description = Zakończ obecne wyszukiwanie (jeśli trwa) i ukryj wszelkie elementy GUI.

command-navigate-search-next = Następny wynik wyszukiwania
    .description = Przeskocz do następnego wyniku wyszukiwania (jeśli taki jest).

command-navigate-search-previous = Poprzedni wynik wyszukiwania
    .description = Przeskocz do poprzedniego wyniku wyszukiwania (jeśli taki jest).

command-increase-font-size = Zwiększ rozmiar czcionki
    .description = Zwiększ rozmiar czcionki o 1 punkt.

command-decrease-font-size = Zmniejsz rozmiar czcionki
    .description = Zmniejsz rozmiar czcionki o 1 punkt.

command-reset-font-size = Zresetuj rozmiar czcionki
    .description = Zresetuj rozmiar czcionki do domyślnego.

command-clear-screen = Wyczyść ekran
    .description = Wyczyść ekran i historię przewijania.

command-select-all = Zaznacz wszystko
    .description = Zaznacz cały tekst na ekranie.

command-scroll-to-top = Przewiń do góry
    .description = Przewiń do góry ekranu.

command-scroll-to-bottom = Przewiń do dołu
    .description = Przewiń do dołu ekranu.

command-scroll-to-selection = Przewiń do zaznaczenia
    .description = Przewiń do zaznaczonego tekstu.

command-scroll-page-up = Przewiń o stronę w górę
    .description = Przewiń ekran w górę o jedną stronę.

command-scroll-page-down = Przewiń o stronę w dół
    .description = Przewiń ekran w dół o jedną stronę.

command-write-screen-file-copy = Zapisz ekran do pliku tymczasowego i skopiuj ścieżkę
    .description = Zapisz zawartość ekranu do pliku tymczasowego i skopiuj jego ścieżkę do schowka.

command-write-screen-file-paste = Zapisz ekran do pliku tymczasowego i wklej ścieżkę
    .description = Zapisz zawartość ekranu do pliku tymczasowego i wklej jego ścieżkę.

command-write-screen-file-open = Zapisz ekran do pliku tymczasowego i otwórz
    .description = Zapisz zawartość ekranu do pliku tymczasowego i otwórz go.

command-write-screen-file-copy-html = Zapisz ekran jako HTML do pliku tymczasowego i skopiuj ścieżkę
    .description = Zapisz zawartość ekranu jako HTML do pliku tymczaswego i skopiuj jego ścieżkę do schowka.

command-write-screen-file-paste-html = Zapisz ekran jako HTML do pliku tymczasowego i wklej ścieżkę
    .description = Zapisz zawartość ekranu jako HTML do pliku tymczasowego i wklej jego ścieżkę.

command-write-screen-file-open-html = Zapisz ekran jako HTML do tymczasowego pliku i otwórz
    .description = Zapisz zawartość ekranu jako HTML do pliku tymczasowego i otwórz go.

command-write-screen-file-copy-vt = Zapisz ekran jako sekwencje ANSI do pliku tymczasowego i otwórz
    .description = Zapisz zawartość ekranu jako sekwencje ucieczki ANSI do pliku tymczasowego i skopiuj jego ścieżkę do schowka.

command-write-screen-file-paste-vt = Zapisz zawartość ekranu jako ANSI do pliku tymczasowego i wklej ścieżkę
    .description = Zapisz zawartość ekranu jako sekwencje ucieczki ANSI do pliku tymczasowego i wklej jego ścieżkę.

command-write-screen-file-open-vt = Zapisz ekran jako sekwencje ANSI do pliku tymczasowego i otwórz
    .description = Zapisz zawartość ekranu jako sekwencje ucieczki ANSI do pliku tymczasowego i otwórz go.

command-write-selection-file-copy = Zapisz zaznaczenie do pliku tymczasowego i skopiuj ścieżkę
    .description = Zapisz zaznaczenie do pliku tymczasowego i skopiuj jego ścieżkę do schowka.

command-write-selection-file-paste = Zapisz zaznaczenie do pliku tymczasowego i wklej ścieżkę
    .description = Zapisz zaznaczenie do pliku tymczasowego i wklej jego ścieżkę.

command-write-selection-file-open = Zapisz zaznaczenie do pliku tymczasowego i otwórz
    .description = Zapisz zaznaczenie do pliku tymczasowego i otwórz go.

command-write-selection-file-copy-html = Zapisz zaznaczenie jako HTML do pliku tymczasowego i skopiuj ścieżkę
    .description = Zapisz zaznaczenie jako HTML do pliku tymczasowego i skopiuj jego ścieżkę do schowka.

command-write-selection-file-paste-html = Zapisz zaznaczenie jako HTML do pliku tymczasowego i wklej ścieżkę
    .description = Zapisz zaznaczenie jako HTML do pliku tymczasowego i wklej jego ścieżkę.

command-write-selection-file-open-html = Zapisz zaznaczenie jako HTML do pliku tymczasowego i otwórz
    .description = Zapisz zaznaczenie jako HTML do pliku tymczasowego i otwórz go.

command-write-selection-file-copy-vt = Zapisz zaznaczenie jako sekwencje ANSI do pliku tymczasowego i skopiuj ścieżkę
    .description = Zapisz zaznaczenie jako sekwencje ucieczki ANSI do pliku tymczasowego i skopiuj jego ścieżkę do schowka.

command-write-selection-file-paste-vt = Zapisz zaznaczenie jako sekwencje ANSI do pliku tymczasowego i wklej ścieżkę
    .description = Zapisz zaznaczenie jako sekwencje ucieczki ANSI do pliku tymczasowego i wklej jego ścieżkę.

command-write-selection-file-open-vt = Zapisz zaznaczenie jako sekwencje ANSI do pliku tymczasowego i otwórz
    .description = Zapisz zaznaczenie jako sekwencje ucieczki ANSI do tymczasowego pliku i  otwórz go.

command-new-window = Nowe okno
    .description = Otwórz nowe okno.

command-new-tab = Nowa karta
    .description = Otwórz nową kartę.

command-move-tab-left = Przenieś kartę w lewo
    .description = Przenieś aktywną kartę w lewo.

command-move-tab-right = Przenieś kartę w prawo
    .description = Przenieś aktywną kartę w prawo.

command-move-tab-to-new-window = Przenieś kartę do nowego okna
    .description = Przenieś aktywną kartę do nowego okna.

command-toggle-tab-overview = Przełącz widok kart
    .description = Przełącz widok kart.

command-prompt-surface-title = Zmień tytuł terminala…
    .description = Otwórz okno zmiany tytułu aktywnego terminala.

command-prompt-tab-title = Zmień tytuł karty…
    .description = Otwórz okno zmiany tytułu aktywnej karty.

command-prompt-window-title = Zmień tytuł okna…

command-new-split-left = Podziel w lewo
    .description = Podziel terminal w lewo.

command-new-split-right = Podziel w prawo
    .description = Podziel terminal w prawo.

command-new-split-up = Podziel w górę
    .description = Podziel terminal w górę.

command-new-split-down = Podziel w dół
    .description = Podziel terminal w dół.

command-goto-split-previous = Przejdź do podziału: poprzedni
    .description = Przejdź do poprzedniego podziału, jeśli taki jest.

command-goto-split-next = Przejdź do podziału: następny
    .description = Przejdź do następnego podziału, jeśli taki jest.

command-goto-split-left = Przejdź do podziału: w lewo
    .description = Przejdź do podziału po lewej, jeśli taki jest.

command-goto-split-right = Przejdź do podziału: w prawo
    .description = Przejdź do podziału po prawej, jeśli taki jest.

command-goto-split-up = Przejdź do podziału: w górę
    .description = Przejdź do podziału wyżej, jeśli taki jest.

command-goto-split-down = Przejdź do podziału: w dół
    .description = Przejdź do podziału niżej, jeśli taki jest.

command-goto-window-previous = Przejdź do poprzedniego okna
    .description = Przejdź do poprzedniego okna, jeśli takie jest.

command-goto-window-next = Przejdź do następnego okna
    .description = Przejdź do następnego okna, jeśli takie jest.

command-toggle-split-zoom = Przełącz zbliżenie na podział
    .description = Włącz/wyłącz zbliżenie na obecny podział.

command-toggle-readonly = Przełącz tryb tylko do odczytu
    .description = Włącz lub wyłącz tryb tylko do odczytu dla aktywnego terminala.

command-equalize-splits = Wyrównaj podziały
    .description = Wyrównaj rozmiar wszystkich podziałów.

command-reset-window-size = Zresetuj rozmiar okna
    .description = Zresetuj rozmiar okna do domyślnego.

command-inspector-toggle = Przełącz inspektor
    .description = Włącz/wyłącz inspektor.

command-show-gtk-inspector = Wyświetl inspektor GTK
    .description = Wyświetl inspektor GTK.

command-show-on-screen-keyboard = Wyświetl klawiaturę ekranową
    .description = Wyświetl klawiaturę ekranową, jeśli jest obecna.

command-open-config-os-open = Otwórz konfigurację w systemowym edytorze
    .description = Otwórz plik konfiguracyjny w domyślnym edytorze systemu operacyjnego.

command-open-config-new-window = Otwórz konfigurację w nowym oknie terminala
    .description = Otwórz plik konfiguracyjny w nowym oknie za pomocą $EDITOR lub $VISUAL.

command-reload-config = Wczytaj konfigurację ponownie
    .description = Wczytaj plik konfiguracyjny ponownie.

command-set-window-theme-config = Przełącz na skonfigurowany wygląd
    .description = Użyj wyglądu aplikacji określonego w konfiguracji.

command-set-window-theme-system = Przełącz na wygląd systemowy
    .description = Użyj wyglądu systemowego aplikacji dla tej sesji.

command-set-window-theme-light = Przełącz na jasny wygląd
    .description = Użyj jasnego wyglądu aplikacji dla tej sesji.

command-set-window-theme-dark = Przełącz na ciemny wygląd
    .description = Użyj ciemnego wyglądu aplikacji dla tej sesji.

command-close-surface = Zamknij terminal
    .description = Zamknij aktywny terminal.

command-close-tab-this = Zamknij kartę
    .description = Zamknij aktywną kartę.

command-close-tab-other = Zamknij inne karty
    .description = Zamknij wszystkie karty w tym oknie poza aktywną.

command-close-tab-right = Zamknij karty po prawej
    .description = Zamknij wszystkie karty po prawej od aktywnej.

command-close-window = Zamknij okno
    .description = Zamknij aktywne okno.

command-close-all-windows = Zamknij wszystkie okna
    .description = Zamknij wszystkie okna.

command-toggle-maximize = Przełącz maksymalizację
    .description = Włącz/wyłącz maksymalizację aktywnego okna.

command-toggle-fullscreen = Przełącz pełny ekran
    .description = Przełącz tryb pełnoekranowy aktywnego okna.

command-toggle-window-decorations = Przełącz dekoracje okna
    .description = Przełącz dekoracje okna.

command-toggle-window-float-on-top = Przełącz zawsze na wierzchu
    .description = Włącz/wyłącz wyświetlanie aktywnego okna zawsze na wierzchu.

command-toggle-secure-input = Przełącz bezpieczne wprowadzanie
    .description = Włącz/wyłącz tryb bezpiecznego wprowadzania.

command-toggle-mouse-reporting = Przełącz raportowanie myszy
    .description = Włącz/wyłącz raportowanie zdarzeń myszy do aplikacji terminalowych.

command-toggle-background-opacity = Przełącz przezroczystość tła
    .description = Włącz/wyłącz przezroczystość tła okna, które było przezroczyste przy otwarciu.

command-check-for-updates = Sprawdź aktualizacje
    .description = Sprawdź dostępność aktualizacji dla aplikacji.

command-undo = Cofnij
    .description = Cofnij ostatnią akcję.

command-redo = Powtórz
    .description = Powtórz ostatnią cofniętą akcję.

command-quit = Zakończ
    .description = Zakończ działanie aplikacji.

command-text-ghost =
    .description = Wstaw małego { -app-name } do terminala.
