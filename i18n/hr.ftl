### Croatian translations for com.mitchellh.ghostty package
### Hrvatski prijevod za paket com.mitchellh.ghostty.
### Copyright (C) 2025 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Filip <filipm7@protonmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Razvijatelji { -app-name }ja

global-keybind-unavailable = Globalni tipkovni prečac nije dostupan
    .revoked = Sustav je opozvao tipkovni prečac.
    .denied = Sustav je odbio tipkovni prečac.

export-io-events-dialog = Izvezi ulazno-izlazne događaje terminala
    .accept = Izvezi
    .cancel = Otkaži

config-editor-window-title = Uređivanje datoteke postavki { $path }

clipboard-confirm-dialog = Dopusti pristup međuspremniku
    .deny = Odbij
    .allow = Dopusti
    .write-body = Aplikacija pokušava pisati u međuspremnik. Trenutna vrijednost međuspremnika je prikazana niže.
    .read-body = Aplikacija pokušava pročitati vrijednost međuspremnika. Trenutna vrijednost međuspremnika je prikazana niže.
    .unsafe-paste-heading = Upozorenje: Potencijalno opasno lijepljenje
    .unsafe-paste-body = Lijepljenje ovog teksta u terminal može biti opasno jer se čini da neke naredbe mogu biti izvršene.
    .remember = Zapamti izbor za ovu podjelu
    .remember-hint = Ponovno učitaj postavke za prikaz ovog upita

close-confirm-dialog =
    { $target ->
        [app] Zatvori { -app-name }?
        [tab] Zatvori karticu?
        [window] Zatvori prozor?
       *[surface] Zatvori podjelu?
    }
    .body =
        { $target ->
            [app] Sve sesije terminala će biti prekinute.
            [tab] Sve sesije terminala u ovoj kartici će biti prekinute.
            [window] Sve sesije terminala u ovom prozoru će biti prekinute.
           *[surface] Pokrenuti procesi u ovoj podjeli će biti prekinuti.
        }
    .cancel = Otkaži
    .close = Zatvori

command-palette =
    .placeholder = Izvrši naredbu…

command-finished-notification =
    .finished = Naredba je završena
    .succeeded = Naredba je uspjela
    .failed = Naredba nije uspjela

child-exited-banner =
    .succeeded = Naredba je uspjela
    .failed = Naredba nije uspjela
    .close = Zatvori

config-errors-dialog = Greške u postavkama
    .body = Pronađena je greška (ili više njih) u postavkama. Pregledaj niže navedene greške te ponovno učitaj postavke ili zanemari ove greške.
    .ignore = Zanemari
    .reload = Ponovno učitaj postavke

debug-warning = ⚠️ Pokrenuta je debug verzija { -app-name }ja! Performanse će biti smanjene.

inspector-window = { -app-name }: inspektor terminala

search-overlay =
    .placeholder = Pretraži…
    .previous = Prethodno podudaranje
    .next = Sljedeće podudaranje
    .close = Zatvori

surface-error-page = O, ne.
    .description = Neuspjelo dohvaćanje OpenGL konteksta za renderiranje.

surface-read-only = Samo za čitanje
    .tooltip = Ovaj terminal je u načinu rada samo za čitanje. I dalje je moguće gledati, odabirati i skrolati kroz sadržaj, no unos neće biti poslan pokrenutoj aplikaciji.

surface-context-menu =
    .copy = Kopiraj
    .paste = Zalijepi
    .notify-on-next-command-finish = Obavijesti kada iduća naredba završi
    .clear = Očisti
    .reset = Resetiraj
    .split = Podijeli
    .change-title = Promijeni naslov…
    .split-up = Podijeli gore
    .split-down = Podijeli dolje
    .split-left = Podijeli lijevo
    .split-right = Podijeli desno
    .close-split = Zatvori podjelu
    .tab = Kartica
    .change-tab-title = Promijeni naslov kartice…
    .new-tab = Nova kartica
    .close-tab = Zatvori karticu
    .window = Prozor
    .change-window-title = Promijeni naslov prozora…
    .new-window = Novi prozor
    .close-window = Zatvori prozor
    .config = Postavke
    .open-config = Otvori postavke u uređivaču teksta OS-a
    .open-config-new-window = Otvori postavke u novom prozoru
    .reload-config = Ponovno učitaj postavke

tab-color-dialog =
    .cancel = Otkaži

title-dialog =
    { $target ->
        [tab] Promijeni naslov kartice
        [window] Promijeni naslov prozora
       *[surface] Promijeni naslov terminala
    }
    .body = Ostavi prazno za povratak zadanog naslova.
    .cancel = Otkaži
    .ok = OK

window-header =
    .new-tab = Nova kartica
    .new-split = Nova podjela
    .view-open-tabs = Pregledaj otvorene kartice
    .main-menu = Glavni izbornik

window-toast =
    .config-reloaded = Ponovno učitane postavke
    .copied = Kopirano u međuspremnik
    .cleared = Očišćen međuspremnik

window-split-menu =
    .split-up = Podijeli gore
    .split-down = Podijeli dolje
    .split-left = Podijeli lijevo
    .split-right = Podijeli desno

window-main-menu =
    .copy = Kopiraj
    .paste = Zalijepi
    .change-window-title = Promijeni naslov prozora…
    .new-window = Novi prozor
    .close-window = Zatvori prozor
    .change-tab-title = Promijeni naslov kartice…
    .new-tab = Nova kartica
    .close-tab = Zatvori karticu
    .split = Podijeli
    .change-title = Promijeni naslov…
    .split-up = Podijeli gore
    .split-down = Podijeli dolje
    .split-left = Podijeli lijevo
    .split-right = Podijeli desno
    .clear = Očisti
    .reset = Resetiraj
    .command-palette = Paleta naredbi
    .terminal-inspector = Inspektor terminala
    .config = Postavke
    .open-config = Otvori postavke u uređivaču teksta OS-a
    .open-config-new-window = Otvori postavke u novom prozoru
    .reload-config = Ponovno učitaj postavke
    .about = O { -app-name }ju
    .quit = Izađi

window-tab-menu =
    .change-tab-title = Promijeni naslov kartice…

command-reset = Resetiraj terminal
    .description = Vrati terminal u izvorno stanje.

command-copy-to-clipboard-mixed = Kopiraj u međuspremnik
    .description = Kopiraj odabrani sadržaj u međuspremnik kao običan i oblikovani tekst.

command-copy-to-clipboard-plain = Kopiraj odabrano kao obični tekst u međuspremnik
    .description = Kopiraj odabrani tekst kao obični tekst u međuspremnik.

command-copy-to-clipboard-vt = Kopiraj odabrano kao ANSI niz u međuspremnik
    .description = Kopiraj odabrani tekst kao ANSI izlazni niz.

command-copy-to-clipboard-html = Kopiraj odabrano u međuspremnik kao HTML
    .description = Kopiraj odabrani tekst u međuspremnik kao HTML.

command-copy-url-to-clipboard = Kopiraj URL u međuspremnik
    .description = Kopiraj URL ispod pokazivača u međuspremnik.

command-copy-title-to-clipboard = Kopiraj naslov terminala u međuspremnik
    .description = Kopiraj naslov terminala u međuspremnik. Nema nikakvog učinka ako naslov terminala nije postavljen.

command-paste-from-clipboard = Zalijepi iz međuspremnika
    .description = Zalijepi sadržaj glavnog međuspremnika.

command-paste-from-selection = Zalijepi iz odabira
    .description = Zalijepi sadržaj odabranog međuspremnika.

command-start-search = Započni pretragu
    .description = Započni pretragu ako već nije aktivna.

command-search-selection = Pretraži odabir
    .description = Pokreni pretraživanje odabranog teksta.

command-end-search = Završi pretraživanje
    .description = Završi trenutno pretraživanje ako je aktivno i sakrij GUI elemente.

command-navigate-search-next = Sljedeći rezultat pretraživanja
    .description = Prijeđi na sljedeći rezultat pretraživanja, ako postoji.

command-navigate-search-previous = Prethodni rezultat pretraživanja
    .description = Idi na prethodni rezultat pretraživanja, ako postoji.

command-increase-font-size = Povećaj veličinu fonta
    .description = Povećaj veličinu fonta za 1 točku.

command-decrease-font-size = Smanji veličinu fonta
    .description = Smanji veličinu fonta za 1 točku.

command-reset-font-size = Resetiraj veličinu fonta
    .description = Resetiraj veličinu fonta na zadanu vrijednost.

command-clear-screen = Očisti zaslon
    .description = Očisti zaslon i povijest ispisa.

command-select-all = Odaberi sve
    .description = Odaberi sav tekst na zaslonu.

command-scroll-to-top = Pomakni se na vrh
    .description = Pomakni se na vrh zaslona.

command-scroll-to-bottom = Pomakni se na dno
    .description = Pomakni se na dno zaslona.

command-scroll-to-selection = Pomakni se do odabira
    .description = Pomakni se do odabranog teksta.

command-scroll-page-up = Pomakni za stranicu gore
    .description = Pomakni zaslon za stranicu gore.

command-scroll-page-down = Pomakni za stranicu dolje
    .description = Pomakni zaslon za stranicu dolje.

command-write-screen-file-copy = Kopiraj zaslon u privremenu datoteku i kopiraj putanju.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku i kopiraj putanju u međuspremnik.

command-write-screen-file-paste = Kopiraj zaslon u privremenu datoteku i zalijepi putanju.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku i zalijepi putanju datoteke.

command-write-screen-file-open = Kopiraj zaslon u privremenu datoteku i otvori.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku i otvori je.

command-write-screen-file-copy-html = Kopiraj zaslon u privremenu datoteku kao HTML i kopiraj putanju.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku kao HTML i kopiraj putanju u međuspremnik.

command-write-screen-file-paste-html = Kopiraj zaslon u privremenu datoteku kao HTML i zalijepi putanju.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku kao HTML i zalijepi putanju datoteke.

command-write-screen-file-open-html = Kopiraj zaslon u privremenu datoteku kao HTML i otvori.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku kao HTML i otvori je.

command-write-screen-file-copy-vt = Kopiraj zaslon u privremenu datoteku kao ANSI nizove i kopiraj putanju.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku kao ANSI izlazne nizove i kopiraj putanju u međuspremnik.

command-write-screen-file-paste-vt = Kopiraj zaslon u privremenu datoteku kao ANSI nizove i zalijepi putanju.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku kao ANSI izlazne nizove i zalijepi putanju datoteke.

command-write-screen-file-open-vt = Kopiraj zaslon u privremenu datoteku kao ANSI nizove i otvori.
    .description = Kopiraj sadržaj zaslona u privremenu datoteku kao ANSI izlazne nizove i otvori je.

command-write-selection-file-copy = Kopiraj odabir u privremenu datoteku i kopiraj putanju.
    .description = Kopiraj sadržaj odabira u privremenu datoteku i kopiraj putanju u međuspremnik.

command-write-selection-file-paste = Kopiraj odabir u privremenu datoteku i zalijepi putanju.
    .description = Kopiraj sadržaj odabira u privremenu datoteku i zalijepi putanju datoteke.

command-write-selection-file-open = Kopiraj odabir u privremenu datoteku i otvori.
    .description = Kopiraj sadržaj odabira u privremenu datoteku i otvori je.

command-write-selection-file-copy-html = Kopiraj odabir u privremenu datoteku kao HTML i kopiraj putanju.
    .description = Kopiraj sadržaj odabira u privremenu datoteku kao HTML i kopiraj putanju u međuspremnik.

command-write-selection-file-paste-html = Kopiraj odabir u privremenu datoteku kao HTML i zalijepi putanju.
    .description = Kopiraj sadržaj odabira u privremenu datoteku kao HTML i zalijepi putanju datoteke.

command-write-selection-file-open-html = Kopiraj odabir u privremenu datoteku kao HTML i otvori je.
    .description = Kopiraj sadržaj odabira u privremenu datoteku kao HTML i otvori je.

command-write-selection-file-copy-vt = Kopiraj odabir u privremenu datoteku kao ANSI nizove i kopiraj putanju.
    .description = Kopiraj sadržaj odabira u privremenu datoteku kao ANSI izlazne nizove i kopiraj putanju u međuspremnik.

command-write-selection-file-paste-vt = Kopiraj odabir u privremenu datoteku kao ANSI nizove i zalijepi putanju.
    .description = Kopiraj sadržaj odabira u privremenu datoteku kao ANSI izlazne nizove i zalijepi putanju datoteke.

command-write-selection-file-open-vt = Kopiraj odabir u privremenu datoteku kao ANSI nizove i otvori je.
    .description = Kopiraj sadržaj odabira u privremenu datoteku kao ANSI izlazne nizove i otvori je.

command-new-window = Novi prozor
    .description = Otvori novi prozor.

command-new-tab = Nova kartica
    .description = Otvori novu karticu.

command-move-tab-left = Pomakni karticu ulijevo.
    .description = Pomakni trenutačnu karticu ulijevo.

command-move-tab-right = Pomakni karticu udesno.
    .description = Pomakni trenutačnu karticu udesno.

command-move-tab-to-new-window = Premjesti karticu u novi prozor.
    .description = Premjesti trenutnu karticu u novi prozor

command-toggle-tab-overview = Uključi/isključi pregled kartica.
    .description = Uključi ili isključi pregled kartica.

command-prompt-surface-title = Promijeni naslov terminala…
    .description = Zatraži novi naslov za trenutačni terminal.

command-prompt-tab-title = Promijeni naslov kartice…
    .description = Zatraži novi naslov za trenutačnu karticu.

command-prompt-window-title = Promijeni naslov prozora…

command-new-split-left = Podijeli lijevo
    .description = Podijeli terminal ulijevo.

command-new-split-right = Podijeli desno
    .description = Podijeli terminal udesno.

command-new-split-up = Podijeli gore
    .description = Podijeli terminal prema gore.

command-new-split-down = Podijeli dolje
    .description = Podijeli terminal prema dolje.

command-goto-split-previous = Fokusiraj podjelu: prethodna.
    .description = Fokusiraj prethodnu podjelu, ako postoji.

command-goto-split-next = Fokusiraj podjelu: sljedeća
    .description = Fokusiraj sljedeću podjelu, ako postoji.

command-goto-split-left = Fokusiraj podjelu: lijeva
    .description = Fokusiraj lijevu podjelu, ako postoji.

command-goto-split-right = Fokusiraj podjelu: desna
    .description = Fokusiraj desnu podjelu, ako postoji.

command-goto-split-up = Fokusiraj podjelu: gornja
    .description = Fokusiraj gornju podjelu, ako postoji.

command-goto-split-down = Fokusiraj podjelu: donja
    .description = Fokusiraj podjelu ispod, ako postoji.

command-goto-window-previous = Fokusiraj prozor: prethodni
    .description = Fokusiraj prethodni prozor, ako postoji.

command-goto-window-next = Fokusiraj prozor: sljedeći
    .description = Fokusiraj sljedeći prozor, ako postoji.

command-toggle-split-zoom = Uključi/isključi povećanje podjele
    .description = Uključi ili isključi stanje povećanja trenutne podjele.

command-toggle-readonly = Uključi/isključi način rada samo za čitanje
    .description = Uključi ili isključi način rada samo za čitanje za trenutnu površinu.

command-equalize-splits = Ujednači podjele
    .description = Ujednači veličinu svih podjela.

command-reset-window-size = Resetiraj veličinu prozora
    .description = Resetiraj veličinu prozora na zadanu veličinu.

command-inspector-toggle = Uključi/isključi inspektor terminala
    .description = Uključi ili isključi inspektor terminala.

command-show-gtk-inspector = Prikaži GTK inspektor
    .description = Prikaži GTK inspektor.

command-show-on-screen-keyboard = Prikaži tipkovnicu na zaslonu
    .description = Prikaži tipkovnicu na zaslonu ako je prisutna.

command-open-config-os-open = Otvori postavke koristeći uređivač teksta OS-a
    .description = Otvori datoteku postavki koristeći zadani uređivač teksta OS-a

command-open-config-new-window = Otvori postavke u novom prozoru terminala
    .description = Otvori datoteku postavki u novom prozoru koristeći $EDITOR ili $VISUAL.

command-reload-config = Ponovno učitaj postavke
    .description = Ponovno učitaj datoteku postavki.

command-close-surface = Zatvori terminal
    .description = Zatvori trenutni terminal.

command-close-tab-this = Zatvori karticu
    .description = Zatvori trenutnu karticu.

command-close-tab-other = Zatvori ostale kartice
    .description = Zatvori sve kartice u ovom prozoru osim trenutne.

command-close-tab-right = Zatvori sve kartice na desno
    .description = Zatvori sve kartice desno od trenutne.

command-close-window = Zatvori prozor
    .description = Zatvori trenutni prozor.

command-close-all-windows = Zatvori sve prozore
    .description = Zatvori sve prozore.

command-toggle-maximize = Uključi/isključi maksimiziranje
    .description = Uključi ili isključi maksimiziranje trenutnog prozora.

command-toggle-fullscreen = Uključi/isključi puni zaslon
    .description = Uključi ili isključi puni zaslon trenutnog prozora.

command-toggle-window-decorations = Uključi/isključi dekoracije prozora
    .description = Uključi ili isključi dekoracije prozora.

command-toggle-window-float-on-top = Uključi/isključi plutanje na vrhu
    .description = Uključi ili isključi plutanje na vrhu trenutnog prozora.

command-toggle-secure-input = Uključi/isključi sigurni unos
    .description = Uključi ili isključi način sigurnog unosa.

command-toggle-mouse-reporting = Uključi/isključi obavještavanje miša
    .description = Uključi ili isključi obavještava li terminal aplikacije o događajima miša.

command-toggle-background-opacity = Uključi/isključi prozirnost pozadine
    .description = Uključi ili isključi prozirnost pozadine prozora koji je započeo prozirno.

command-check-for-updates = Provjeri ažuriranja
    .description = Provjeri ažuriranja aplikacije.

command-undo = Poništi
    .description = Poništi zadnju radnju.

command-redo = Ponovno odradi
    .description = Ponovi zadnju poništenu radnju.

command-quit = Izađi
    .description = Izađi iz aplikacije.

command-text-ghost =
    .description = Stavi maloga { -app-name }ja u svoj terminal.
