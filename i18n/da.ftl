### Danish translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Carl Villads Priisholm <carl.priisholm@gmail.com>, 2026.
### Karl G. Nielsen <karl@bacano.dk>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } udviklerne

global-keybind-unavailable = Global tastaturgenvej utilgængelig
    .revoked = Tastaturgenvejen blev ophævet af systemet.
    .denied = Tastaturgenvejen blev afvist af systemet.

export-io-events-dialog = Eksportér terminal IO-begivenheder
    .accept = Eksportér
    .cancel = Annullér

config-editor-window-title = Redigerer konfigurationsfil { $path }

clipboard-confirm-dialog = Autorisér adgang til udklipsholderen
    .deny = Afvis
    .allow = Tillad
    .write-body = Et program prøver at skrive til udklipsholderen. Indholdet af den nuværende udklipsholder er vist nedenfor.
    .read-body = Et program prøver at læse fra udklipsholderen. Indholdet af den nuværende udklipsholder er vist nedenfor.
    .unsafe-paste-heading = Advarsel: Potentielt usikker indsætning
    .unsafe-paste-body = Det kan være farligt at indsætte denne tekst i terminalen, da det ligner, at en eller flere kommandoer vil blive kørt.
    .remember = Husk mit valg for denne deling
    .remember-hint = Genindlæs konfigurationen for at se denne dialog igen

close-confirm-dialog =
    { $target ->
        [app] Afslut { -app-name }?
        [tab] Luk fane?
        [window] Luk vindue?
       *[surface] Luk opdeling?
    }
    .body =
        { $target ->
            [app] Alle terminalsessioner vil blive afsluttet.
            [tab] Alle terminalsessioner i denne fane vil blive afsluttet.
            [window] Alle terminalsessioner i dette vindue vil blive afsluttet.
           *[surface] Den kørende proces i denne opdeling vil blive afsluttet.
        }
    .cancel = Annullér
    .close = Luk

command-palette =
    .placeholder = Kør en kommando…

command-finished-notification =
    .finished = Kommandoen er færdig
    .succeeded = Kommandoen lykkedes
    .failed = Kommandoen fejlede

child-exited-banner =
    .succeeded = Kommandoen lykkedes
    .failed = Kommandoen fejlede
    .close = Luk

config-errors-dialog = Konfigurationsfejl
    .body = Der blev fundet en eller flere konfigurationsfejl. Gennemgå fejlene nedenfor, og genindlæs derefter konfigurationen, eller ignorer fejlene.
    .ignore = Ignorer
    .reload = Genindlæs konfiguration

debug-warning = ⚠️ Du kører et debug build af { -app-name }! Ydeevnen vil være nedsat.

inspector-window = { -app-name }: Terminal-inspektør

search-overlay =
    .placeholder = Find…
    .previous = Forrige match
    .next = Næste match
    .close = Luk

surface-error-page = Åh nej.
    .description = Det var ikke muligt at anskaffe en OpenGL kontekst for rendering.

surface-read-only = Skrivebeskyttet
    .tooltip = Denne terminal er i skrivebeskyttet tilstand. Du kan stadig se, vælge, og scrolle gennem indholdet, men ingen anslag vil blive sendt til det kørende program.

surface-context-menu =
    .copy = Kopiér
    .paste = Sæt ind
    .notify-on-next-command-finish = Giv mig besked når den næste kommando er færdig
    .clear = Ryd
    .reset = Nulstil
    .split = Opdel
    .change-title = Skift titel…
    .split-up = Del opad
    .split-down = Del nedad
    .split-left = Del mod venstre
    .split-right = Del mod højre
    .close-split = Luk deling
    .tab = Fane
    .change-tab-title = Skift fanetitel…
    .new-tab = Ny fane
    .close-tab = Luk fane
    .window = Vindue
    .change-window-title = Skift titel på vindue…
    .new-window = Nyt vindue
    .close-window = Luk vindue
    .config = Konfiguration
    .open-config = Åbn konfiguration i styresystemets redigeringsprogram
    .open-config-new-window = Åbn konfiguration i nyt vindue
    .reload-config = Genindlæs konfiguration

tab-color-dialog =
    .cancel = Annullér

title-dialog =
    { $target ->
        [tab] Skift fanetitel
        [window] Skift vinduestitel
       *[surface] Skift terminaltitlen
    }
    .body = Lad feltet stå tomt for at gendanne standardtitlen.
    .cancel = Annullér
    .ok = OK

window-header =
    .new-tab = Ny fane
    .new-split = Ny opdeling
    .view-open-tabs = Vis åbne faner
    .main-menu = Hovedmenu

window-toast =
    .config-reloaded = Konfigurationen blev genindlæst
    .copied = Kopieret til udklipsholder
    .cleared = Udklipsholderen blev ryddet

window-split-menu =
    .split-up = Del opad
    .split-down = Del nedad
    .split-left = Del mod venstre
    .split-right = Del mod højre

window-main-menu =
    .copy = Kopiér
    .paste = Sæt ind
    .change-window-title = Skift titel på vindue…
    .new-window = Nyt vindue
    .close-window = Luk vindue
    .change-tab-title = Skift fanetitel…
    .new-tab = Ny fane
    .close-tab = Luk fane
    .split = Opdel
    .change-title = Skift titel…
    .split-up = Del opad
    .split-down = Del nedad
    .split-left = Del mod venstre
    .split-right = Del mod højre
    .clear = Ryd
    .reset = Nulstil
    .command-palette = Kommandopalet
    .terminal-inspector = Terminalinspektør
    .config = Konfiguration
    .open-config = Åbn konfiguration i styresystemets redigeringsprogram
    .open-config-new-window = Åbn konfiguration i nyt vindue
    .reload-config = Genindlæs konfiguration
    .about = Om { -app-name }
    .quit = Afslut

window-tab-menu =
    .change-tab-title = Skift fanetitel…

command-reset = Nulstil terminal
    .description = Nulstil terminalen fuldstændigt.

command-copy-to-clipboard-mixed = Kopiér til udklipsholder
    .description = Kopiér den valgte tekst i både almindelig og stiliseret format til udklipsholderen.

command-copy-to-clipboard-plain = Kopiér markering som almindelig tekst til udklipsholderen
    .description = Kopiér den valgte tekst som almindelig tekst til udklipsholderen.

command-copy-to-clipboard-vt = Kopiér markering som ANSI-sekvenser til udklipsholderen
    .description = Kopiér den valgte tekst som ANSI escape-sekvenser til udklipsholderen.

command-copy-to-clipboard-html = Kopiér markering som HTML til udklipsholderen
    .description = Kopiér den valgte tekst som HTML til udklipsholderen.

command-copy-url-to-clipboard = Kopiér URL til udklipsholder
    .description = Kopiér URL'en under musen til udklipsholderen.

command-copy-title-to-clipboard = Kopiér terminaltitel til udklipsholder
    .description = Kopiér terminaltitlen til udklipsholderen. Hvis ingen terminaltitel er angivet, har dette ingen effekt.

command-paste-from-clipboard = Sæt ind fra udklipsholder
    .description = Indsæt indholdet fra den primære udklipsholder.

command-paste-from-selection = Sæt ind fra markering
    .description = Indsæt indholdet fra udklipsholderen for markeringer.

command-start-search = Start søgning
    .description = Start en søgning, hvis en ikke allerede er aktiv.

command-search-selection = Søg i markering
    .description = Start en søgning i den aktuelle tekstmarkering.

command-end-search = Afslut søgning
    .description = Afslut den nuværende søgning hvis den findes, og skjul eventuelle GUI-elementer.

command-navigate-search-next = Næste søgeresultat
    .description = Navigér til det næste søgeresultat, hvis det findes.

command-navigate-search-previous = Forrige søgeresultat
    .description = Navigér til det forrige søgeresultat, hvis det findes.

command-increase-font-size = Øg skriftstørrelse
    .description = Øg skriftstørrelsen med 1 punkt.

command-decrease-font-size = Formindsk skriftstørrelse
    .description = Formindsk skriftstørrelsen med 1 punkt.

command-reset-font-size = Nulstil skriftstørrelse
    .description = Nulstil skriftstørrelsen til standardindstillingen.

command-clear-screen = Ryd skærm
    .description = Ryd skærmen og rul tilbage.

command-select-all = Vælg alt
    .description = Markér al tekst på skærmen.

command-scroll-to-top = Rul til toppen
    .description = Rul til toppen af skærmen.

command-scroll-to-bottom = Rul til bunden
    .description = Rul ned til bunden af skærmen.

command-scroll-to-selection = Rul til markering
    .description = Rul hen til den markerede tekst.

command-scroll-page-up = Rul side op
    .description = Rul skærmen op med en side.

command-scroll-page-down = Rul side ned
    .description = Rul skærmen ned med en side.

command-write-screen-file-copy = Kopiér skærm til midlertidig fil og kopiér sti
    .description = Kopiér indholdet af skærmen til en midlertidig fil, og kopiér stien til udklipsholderen.

command-write-screen-file-paste = Kopiér skærm til midlertidig fil og indsæt sti
    .description = Kopiér indholdet af skærmen til en midlertidig fil, og indsæt stien til filen.

command-write-screen-file-open = Kopiér skærm til midlertidig fil og åbn
    .description = Kopiér indholdet af skærmen til en midlertidig fil, og åbn den.

command-write-screen-file-copy-html = Kopiér skærm som HTML til midlertidig fil og kopiér sti
    .description = Kopiér indholdet af skærmen som HTML til en midlertidig fil, og kopiér stien til udklipsholderen.

command-write-screen-file-paste-html = Kopiér skærm som HTML til midlertidig fil og indsæt sti
    .description = Kopiér indholdet af skærmen som HTML til en midlertidig fil, og indsæt stien til filen.

command-write-screen-file-open-html = Kopiér skærm som HTML til midlertidig fil og åbn
    .description = Kopiér indholdet af skærmen som HTML til en midlertidig fil, og åbn den.

command-write-screen-file-copy-vt = Kopiér skærm som ANSI-sekvenser til midlertidig fil og kopiér sti
    .description = Kopiér indholdet af skærmen som ANSI escape-sekvenser til en midlertidig fil, og kopiér stien til udklipsholderen.

command-write-screen-file-paste-vt = Kopiér skærm som ANSI-sekvenser til midlertidig fil og indsæt sti
    .description = Kopiér indholdet af skærmen som ANSI escape-sekvenser til en midlertidig fil, og indsæt stien til filen.

command-write-screen-file-open-vt = Kopiér skærm som ANSI-sekvenser til midlertidig fil og åbn
    .description = Kopiér indholdet af skærmen som ANSI escape-sekvenser til en midlertidig fil, og åbn den.

command-write-selection-file-copy = Kopiér markering til midlertidig fil og kopiér sti
    .description = Kopiér indholdet af markeringen til en midlertidig fil, og kopiér stien til udklipsholderen.

command-write-selection-file-paste = Kopiér markering til midlertidig fil og indsæt sti
    .description = Kopiér indholdet af markeringen til en midlertidig fil, og indsæt stien til filen.

command-write-selection-file-open = Kopiér markering til midlertidig fil og åbn
    .description = Kopiér indholdet af markeringen til en midlertidig fil, og åbn den.

command-write-selection-file-copy-html = Kopiér markering som HTML til midlertidig fil og kopiér sti
    .description = Kopiér indholdet af markeringen som HTML til en midlertidig fil, og kopiér stien til udklipsholderen.

command-write-selection-file-paste-html = Kopiér markering som HTML til midlertidig fil og indsæt sti
    .description = Kopiér indholdet af markeringen som HTML til en midlertidig fil, og indsæt stien til filen.

command-write-selection-file-open-html = Kopiér markering som HTML til midlertidig fil og åbn
    .description = Kopiér indholdet af markeringen som HTML til en midlertidig fil, og åbn den.

command-write-selection-file-copy-vt = Kopiér markering som ANSI-sekvenser til midlertidig fil og kopiér sti
    .description = Kopiér indholdet af markeringen som ANSI escape-sekvenser til en midlertidig fil, og kopiér stien til udklipsholderen.

command-write-selection-file-paste-vt = Kopiér markering som ANSI-sekvenser til midlertidig fil og indsæt sti
    .description = Kopiér indholdet af markeringen som ANSI escape-sekvenser til en midlertidig fil, og indsæt stien til filen.

command-write-selection-file-open-vt = Kopiér markering som ANSI-sekvenser til midlertidig fil og åbn
    .description = Kopiér indholdet af markeringen som ANSI escape-sekvenser til en midlertidig fil, og åbn den.

command-new-window = Nyt vindue
    .description = Åbn et nyt vindue.

command-new-tab = Ny fane
    .description = Åbn en ny fane.

command-move-tab-left = Ryk fane til venstre
    .description = Ryk den nuværende fane til venstre.

command-move-tab-right = Ryk fane til højre
    .description = Ryk den nuværende fane til højre.

command-move-tab-to-new-window = Ryk fane til nyt vindue
    .description = Ryk den nuværende fane til et nyt vindue.

command-toggle-tab-overview = Slå faneoversigt til/fra
    .description = Slå faneoversigten til eller fra.

command-prompt-surface-title = Skift terminaltitel…
    .description = Angiv en ny titel for den nuværende terminal.

command-prompt-tab-title = Skift fanetitel…
    .description = Angiv en ny titel for den nuværende fane.

command-prompt-window-title = Skift titel på vindue…

command-new-split-left = Del mod venstre
    .description = Del terminalen mod venstre.

command-new-split-right = Del mod højre
    .description = Del terminalen mod højre.

command-new-split-up = Del opad
    .description = Del terminalen opad.

command-new-split-down = Del nedad
    .description = Del terminalen nedad.

command-goto-split-previous = Fokusopdeling: Forrige
    .description = Fokusér på den tidligere deling, hvis der er en.

command-goto-split-next = Fokusopdeling: Næste
    .description = Fokusér på den næste deling, hvis der er en.

command-goto-split-left = Fokusopdeling: Venstre
    .description = Fokusér på delingen til venstre, hvis den findes.

command-goto-split-right = Fokusopdeling: Højre
    .description = Fokusér på delingen til højre, hvis den findes.

command-goto-split-up = Fokusopdeling: Opad
    .description = Fokusér på ovenstående deling, hvis den findes.

command-goto-split-down = Fokusopdeling: Nedad
    .description = Fokusér på nedenstående deling, hvis den findes.

command-goto-window-previous = Fokusvindue: Forrige
    .description = Fokusér på det tidligere vindue, hvis der er et.

command-goto-window-next = Fokusvindue: Næste
    .description = Fokusér på det næste vindue, hvis der er et.

command-toggle-split-zoom = Slå delingszoom til/fra
    .description = Skift zoomtilstand for den aktuelle deling.

command-toggle-readonly = Slå skrivebeskyttet tilstand til/fra
    .description = Slå skrivebeskyttet tilstand til eller fra for den aktuelle overflade.

command-equalize-splits = Udlign opdelinger
    .description = Udlign størrelsen af alle opdelinger.

command-reset-window-size = Nulstil vinduesstørrelse
    .description = Nulstil vinduestørrelsen til standardindstillingen.

command-inspector-toggle = Slå inspektør til/fra
    .description = Slå inspektøren til eller fra.

command-show-gtk-inspector = Vis GTK-inspektør
    .description = Vis GTK-inspektøren.

command-show-on-screen-keyboard = Vis tastatur på skærmen
    .description = Vis tastaturet på skærmen, hvis det er til stede.

command-open-config-os-open = Åbn konfiguration med styresystemets redigeringsprogram
    .description = Åbn konfigurationen med styresystemets standardredigeringsprogram.

command-open-config-new-window = Åbn konfiguration i nyt terminalvindue
    .description = Åbn konfigurationsfilen i et nyt vindue med $EDITOR eller $VISUAL.

command-reload-config = Genindlæs konfiguration
    .description = Genindlæs konfigurationsfilen.

command-close-surface = Luk terminal
    .description = Luk den nuværende terminal.

command-close-tab-this = Luk fane
    .description = Luk den nuværende fane.

command-close-tab-other = Luk andre faner
    .description = Luk alle faner i dette vindue, bortset fra den nuværende.

command-close-tab-right = Luk alle faner til højre
    .description = Luk alle faner til højre for den nuværende.

command-close-window = Luk vindue
    .description = Luk det nuværende vindue.

command-close-all-windows = Luk alle vinduer
    .description = Luk alle vinduer.

command-toggle-maximize = Slå maksimering til/fra
    .description = Slå den maksimerede tilstand af det nuværende vindue til eller fra.

command-toggle-fullscreen = Slå fuld skærm til/fra
    .description = Slå fuldskærmstilstanden til eller fra for det nuværende vindue.

command-toggle-window-decorations = Slå vinduesdekorationer til/fra
    .description = Slå vinduesdekorationerne til eller fra.

command-toggle-window-float-on-top = Slå 'altid øverst' til/fra
    .description = Slå tilstanden for altid at vise vinduet øverst til eller fra.

command-toggle-secure-input = Slå sikkert input til/fra
    .description = Slå tilstanden for sikkert input til eller fra.

command-toggle-mouse-reporting = Slå muserapportering til/fra
    .description = Slå til eller fra, om musehændelser skal rapporteres til terminalprogrammer.

command-toggle-background-opacity = Slå baggrundsgennemskinnelighed til/fra
    .description = Slå baggrundsgennemskinneligheden til eller fra for et vindue, der startede som gennemsigtigt.

command-check-for-updates = Søg efter opdateringer
    .description = Søg efter opdateringer til programmet.

command-undo = Fortryd
    .description = Fortryd den sidste handling.

command-redo = Gentag
    .description = Gentag den sidste fortrudte handling.

command-quit = Afslut
    .description = Afslut programmet.

command-text-ghost =
    .description = Sæt en lille { -app-name } i din terminal.
