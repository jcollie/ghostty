### Language SR@latin translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Марко Костић <marko.m.kostic@gmail.com>, 2026.
### Do not translate or edit this file directly. It is generated from po/sr.po with:
### msgfilter -i po/sr.po -o po/sr@latin.po recode-sr-latin
### After updating po/sr.po, regenerate this file and set `Language: sr@latin`.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Programeri { -app-name }-ja

global-keybind-unavailable = Globalna prečica nije dostupna
    .revoked = Sistem je opozvao prečicu.
    .denied = Sistem je odbio prečicu.

export-io-events-dialog = Izvezi događaje ulaza/izlaza terminala
    .accept = Izvezi
    .cancel = Otkaži

config-editor-window-title = Uređivanje datoteke sa podešavanjima { $path }

clipboard-confirm-dialog = Odobri pristup ostavi
    .deny = Odbij
    .allow = Dozvoli
    .write-body = Program pokušava da piše u ostavu. Trenutni sadržaj ostave je prikazan ispod.
    .read-body = Program pokušava da čita iz ostave. Trenutni sadržaj ostave je prikazan ispod.
    .unsafe-paste-heading = Upozorenje: potencijalno nebezbedno ubacivanje
    .unsafe-paste-body = Ubacivanje ovog teksta u terminal može biti opasno jer izgleda kao da se neke naredbe mogu izvršiti.
    .remember = Zapamti izbor za ovu razdelu
    .remember-hint = Ponovo učitaj podešavanja da bi se ovaj upit ponovo prikazao

close-confirm-dialog =
    { $target ->
        [app] Izaći iz { -app-name }-ja?
        [tab] Da zatvorim jezičak?
        [window] Da zatvorim prozor?
       *[surface] Zatvoriti razdelu?
    }
    .body =
        { $target ->
            [app] Sve sesije terminala biće prekinute.
            [tab] Sve sesije terminala u ovom jezičku biće prekinute.
            [window] Sve sesije terminala u ovom prozoru biće prekinute.
           *[surface] Trenutno pokrenut proces u ovoj razdeli biće prekinut.
        }
    .cancel = Otkaži
    .close = Zatvori

command-palette =
    .placeholder = Izvrši naredbu…

command-finished-notification =
    .finished = Naredba je završena
    .succeeded = Naredba je uspešno izvršena
    .failed = Naredba nije uspela

child-exited-banner =
    .succeeded = Naredba je uspešno izvršena
    .failed = Naredba nije uspela
    .close = Zatvori

config-errors-dialog = Greške u podešavanjima
    .body = Pronađena je jedna ili više grešaka u podešavanjima. Pregledaj greške ispod, i ponovo učitaj svoja podešavanja ili zanemari ove greške.
    .ignore = Zanemari
    .reload = Ponovo učitaj podešavanja

debug-warning = ⚠️ Pokrećeš izdanje { -app-name }-ja za otklanjanje grešaka! Performanse biće smanjene.

inspector-window = { -app-name }: inspektor terminala

search-overlay =
    .placeholder = Nađi…
    .previous = Prethodno poklapanje
    .next = Sledeće poklapanje
    .close = Zatvori

surface-error-page = O, ne.
    .description = Nije bilo moguće obezbediti OpenGL kontekst za iscrtavanje.

surface-read-only = Samo za čitanje
    .tooltip = Ovaj terminal je u režimu samo za čitanje. I dalje možeš pregledati, birati i pomicati sadržaj, ali događaji unosa neće biti poslati pokrenutom programu.

surface-context-menu =
    .copy = Kopiraj
    .paste = Ubaci
    .notify-on-next-command-finish = Obavesti kada se sledeća naredba završi
    .clear = Očisti
    .reset = Vrati
    .split = Razdeli
    .change-title = Promeni naslov…
    .split-up = Razdeli nagore
    .split-down = Razdeli dole
    .split-left = Razdeli ulevo
    .split-right = Razdeli udesno
    .close-split = Zatvori razdelu
    .tab = Jezičak
    .change-tab-title = Promeni naslov jezička…
    .new-tab = Novi jezičak
    .close-tab = Zatvori jezičak
    .window = Prozor
    .change-window-title = Promeni naslov prozora…
    .new-window = Novi prozor
    .close-window = Zatvori prozor
    .config = Podešavanja
    .open-config = Otvori podešavanja u uređivaču OS-a
    .open-config-new-window = Otvori podešavanja u novom prozoru
    .reload-config = Ponovo učitaj podešavanja

tab-color-dialog =
    .cancel = Otkaži

title-dialog =
    { $target ->
        [tab] Promeni naslov jezička
        [window] Promeni naslov prozora
       *[surface] Promeni naslov terminala
    }
    .body = Ostavi prazno da vratiš podrazumevani naslov.
    .cancel = Otkaži
    .ok = U redu

window-header =
    .new-tab = Novi jezičak
    .new-split = Nova razdela
    .view-open-tabs = Prikaži otvorene jezičke
    .main-menu = Glavni meni

window-toast =
    .config-reloaded = Ponovo učitana podešavanja
    .copied = Kopirano u ostavu
    .cleared = Ostava očišćena

window-split-menu =
    .split-up = Razdeli nagore
    .split-down = Razdeli dole
    .split-left = Razdeli ulevo
    .split-right = Razdeli udesno

window-main-menu =
    .copy = Kopiraj
    .paste = Ubaci
    .change-window-title = Promeni naslov prozora…
    .new-window = Novi prozor
    .close-window = Zatvori prozor
    .change-tab-title = Promeni naslov jezička…
    .new-tab = Novi jezičak
    .close-tab = Zatvori jezičak
    .split = Razdeli
    .change-title = Promeni naslov…
    .split-up = Razdeli nagore
    .split-down = Razdeli dole
    .split-left = Razdeli ulevo
    .split-right = Razdeli udesno
    .clear = Očisti
    .reset = Vrati
    .command-palette = Paleta naredbi
    .terminal-inspector = Inspektor terminala
    .config = Podešavanja
    .open-config = Otvori podešavanja u uređivaču OS-a
    .open-config-new-window = Otvori podešavanja u novom prozoru
    .reload-config = Ponovo učitaj podešavanja
    .about = O programu { -app-name }
    .quit = Izađi

window-tab-menu =
    .change-tab-title = Promeni naslov jezička…

command-reset = Povrati terminal
    .description = Vrati terminal u čisto stanje.

command-copy-to-clipboard-mixed = Kopiraj u ostavu
    .description = Kopiraj izabrani tekst u ostavu u običnom i oblikovanom formatu.

command-copy-to-clipboard-plain = Kopiraj izabrano kao običan tekst u ostavu
    .description = Kopiraj izabrani tekst kao običan tekst u ostavu.

command-copy-to-clipboard-vt = Kopiraj izabrano kao ANSI sekvence u ostavu
    .description = Kopiraj izabrani tekst kao ANSI izlazne sekvence u ostavu.

command-copy-to-clipboard-html = Kopiraj izabrano kao HTML u ostavu
    .description = Kopiraj izabrani tekst kao HTML u ostavu.

command-copy-url-to-clipboard = Kopiraj URL u ostavu
    .description = Kopiraj URL ispod pokazivača u ostavu.

command-copy-title-to-clipboard = Kopiraj naslov terminala u ostavu
    .description = Kopiraj naslov terminala u ostavu. Ako naslov terminala nije postavljen, ovo neće imati dejstva.

command-paste-from-clipboard = Ubaci iz ostave
    .description = Ubaci sadržaj glavne ostave.

command-paste-from-selection = Ubaci iz izbora
    .description = Ubaci sadržaj ostave izbora.

command-start-search = Pokreni pretragu
    .description = Pokreni pretragu ako već nijedna nije aktivna.

command-search-selection = Pretraži izbor
    .description = Pokreni pretragu za trenutno izabrani tekst.

command-end-search = Završi pretragu
    .description = Završi trenutnu pretragu, ako postoji, i sakrij sve grafičke elemente.

command-navigate-search-next = Sledeći rezultat pretrage
    .description = Idi do sledećeg rezultata pretrage, ako postoji.

command-navigate-search-previous = Prethodni rezultat pretrage
    .description = Idi do prethodnog rezultata pretrage, ako postoji.

command-increase-font-size = Povećaj veličinu fonta
    .description = Uvećaj veličinu fonta za 1 tačku.

command-decrease-font-size = Smanji veličinu fonta
    .description = Umanji veličinu fonta za 1 tačku.

command-reset-font-size = Vrati veličinu fonta
    .description = Vrati veličinu fonta na podrazumevanu.

command-clear-screen = Očisti ekran
    .description = Očisti ekran i istoriju pomicanja.

command-select-all = Izaberi sve
    .description = Izaberi sav tekst na ekranu.

command-scroll-to-top = Pomakni na vrh
    .description = Pomakni na vrh ekrana.

command-scroll-to-bottom = Pomakni na dno
    .description = Pomakni na dno ekrana.

command-scroll-to-selection = Pomakni do izbora
    .description = Pomakni do izabranog teksta.

command-scroll-page-up = Pomakni stranicu nagore
    .description = Pomakni ekran nagore za jednu stranicu.

command-scroll-page-down = Pomakni stranicu nadole
    .description = Pomakni ekran nadole za jednu stranicu.

command-write-screen-file-copy = Kopiraj ekran u privremenu datoteku i kopiraj putanju
    .description = Kopiraj sadržaj ekrana u privremenu datoteku i kopiraj putanju u ostavu.

command-write-screen-file-paste = Kopiraj ekran u privremenu datoteku i ubaci putanju
    .description = Kopiraj sadržaj ekrana u privremenu datoteku i ubaci putanju do te datoteke.

command-write-screen-file-open = Kopiraj ekran u privremenu datoteku i otvori
    .description = Kopiraj sadržaj ekrana u privremenu datoteku i otvori je.

command-write-screen-file-copy-html = Kopiraj ekran kao HTML u privremenu datoteku i kopiraj putanju
    .description = Kopiraj sadržaj ekrana kao HTML u privremenu datoteku i kopiraj putanju u ostavu.

command-write-screen-file-paste-html = Kopiraj ekran kao HTML u privremenu datoteku i ubaci putanju
    .description = Kopiraj sadržaj ekrana kao HTML u privremenu datoteku i ubaci putanju do te datoteke.

command-write-screen-file-open-html = Kopiraj ekran kao HTML u privremenu datoteku i otvori
    .description = Kopiraj sadržaj ekrana kao HTML u privremenu datoteku i otvori je.

command-write-screen-file-copy-vt = Kopiraj ekran kao ANSI sekvence u privremenu datoteku i kopiraj putanju
    .description = Kopiraj sadržaj ekrana kao izlazne ANSI sekvence u privremenu datoteku i kopiraj putanju u ostavu.

command-write-screen-file-paste-vt = Kopiraj ekran kao ANSI sekvence u privremenu datoteku i ubaci putanju
    .description = Kopiraj sadržaj ekrana kao izlazne ANSI sekvence u privremenu datoteku i ubaci putanju do datoteke.

command-write-screen-file-open-vt = Kopiraj ekran kao ANSI sekvence u privremenu datoteku i otvori
    .description = Kopiraj sadržaj ekrana kao izlazne ANSI sekvence u privremenu datoteku i otvori je.

command-write-selection-file-copy = Kopiraj izabrano u privremenu datoteku i kopiraj putanju
    .description = Kopiraj sadržaj izabranog u privremenu datoteku i kopiraj putanju u ostavu.

command-write-selection-file-paste = Kopiraj izabrano u privremenu datoteku i ubaci putanju
    .description = Kopiraj sadržaj izabranog u privremenu datoteku i ubaci putanju do datoteke.

command-write-selection-file-open = Kopiraj izabrano u privremenu datoteku i otvori
    .description = Kopiraj sadržaj izabranog u privremenu datoteku i otvori je.

command-write-selection-file-copy-html = Kopiraj izabrano kao HTML u privremenu datoteku i kopiraj putanju
    .description = Kopiraj sadržaj izabranog kao HTML u privremenu datoteku i kopiraj putanju u ostavu.

command-write-selection-file-paste-html = Kopiraj izabrano kao HTML u privremenu datoteku i ubaci putanju
    .description = Kopiraj sadržaj izabranog kao HTML u privremenu datoteku i ubaci putanju do datoteke.

command-write-selection-file-open-html = Kopiraj izabrano kao HTML u privremenu datoteku i otvori
    .description = Kopiraj sadržaj izabranog kao HTML u privremenu datoteku i otvori je.

command-write-selection-file-copy-vt = Kopiraj izabrano kao ANSI sekvence u privremenu datoteku i kopiraj putanju
    .description = Kopiraj sadržaj izbora kao izlazne ANSI sekvence u privremenu datoteku i kopiraj putanju u ostavu.

command-write-selection-file-paste-vt = Kopiraj izabrano kao ANSI sekvence u privremenu datoteku i ubaci putanju
    .description = Kopiraj sadržaj izbora kao izlazne ANSI sekvence u privremenu datoteku i ubaci putanju do te datoteke.

command-write-selection-file-open-vt = Kopiraj izabrano kao ANSI sekvence u privremenu datoteku i otvori
    .description = Kopiraj sadržaj izbora kao izlazne ANSI sekvence u privremenu datoteku i otvori je.

command-new-window = Novi prozor
    .description = Otvori novi prozor.

command-new-tab = Novi jezičak
    .description = Otvori novi jezičak.

command-move-tab-left = Pomeri jezičak ulevo
    .description = Premesti trenutni jezičak ulevo.

command-move-tab-right = Pomeri jezičak udesno
    .description = Premesti trenutni jezičak udesno.

command-move-tab-to-new-window = Pomeri jezičak u novi prozor
    .description = Premesti trenutni jezičak u novi prozor.

command-toggle-tab-overview = Okini pregled jezičaka
    .description = Okini pregled jezičaka.

command-prompt-surface-title = Promeni naslov terminala…
    .description = Zatraži unos novog naslova za trenutni terminal.

command-prompt-tab-title = Promeni naslov jezička…
    .description = Zatraži unos novog naslova za trenutni jezičak.

command-prompt-window-title = Promeni naslov prozora…

command-new-split-left = Razdeli ulevo
    .description = Razdeli terminal ulevo.

command-new-split-right = Razdeli udesno
    .description = Razdeli terminal udesno.

command-new-split-up = Razdeli nagore
    .description = Razdeli terminal gore.

command-new-split-down = Razdeli dole
    .description = Razdeli terminal dole.

command-goto-split-previous = Fokus razdele: prethodna
    .description = Fokusiraj prethodnu razdelu, ako postoji.

command-goto-split-next = Fokus razdele: sledeća
    .description = Fokusiraj sledeću razdelu, ako postoji.

command-goto-split-left = Fokus razdele: ulevo
    .description = Fokusiraj razdelu ulevo, ako postoji.

command-goto-split-right = Fokus razdele: udesno
    .description = Fokusiraj razdelu udesno, ako postoji.

command-goto-split-up = Fokusiraj razdelu: gore
    .description = Fokusiraj gornju razdelu, ako postoji.

command-goto-split-down = Fokusiraj razdelu: dole
    .description = Fokusiraj donju razdelu, ako postoji.

command-goto-window-previous = Fokusiraj prozor: prethodni
    .description = Fokusiraj prethodni prozor, ako postoji.

command-goto-window-next = Fokusiraj prozor: sledeći
    .description = Fokusiraj sledeći prozor, ako postoji.

command-toggle-split-zoom = Okini uvećanje razdele
    .description = Promeni stanje uvećanja trenutne razdele.

command-toggle-readonly = Okini režim samo za čitanje
    .description = Okini režim samo za čitanje za trenutnu površinu.

command-equalize-splits = Izjednači razdele
    .description = Izjednači veličinu svih razdela.

command-reset-window-size = Vrati veličinu prozora
    .description = Vrati veličinu prozora na podrazumevanu.

command-inspector-toggle = Okini inspektor
    .description = Okini inspektor.

command-show-gtk-inspector = Prikaži GTK inspektor
    .description = Prikaži GTK inspektor.

command-show-on-screen-keyboard = Prikaži tastaturu na ekranu
    .description = Prikaži tastaturu na ekranu ako postoji.

command-open-config-os-open = Otvori podešavanja pomoću uređivača OS-a
    .description = Otvori datoteku podešavanja pomoću podrazumevanog uređivača OS-a.

command-open-config-new-window = Otvori podešavanja u novom prozoru terminala
    .description = Otvori datoteku podešavanja u novom prozoru pomoću $EDITOR ili $VISUAL.

command-reload-config = Ponovo učitaj podešavanja
    .description = Ponovo učitaj datoteku podešavanja.

command-close-surface = Zatvori terminal
    .description = Zatvori trenutni terminal.

command-close-tab-this = Zatvori jezičak
    .description = Zatvori trenutni jezičak.

command-close-tab-other = Zatvori druge jezičke
    .description = Zatvori sve jezičke u ovom prozoru izuzev trenutnog.

command-close-tab-right = Zatvori jezičke udesno
    .description = Zatvori sve jezičke desno od trenutnog.

command-close-window = Zatvori prozor
    .description = Zatvori trenutni prozor.

command-close-all-windows = Zatvori sve prozore
    .description = Zatvori sve prozore.

command-toggle-maximize = Okini uvećanje
    .description = Promeni stanje uvećanja trenutnog prozora.

command-toggle-fullscreen = Prebaci preko celog ekrana
    .description = Promeni stanje prikazivanja trenutnog prozora preko celog ekrana.

command-toggle-window-decorations = Okini dekoracije prozora
    .description = Promeni stanje dekoracije prozora.

command-toggle-window-float-on-top = Okini plutajuće na vrhu
    .description = Promeni stanje plutanja na vrhu trenutnog prozora.

command-toggle-secure-input = Okini bezbedan unos
    .description = Promeni režim bezbednog unosa.

command-toggle-mouse-reporting = Okini prosleđivanje događaja miša
    .description = Prebaci da li se događaji miša prijavljuju terminalnim programima.

command-toggle-background-opacity = Okini neprovidnost pozadine
    .description = Prebaci neprovidnost pozadine prozora koji je prvobitno bio providan.

command-check-for-updates = Proveri ažuriranja
    .description = Proveri ažuriranja za program.

command-undo = Opozovi
    .description = Opozovi poslednju radnju.

command-redo = Ponovi
    .description = Ponovi poslednju opozvanu radnju.

command-quit = Izađi
    .description = Izađi iz programa.

command-text-ghost =
    .description = Ubaci malo { -app-name }-ja u svoj terminal.
