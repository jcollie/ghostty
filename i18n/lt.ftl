### Language LT translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Tadas Lotuzas <tdslot@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } kūrėjai

global-keybind-unavailable = Visuotinis spartusis klavišas nepasiekiamas
    .revoked = Sistema atšaukė spartųjį klavišą.
    .denied = Sistema neleido naudoti sparčiojo klavišo.

export-io-events-dialog = Eksportuoti terminalo įvesties ir išvesties įvykius
    .accept = Eksportuoti
    .cancel = Atšaukti

config-editor-window-title = Redaguojamas konfigūracijos failas { $path }

clipboard-confirm-dialog = Leisti prieigą prie iškarpinės
    .deny = Drausti
    .allow = Leisti
    .write-body = Programa bando rašyti į iškarpinę. Žemiau rodomas dabartinis iškarpinės turinys.
    .read-body = Programa bando skaityti iš iškarpinės. Žemiau rodomas dabartinis iškarpinės turinys.
    .unsafe-paste-heading = Įspėjimas: galimai nesaugus įklijavimas
    .unsafe-paste-body = Šio teksto įklijavimas į terminalą gali būti pavojingas, nes panašu, kad gali būti vykdomos tam tikros komandos.
    .remember = Prisiminti pasirinkimą šiam padalijimui
    .remember-hint = Iš naujo įkelkite konfigūraciją, kad vėl būtų rodoma ši užuomina

close-confirm-dialog =
    { $target ->
        [app] Išeiti iš { -app-name }?
        [tab] Uždaryti kortelę?
        [window] Uždaryti langą?
       *[surface] Uždaryti padalijimą?
    }
    .body =
        { $target ->
            [app] Visos terminalo sesijos bus nutrauktos.
            [tab] Visos terminalo sesijos šioje kortelėje bus nutrauktos.
            [window] Visos terminalo sesijos šiame lange bus nutrauktos.
           *[surface] Šiuo metu vykdomas procesas šiame padalijime bus nutrauktas.
        }
    .cancel = Atšaukti
    .close = Uždaryti

command-palette =
    .placeholder = Vykdyti komandą…

command-finished-notification =
    .finished = Komanda užbaigta
    .succeeded = Komanda sėkminga
    .failed = Komanda nepavyko

child-exited-banner =
    .succeeded = Komanda sėkminga
    .failed = Komanda nepavyko
    .close = Uždaryti

config-errors-dialog = Konfigūracijos klaidos
    .body = Rasta viena ar daugiau konfigūracijos klaidų. Peržiūrėkite žemiau esančias klaidas ir arba iš naujo įkelkite konfigūraciją, arba ignoruokite šias klaidas.
    .ignore = Ignoruoti
    .reload = Iš naujo įkelti konfigūraciją

debug-warning = ⚠️ Naudojate { -app-name } derinimo versiją! Našumas bus sumažintas.

inspector-window = { -app-name }: terminalo inspektorius

search-overlay =
    .placeholder = Rasti…
    .previous = Ankstesnis atitikmuo
    .next = Kitas atitikmuo
    .close = Uždaryti

surface-error-page = Oi, ne.
    .description = Nepavyko gauti OpenGL konteksto vaizdavimui.

surface-read-only = Tik skaitymui
    .tooltip = Šis terminalas yra tik skaitymui. Vis tiek galite peržiūrėti, pasirinkti ir slinkti per turinį, tačiau jokie įvesties įvykiai nebus siunčiami veikiančiai programai.

surface-context-menu =
    .copy = Kopijuoti
    .paste = Įklijuoti
    .notify-on-next-command-finish = Pranešti apie sekančios komandos užbaigimą
    .clear = Išvalyti
    .reset = Nustatyti iš naujo
    .split = Padalyti
    .change-title = Keisti pavadinimą…
    .split-up = Padalyti aukštyn
    .split-down = Padalyti žemyn
    .split-left = Padalyti kairėn
    .split-right = Padalyti dešinėn
    .close-split = Uždaryti padalijimą
    .tab = Kortelė
    .change-tab-title = Keisti kortelės pavadinimą…
    .new-tab = Nauja kortelė
    .close-tab = Uždaryti kortelę
    .window = Langas
    .change-window-title = Keisti lango pavadinimą…
    .new-window = Naujas langas
    .close-window = Uždaryti langą
    .config = Konfigūracija
    .open-config = Atidaryti konfigūraciją sistemos redaktoriuje
    .open-config-new-window = Atidaryti konfigūraciją naujame lange
    .reload-config = Iš naujo įkelti konfigūraciją

tab-color-dialog =
    .cancel = Atšaukti

title-dialog =
    { $target ->
        [tab] Keisti kortelės pavadinimą
        [window] Keisti lango pavadinimą
       *[surface] Keisti terminalo pavadinimą
    }
    .body = Palikite tuščią, kad atkurtumėte numatytąjį pavadinimą.
    .cancel = Atšaukti
    .ok = Gerai

window-header =
    .new-tab = Nauja kortelė
    .new-split = Naujas padalijimas
    .view-open-tabs = Peržiūrėti atidarytas korteles
    .main-menu = Pagrindinis meniu

window-toast =
    .config-reloaded = Konfigūracija įkelta iš naujo
    .copied = Nukopijuota į iškarpinę
    .cleared = Iškarpinė išvalyta

window-split-menu =
    .split-up = Padalyti aukštyn
    .split-down = Padalyti žemyn
    .split-left = Padalyti kairėn
    .split-right = Padalyti dešinėn

window-main-menu =
    .copy = Kopijuoti
    .paste = Įklijuoti
    .change-window-title = Keisti lango pavadinimą…
    .new-window = Naujas langas
    .close-window = Uždaryti langą
    .change-tab-title = Keisti kortelės pavadinimą…
    .new-tab = Nauja kortelė
    .close-tab = Uždaryti kortelę
    .split = Padalyti
    .change-title = Keisti pavadinimą…
    .split-up = Padalyti aukštyn
    .split-down = Padalyti žemyn
    .split-left = Padalyti kairėn
    .split-right = Padalyti dešinėn
    .clear = Išvalyti
    .reset = Nustatyti iš naujo
    .command-palette = Komandų paletė
    .terminal-inspector = Terminalo inspektorius
    .config = Konfigūracija
    .open-config = Atidaryti konfigūraciją sistemos redaktoriuje
    .open-config-new-window = Atidaryti konfigūraciją naujame lange
    .reload-config = Iš naujo įkelti konfigūraciją
    .about = Apie { -app-name }
    .quit = Išeiti

window-tab-menu =
    .change-tab-title = Keisti kortelės pavadinimą…

command-reset = Nustatyti terminalą iš naujo
    .description = Atkurti pradinę švarią terminalo būseną.

command-copy-to-clipboard-mixed = Kopijuoti į iškarpinę
    .description = Kopijuoti pažymėtą tekstą į iškarpinę paprastu ir formatuotu pavidalu.

command-copy-to-clipboard-plain = Kopijuoti pažymėtą tekstą į iškarpinę kaip paprastąjį tekstą
    .description = Kopijuoti pažymėtą tekstą į iškarpinę kaip paprastąjį tekstą.

command-copy-to-clipboard-vt = Kopijuoti pažymėtą tekstą į iškarpinę kaip ANSI sekas
    .description = Kopijuoti pažymėtą tekstą į iškarpinę kaip ANSI valdymo sekas.

command-copy-to-clipboard-html = Kopijuoti pažymėtą tekstą į iškarpinę kaip HTML
    .description = Kopijuoti pažymėtą tekstą į iškarpinę kaip HTML.

command-copy-url-to-clipboard = Kopijuoti URL į iškarpinę
    .description = Kopijuoti po žymekliu esantį URL į iškarpinę.

command-copy-title-to-clipboard = Kopijuoti terminalo pavadinimą į iškarpinę
    .description = Kopijuoti terminalo pavadinimą į iškarpinę. Jei terminalo pavadinimas nenustatytas, nieko nebus daroma.

command-paste-from-clipboard = Įklijuoti iš iškarpinės
    .description = Įklijuoti pagrindinės iškarpinės turinį.

command-paste-from-selection = Įklijuoti iš pažymėjimo
    .description = Įklijuoti pažymėjimo iškarpinės turinį.

command-start-search = Pradėti paiešką
    .description = Pradėti paiešką, jei ji dar nevykdoma.

command-search-selection = Ieškoti pažymėto teksto
    .description = Pradėti šiuo metu pažymėto teksto paiešką.

command-end-search = Baigti paiešką
    .description = Baigti vykdomą paiešką, jei tokia yra, ir paslėpti visus grafinės sąsajos elementus.

command-navigate-search-next = Kitas paieškos rezultatas
    .description = Pereiti prie kito paieškos rezultato, jei toks yra.

command-navigate-search-previous = Ankstesnis paieškos rezultatas
    .description = Pereiti prie ankstesnio paieškos rezultato, jei toks yra.

command-increase-font-size = Padidinti šrifto dydį
    .description = Padidinti šrifto dydį 1 punktu.

command-decrease-font-size = Sumažinti šrifto dydį
    .description = Sumažinti šrifto dydį 1 punktu.

command-reset-font-size = Atkurti šrifto dydį
    .description = Atkurti numatytąjį šrifto dydį.

command-clear-screen = Išvalyti ekraną
    .description = Išvalyti ekraną ir slinkimo istoriją.

command-select-all = Pažymėti viską
    .description = Pažymėti visą tekstą ekrane.

command-scroll-to-top = Slinkti į viršų
    .description = Slinkti į ekrano viršų.

command-scroll-to-bottom = Slinkti į apačią
    .description = Slinkti į ekrano apačią.

command-scroll-to-selection = Slinkti iki pažymėto teksto
    .description = Slinkti iki pažymėto teksto.

command-scroll-page-up = Slinkti puslapiu aukštyn
    .description = Paslinkti ekraną vienu puslapiu aukštyn.

command-scroll-page-down = Slinkti puslapiu žemyn
    .description = Paslinkti ekraną vienu puslapiu žemyn.

command-write-screen-file-copy = Įrašyti ekrano turinį į laikinąjį failą ir kopijuoti kelią
    .description = Įrašyti ekrano turinį į laikinąjį failą ir nukopijuoti jo kelią į iškarpinę.

command-write-screen-file-paste = Įrašyti ekrano turinį į laikinąjį failą ir įklijuoti kelią
    .description = Įrašyti ekrano turinį į laikinąjį failą ir įklijuoti jo kelią į failą.

command-write-screen-file-open = Įrašyti ekrano turinį į laikinąjį failą ir atidaryti
    .description = Įrašyti ekrano turinį į laikinąjį failą ir jį atidaryti.

command-write-screen-file-copy-html = Įrašyti ekrano turinį kaip HTML į laikinąjį failą ir kopijuoti kelią
    .description = Įrašyti ekrano turinį kaip HTML į laikinąjį failą ir nukopijuoti jo kelią į iškarpinę.

command-write-screen-file-paste-html = Įrašyti ekrano turinį kaip HTML į laikinąjį failą ir įklijuoti kelią
    .description = Įrašyti ekrano turinį kaip HTML į laikinąjį failą ir įklijuoti jo kelią į failą.

command-write-screen-file-open-html = Įrašyti ekrano turinį kaip HTML į laikinąjį failą ir atidaryti
    .description = Įrašyti ekrano turinį kaip HTML į laikinąjį failą ir jį atidaryti.

command-write-screen-file-copy-vt = Įrašyti ekrano turinį kaip ANSI sekas į laikinąjį failą ir kopijuoti kelią
    .description = Įrašyti ekrano turinį kaip ANSI valdymo sekas į laikinąjį failą ir nukopijuoti jo kelią į iškarpinę.

command-write-screen-file-paste-vt = Įrašyti ekrano turinį kaip ANSI sekas į laikinąjį failą ir įklijuoti kelią
    .description = Įrašyti ekrano turinį kaip ANSI valdymo sekas į laikinąjį failą ir įklijuoti jo kelią į failą.

command-write-screen-file-open-vt = Įrašyti ekrano turinį kaip ANSI sekas į laikinąjį failą ir atidaryti
    .description = Įrašyti ekrano turinį kaip ANSI valdymo sekas į laikinąjį failą ir jį atidaryti.

command-write-selection-file-copy = Įrašyti pažymėtą tekstą į laikinąjį failą ir kopijuoti kelią
    .description = Įrašyti pažymėtą tekstą į laikinąjį failą ir nukopijuoti jo kelią į iškarpinę.

command-write-selection-file-paste = Įrašyti pažymėtą tekstą į laikinąjį failą ir įklijuoti kelią
    .description = Įrašyti pažymėtą tekstą į laikinąjį failą ir įklijuoti jo kelią į failą.

command-write-selection-file-open = Įrašyti pažymėtą tekstą į laikinąjį failą ir atidaryti
    .description = Įrašyti pažymėtą tekstą į laikinąjį failą ir jį atidaryti.

command-write-selection-file-copy-html = Įrašyti pažymėtą tekstą kaip HTML į laikinąjį failą ir kopijuoti kelią
    .description = Įrašyti pažymėtą tekstą kaip HTML į laikinąjį failą ir nukopijuoti jo kelią į iškarpinę.

command-write-selection-file-paste-html = Įrašyti pažymėtą tekstą kaip HTML į laikinąjį failą ir įklijuoti kelią
    .description = Įrašyti pažymėtą tekstą kaip HTML į laikinąjį failą ir įklijuoti jo kelią į failą.

command-write-selection-file-open-html = Įrašyti pažymėtą tekstą kaip HTML į laikinąjį failą ir atidaryti
    .description = Įrašyti pažymėtą tekstą kaip HTML į laikinąjį failą ir jį atidaryti.

command-write-selection-file-copy-vt = Įrašyti pažymėtą tekstą kaip ANSI sekas į laikinąjį failą ir kopijuoti kelią
    .description = Įrašyti pažymėtą tekstą kaip ANSI valdymo sekas į laikinąjį failą ir nukopijuoti jo kelią į iškarpinę.

command-write-selection-file-paste-vt = Įrašyti pažymėtą tekstą kaip ANSI sekas į laikinąjį failą ir įklijuoti kelią
    .description = Įrašyti pažymėtą tekstą kaip ANSI valdymo sekas į laikinąjį failą ir įklijuoti jo kelią į failą.

command-write-selection-file-open-vt = Įrašyti pažymėtą tekstą kaip ANSI sekas į laikinąjį failą ir atidaryti
    .description = Įrašyti pažymėtą tekstą kaip ANSI valdymo sekas į laikinąjį failą ir jį atidaryti.

command-new-window = Naujas langas
    .description = Atidaryti naują langą.

command-new-tab = Nauja kortelė
    .description = Atidaryti naują kortelę.

command-move-tab-left = Perkelti kortelę kairėn
    .description = Perkelti dabartinę kortelę kairėn.

command-move-tab-right = Perkelti kortelę dešinėn
    .description = Perkelti dabartinę kortelę dešinėn.

command-move-tab-to-new-window = Perkelti kortelę į naują langą
    .description = Perkelti dabartinę kortelę į naują langą.

command-toggle-tab-overview = Rodyti arba slėpti kortelių apžvalgą
    .description = Rodyti arba slėpti kortelių apžvalgą.

command-prompt-surface-title = Keisti terminalo pavadinimą…
    .description = Paprašyti įvesti naują dabartinio terminalo pavadinimą.

command-prompt-tab-title = Keisti kortelės pavadinimą…
    .description = Paprašyti įvesti naują dabartinės kortelės pavadinimą.

command-prompt-window-title = Keisti lango pavadinimą…

command-new-split-left = Padalyti kairėn
    .description = Padalyti terminalą kairėn.

command-new-split-right = Padalyti dešinėn
    .description = Padalyti terminalą dešinėn.

command-new-split-up = Padalyti aukštyn
    .description = Padalyti terminalą aukštyn.

command-new-split-down = Padalyti žemyn
    .description = Padalyti terminalą žemyn.

command-goto-split-previous = Aktyvinti ankstesnį padalijimą
    .description = Aktyvinti ankstesnį padalijimą, jei toks yra.

command-goto-split-next = Aktyvinti kitą padalijimą
    .description = Aktyvinti kitą padalijimą, jei toks yra.

command-goto-split-left = Aktyvinti padalijimą kairėje
    .description = Aktyvinti padalijimą kairėje, jei toks yra.

command-goto-split-right = Aktyvinti padalijimą dešinėje
    .description = Aktyvinti padalijimą dešinėje, jei toks yra.

command-goto-split-up = Aktyvinti padalijimą viršuje
    .description = Aktyvinti padalijimą viršuje, jei toks yra.

command-goto-split-down = Aktyvinti padalijimą apačioje
    .description = Aktyvinti padalijimą apačioje, jei toks yra.

command-goto-window-previous = Aktyvinti ankstesnį langą
    .description = Aktyvinti ankstesnį langą, jei toks yra.

command-goto-window-next = Aktyvinti kitą langą
    .description = Aktyvinti kitą langą, jei toks yra.

command-toggle-split-zoom = Išdidinti arba atkurti padalijimą
    .description = Išdidinti dabartinį padalijimą arba atkurti jo dydį.

command-toggle-readonly = Įjungti arba išjungti tik skaitymo režimą
    .description = Įjungti arba išjungti dabartinio terminalo tik skaitymo režimą.

command-equalize-splits = Suvienodinti padalijimus
    .description = Suvienodinti visų padalijimų dydžius.

command-reset-window-size = Atkurti lango dydį
    .description = Atkurti numatytąjį lango dydį.

command-inspector-toggle = Rodyti arba slėpti inspektorių
    .description = Rodyti arba slėpti konkretų inspektorių.

command-show-gtk-inspector = Rodyti GTK inspektorių
    .description = Rodyti GTK inspektorių.

command-show-on-screen-keyboard = Rodyti ekrano klaviatūrą
    .description = Rodyti ekrano klaviatūrą, jei ji pasiekiama.

command-open-config-os-open = Atidaryti konfigūraciją sistemos redaktoriuje
    .description = Atidaryti konfigūracijos failą numatytuoju operacinės sistemos redaktoriumi.

command-open-config-new-window = Atidaryti konfigūraciją naujame terminalo lange
    .description = Atidaryti konfigūracijos failą naujame lange su $EDITOR arba $VISUAL.

command-reload-config = Iš naujo įkelti konfigūraciją
    .description = Iš naujo įkelti konfigūracijos failą.

command-close-surface = Uždaryti terminalą
    .description = Uždaryti dabartinį terminalą.

command-close-tab-this = Uždaryti kortelę
    .description = Uždaryti dabartinę kortelę.

command-close-tab-other = Uždaryti kitas korteles
    .description = Uždaryti visas šio lango korteles, išskyrus dabartinę.

command-close-tab-right = Uždaryti korteles dešinėje
    .description = Uždaryti visas korteles dabartinės kortelės dešinėje.

command-close-window = Uždaryti langą
    .description = Uždaryti dabartinį langą.

command-close-all-windows = Uždaryti visus langus
    .description = Uždaryti visus langus.

command-toggle-maximize = Išdidinti arba atkurti langą
    .description = Išdidinti dabartinį langą arba atkurti jo dydį.

command-toggle-fullscreen = Įjungti arba išjungti viso ekrano režimą
    .description = Įjungti arba išjungti dabartinio lango viso ekrano režimą.

command-toggle-window-decorations = Rodyti arba slėpti lango dekoracijas
    .description = Rodyti arba slėpti konkretaus lango dekoracijas.

command-toggle-window-float-on-top = Įjungti arba išjungti lango rodymą virš kitų
    .description = Įjungti arba išjungti dabartinio lango rodymą virš kitų.

command-toggle-secure-input = Įjungti arba išjungti saugios įvesties režimą
    .description = Įjungti arba išjungti saugios įvesties režimą.

command-toggle-mouse-reporting = Įjungti arba išjungti pelės įvykių perdavimą
    .description = Įjungti arba išjungti pelės įvykių perdavimą terminale veikiančioms programoms.

command-toggle-background-opacity = Perjungti fono nepermatomumą
    .description = Perjungti lango, kuris buvo paleistas permatomas, fono nepermatomumą.

command-check-for-updates = Tikrinti, ar yra naujinimų
    .description = Tikrinti, ar yra programos naujinimų.

command-undo = Atšaukti
    .description = Atšaukti paskutinį veiksmą.

command-redo = Pakartoti
    .description = Pakartoti paskutinį atšauktą veiksmą.

command-quit = Išeiti
    .description = Išeiti iš programos.

command-text-ghost =
    .description = Įleiskite truputį { -app-name } į savo terminalą.
