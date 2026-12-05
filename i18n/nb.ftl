### Norwegian Bokmal translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Hanna Rose <me@hanna.lol>, 2025.
### Uzair Aftab <git@uzaaft.me>, 2025.
### Christoffer Tønnessen <christoffer@cto.gg>, 2025.
### cryptocode <cryptocode@zolo.io>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name }-utviklere

global-keybind-unavailable = Global tastatursnarvei er utilgjengelig
    .revoked = Tastatursnarveien ble tilbakekalt av systemet.
    .denied = Tastatursnarveien ble avvist av systemet.

export-io-events-dialog = Eksporter terminalens IO-hendelser
    .accept = Eksporter
    .cancel = Avbryt

config-editor-window-title = Redigerer konfigurasjonsfilen { $path }

clipboard-confirm-dialog = Gi tilgang til utklippstavlen
    .deny = Avslå
    .allow = Tillat
    .write-body = En applikasjon forsøker å skrive til utklippstavlen. Gjeldende utklippstavleinnhold er vist nedenfor.
    .read-body = En applikasjon forsøker å lese fra utklippstavlen. Gjeldende utklippstavleinnhold er vist nedenfor.
    .unsafe-paste-heading = Adarsel: Innliming kan være utrygt
    .unsafe-paste-body = Det ser ut som at kommandoer vil bli kjørt hvis du limer inn dette, vurder om du mener det er trygt.
    .remember = Husk valget for dette delte vinduet
    .remember-hint = Last inn konfigurasjonen på nytt for å vise denne meldingen igjen

close-confirm-dialog =
    { $target ->
        [app] Avslutt { -app-name }?
        [tab] Lukk fane?
        [window] Lukk vindu?
       *[surface] Lukk delt vindu?
    }
    .body =
        { $target ->
            [app] Alle terminaløkter vil bli avsluttet.
            [tab] Alle terminaløkter i denne fanen vil bli avsluttet.
            [window] Alle terminaløkter i dette vinduet vil bli avsluttet.
           *[surface] Den kjørende prosessen for denne splitten vil bli avsluttet.
        }
    .cancel = Avbryt
    .close = Lukk

command-palette =
    .placeholder = Kjør en kommando…

command-finished-notification =
    .finished = Kommando fullført
    .succeeded = Kommandoen lyktes
    .failed = Kommandoen mislyktes

child-exited-banner =
    .succeeded = Kommandoen lyktes
    .failed = Kommandoen mislyktes
    .close = Lukk

config-errors-dialog = Konfigurasjonsfeil
    .body = Det ble funnet én eller flere konfigurasjonsfeil. Se gjennom feilene nedenfor, og last inn konfigurasjonen din på nytt eller ignorer feilene.
    .ignore = Ignorer
    .reload = Last inn konfigurasjonen på nytt

debug-warning = ⚠️ Du kjører et debug-bygg av { -app-name }. Debug-bygg har redusert ytelse.

inspector-window = { -app-name }: Terminalinspektør

search-overlay =
    .placeholder = Finn…
    .previous = Forrige treff
    .next = Neste treff
    .close = Lukk

surface-error-page = Å, nei.
    .description = Kan ikke hente en OpenGL-kontekst for rendering.

surface-read-only = Skrivebeskyttet
    .tooltip = Denne terminalen er i skrivebeskyttet modus. Du kan fortsatt se, markere og bla gjennom innholdet, men ingen inndatahendelser vil bli sendt til den kjørende applikasjonen.

surface-context-menu =
    .copy = Kopier
    .paste = Lim inn
    .notify-on-next-command-finish = Varsle når neste kommando fullføres
    .clear = Tøm
    .reset = Nullstill
    .split = Del vindu
    .change-title = Endre tittel…
    .split-up = Del oppover
    .split-down = Del nedover
    .split-left = Del til venstre
    .split-right = Del til høyre
    .close-split = Lukk delt vindu
    .tab = Fane
    .change-tab-title = Endre fanetittel…
    .new-tab = Ny fane
    .close-tab = Lukk fane
    .window = Vindu
    .change-window-title = Endre vindustittel…
    .new-window = Nytt vindu
    .close-window = Lukk vindu
    .config = Konfigurasjon
    .open-config = Åpne konfigurasjonen i OS-editoren
    .open-config-new-window = Åpne konfigurasjonen i et nytt vindu
    .reload-config = Last inn konfigurasjonen på nytt

tab-color-dialog =
    .cancel = Avbryt

title-dialog =
    { $target ->
        [tab] Endre fanetittel
        [window] Endre vindustittel
       *[surface] Endre terminaltittel
    }
    .body = Blank verdi gjenoppretter standardtittelen.
    .cancel = Avbryt
    .ok = OK

window-header =
    .new-tab = Ny fane
    .new-split = Del opp vindu
    .view-open-tabs = Se åpne faner
    .main-menu = Hovedmeny

window-toast =
    .config-reloaded = Konfigurasjonen ble lastet på nytt
    .copied = Kopiert til utklippstavlen
    .cleared = Utklippstavle tømt

window-split-menu =
    .split-up = Del oppover
    .split-down = Del nedover
    .split-left = Del til venstre
    .split-right = Del til høyre

window-main-menu =
    .copy = Kopier
    .paste = Lim inn
    .change-window-title = Endre vindustittel…
    .new-window = Nytt vindu
    .close-window = Lukk vindu
    .change-tab-title = Endre fanetittel…
    .new-tab = Ny fane
    .close-tab = Lukk fane
    .split = Del vindu
    .change-title = Endre tittel…
    .split-up = Del oppover
    .split-down = Del nedover
    .split-left = Del til venstre
    .split-right = Del til høyre
    .clear = Tøm
    .reset = Nullstill
    .command-palette = Kommandopalett
    .terminal-inspector = Terminalinspektør
    .config = Konfigurasjon
    .open-config = Åpne konfigurasjonen i OS-editoren
    .open-config-new-window = Åpne konfigurasjonen i et nytt vindu
    .reload-config = Last inn konfigurasjonen på nytt
    .about = Om { -app-name }
    .quit = Avslutt

window-tab-menu =
    .change-tab-title = Endre fanetittel…

command-reset = Nullstill terminal
    .description = Nullstill terminalen til standardtilstanden.

command-copy-to-clipboard-mixed = Kopier til utklippstavlen
    .description = Kopier merket tekst til utklippstavlen som både formatert og ren tekst.

command-copy-to-clipboard-plain = Kopier markeringen som ren tekst til utklippstavlen
    .description = Kopier merket tekst til utklippstavlen som ren tekst.

command-copy-to-clipboard-vt = Kopier markeringen som ANSI-skiftesekvenser til utklippstavlen
    .description = Kopier den merkede teksten som ANSI-skiftesekvenser til utklippstavlen.

command-copy-to-clipboard-html = Kopier markeringen som HTML til utklippstavlen
    .description = Kopier den merkede teksten som HTML til utklippstavlen.

command-copy-url-to-clipboard = Kopier nettadressen til utklippstavlen
    .description = Kopier nettadressen under markøren til utklippstavlen.

command-copy-title-to-clipboard = Kopier terminaltittel til utklippstavlen
    .description = Kopier terminaltittelen til utklippstavlen. Hvis terminalen ikke har noen tittel, skjer det ingenting.

command-paste-from-clipboard = Lim inn fra utklippstavlen
    .description = Lim inn innholdet fra hovedutklippstavlen.

command-paste-from-selection = Lim inn fra markering
    .description = Lim inn innholdet fra den aktive markeringen.

command-start-search = Start søk
    .description = Start et søk hvis det ikke allerede pågår et.

command-search-selection = Søk etter merket tekst
    .description = Start et søk etter den merkede teksten.

command-end-search = Avslutt søk
    .description = Avslutt et eventuelt søk og skjul alle GUI-elementer.

command-navigate-search-next = Neste søkeresultat
    .description = Gå til neste søkeresultat dersom det finnes.

command-navigate-search-previous = Forrige søkeresultat
    .description = Gå til forrige søkeresultat dersom det finnes.

command-increase-font-size = Øk skriftstørrelsen
    .description = Øk skriftstørrelsen med 1 punkt.

command-decrease-font-size = Reduser skriftstørrelsen
    .description = Reduser skriftstørrelsen med 1 punkt.

command-reset-font-size = Gjenopprett standard skriftstørrelse
    .description = Sett skriftstørrelsen tilbake til standardverdien.

command-clear-screen = Tøm skjermen
    .description = Tøm skjermen og rulleminnet.

command-select-all = Marker alt
    .description = Velg all tekst på skjermen.

command-scroll-to-top = Rull til toppen
    .description = Rull til toppen av skjermen.

command-scroll-to-bottom = Rull til bunnen
    .description = Rull til bunnen av skjermen.

command-scroll-to-selection = Rull til markeringen
    .description = Rull til merket tekst.

command-scroll-page-up = Rull én side opp
    .description = Rull én side opp på skjermen.

command-scroll-page-down = Rull én side ned
    .description = Rull én side ned på skjermen.

command-write-screen-file-copy = Kopier skjerminnhold til en midlertidig fil og kopier filstien
    .description = Kopier skjerminnholdet til en midlertidig fil og kopier filstien til utklippstavlen.

command-write-screen-file-paste = Kopier skjerminnhold til en midlertidig fil og lim inn filstien
    .description = Kopier skjerminnholdet til en midlertidig fil og lim inn filstien.

command-write-screen-file-open = Kopier skjerminnhold til en midlertidig fil og åpne filen
    .description = Kopier skjerminnholdet til en midlertidig fil og åpne filen.

command-write-screen-file-copy-html = Kopier skjerminnhold som HTML til en midlertidig fil og kopier filstien
    .description = Kopier skjerminnholdet som HTML til en midlertidig fil og kopier filstien til utklippstavlen.

command-write-screen-file-paste-html = Kopier skjerminnhold som HTML til en midlertidig fil og lim inn filstien
    .description = Kopier skjerminnholdet som HTML til en midlertidig fil og lim inn filstien.

command-write-screen-file-open-html = Kopier skjerminnhold som HTML til en midlertidig fil og åpne filen
    .description = Kopier skjerminnholdet som HTML til en midlertidig fil og åpne filen.

command-write-screen-file-copy-vt = Kopier skjerminnhold som ANSI-skiftesekvenser til en midlertidig fil og kopier filstien
    .description = Kopier skjerminnholdet som ANSI-skiftesekvenser til en midlertidig fil og kopier filstien til utklippstavlen.

command-write-screen-file-paste-vt = Kopier skjerminnhold som ANSI-skiftesekvenser til en midlertidig fil og lim inn filstien
    .description = Kopier skjerminnholdet som ANSI-skiftesekvenser til en midlertidig fil og lim inn filstien.

command-write-screen-file-open-vt = Kopier skjerminnhold som ANSI-skiftesekvenser til en midlertidig fil og åpne filen
    .description = Kopier skjerminnholdet som ANSI-skiftesekvenser til en midlertidig fil og åpne filen.

command-write-selection-file-copy = Kopier markeringen til en midlertidig fil og kopier filstien
    .description = Kopier markeringen til en midlertidig fil og kopier filstien til utklippstavlen.

command-write-selection-file-paste = Kopier markeringen til en midlertidig fil og lim inn filstien
    .description = Kopier markeringen til en midlertidig fil og lim inn filstien.

command-write-selection-file-open = Kopier markeringen til en midlertidig fil og åpne filen
    .description = Kopier markeringen til en midlertidig fil og åpne filen.

command-write-selection-file-copy-html = Kopier markeringen som HTML til en midlertidig fil og kopier filstien
    .description = Kopier markeringen som HTML til en midlertidig fil og kopier filstien til utklippstavlen.

command-write-selection-file-paste-html = Kopier markeringen som HTML til en midlertidig fil og lim inn filstien
    .description = Kopier markeringen som HTML til en midlertidig fil og lim inn filstien.

command-write-selection-file-open-html = Kopier markeringen som HTML til en midlertidig fil og åpne filen
    .description = Kopier markeringen som HTML til en midlertidig fil og åpne filen.

command-write-selection-file-copy-vt = Kopier markeringen som ANSI-skiftesekvenser til en midlertidig fil og kopier filstien
    .description = Kopier markeringen som ANSI-skiftesekvenser til en midlertidig fil og kopier filstien til utklippstavlen.

command-write-selection-file-paste-vt = Kopier markeringen som ANSI-skiftesekvenser til en midlertidig fil og lim inn filstien
    .description = Kopier markeringen som ANSI-skiftesekvenser til en midlertidig fil og lim inn filstien.

command-write-selection-file-open-vt = Kopier markeringen som ANSI-skiftesekvenser til en midlertidig fil og åpne filen
    .description = Kopier markeringen som ANSI-skiftesekvenser til en midlertidig fil og åpne filen.

command-new-window = Nytt vindu
    .description = Åpne et nytt vindu.

command-new-tab = Ny fane
    .description = Åpne en ny fane.

command-move-tab-left = Flytt den aktive fanen til venstre
    .description = Flytt den aktive fanen til venstre.

command-move-tab-right = Flytt den aktive fanen til høyre
    .description = Flytt den aktive fanen til høyre.

command-move-tab-to-new-window = Flytt den aktive fanen til et nytt vindu
    .description = Flytt den aktive fanen til et nytt vindu.

command-toggle-tab-overview = Vis/skjul faneoversikten
    .description = Vis eller skjul faneoversikten.

command-prompt-surface-title = Endre terminaltittel…
    .description = Be om en ny tittel for den aktive terminalen.

command-prompt-tab-title = Endre fanetittel…
    .description = Be om en ny tittel for den aktive fanen.

command-prompt-window-title = Endre vindustittel…

command-new-split-left = Del til venstre
    .description = Del terminalen til venstre.

command-new-split-right = Del til høyre
    .description = Del terminalen til høyre.

command-new-split-up = Del oppover
    .description = Del terminalen oppover.

command-new-split-down = Del nedover
    .description = Del terminalen nedover.

command-goto-split-previous = Fokuser forrige delte vindu
    .description = Fokuser forrige delte vindu hvis det finnes.

command-goto-split-next = Fokuser neste delte vindu
    .description = Fokuser neste delte vindu hvis det finnes.

command-goto-split-left = Fokuser det delte vinduet til venstre
    .description = Fokuser det delte vinduet til venstre hvis det finnes.

command-goto-split-right = Fokuser det delte vinduet til høyre
    .description = Fokuser det delte vinduet til høyre hvis det finnes.

command-goto-split-up = Fokuser det delte vinduet over
    .description = Fokuser det delte vinduet over hvis det finnes.

command-goto-split-down = Fokuser det delte vinduet under
    .description = Fokuser det delte vinduet under hvis det finnes.

command-goto-window-previous = Fokuser forrige vindu
    .description = Fokuser forrige vindu hvis det finnes.

command-goto-window-next = Fokuser neste vindu
    .description = Fokuser neste vindu hvis det finnes.

command-toggle-split-zoom = Slå zoom av/på for delt vindu
    .description = Slå zoom av eller på for det aktive delte vinduet.

command-toggle-readonly = Slå skrivebeskyttet modus av/på
    .description = Slå skrivebeskyttet modus av eller på for den aktive terminalen.

command-equalize-splits = Gjør delte vinduer like store
    .description = Gjør alle delte vinduer like store.

command-reset-window-size = Tilbakestill vindusstørrelsen
    .description = Tilbakestill vinduet til standardstørrelsen.

command-inspector-toggle = Vis/skjul terminalinspektøren
    .description = Vis eller skjul terminalinspektøren.

command-show-gtk-inspector = Vis GTK-inspektøren
    .description = Vis GTK-inspektøren.

command-show-on-screen-keyboard = Vis skjermtastatur
    .description = Vis skjermtastaturet hvis det er tilgjengelig.

command-open-config-os-open = Åpne konfigurasjonen i standardprogrammet for tekstfiler
    .description = Åpne konfigurasjonsfilen i standardprogrammet for tekstfiler.

command-open-config-new-window = Åpne konfigurasjonen i et nytt terminalvindu
    .description = Åpne konfigurasjonsfilen i et nytt vindu med $EDITOR eller $VISUAL.

command-reload-config = Last konfigurasjonen på nytt
    .description = Last konfigurasjonsfilen på nytt.

command-close-surface = Lukk terminal
    .description = Lukk den aktive terminalen.

command-close-tab-this = Lukk fane
    .description = Lukk den aktive fanen.

command-close-tab-other = Lukk andre faner
    .description = Lukk alle fanene i dette vinduet unntatt den aktive.

command-close-tab-right = Lukk faner til høyre
    .description = Lukk alle fanene til høyre for den aktive.

command-close-window = Lukk vindu
    .description = Lukk det aktive vinduet.

command-close-all-windows = Lukk alle vinduer
    .description = Lukk alle vinduer.

command-toggle-maximize = Maksimer/gjenopprett vinduet
    .description = Maksimer eller gjenopprett det aktive vinduet.

command-toggle-fullscreen = Slå fullskjermmodus av/på
    .description = Slå fullskjermmodus av eller på for det aktive vinduet.

command-toggle-window-decorations = Vis/skjul vindusdekorasjoner
    .description = Vis/skjul vindusdekorasjoner.

command-toggle-window-float-on-top = Slå «alltid øverst» av/på
    .description = Slå «alltid øverst» av/på for det aktive vinduet.

command-toggle-secure-input = Slå sikker tastaturskriving av/på
    .description = Slå sikker tastaturskriving av/på.

command-toggle-mouse-reporting = Aktiver/deaktiver sending av musehendelser
    .description = Aktiver/deaktiver sending av musehendelser til terminalprogrammer.

command-toggle-background-opacity = Veksle bakgrunnens opasitet
    .description = Veksle bakgrunnens opasitet for et vindu som startet gjennomsiktig.

command-check-for-updates = Se etter oppdateringer
    .description = Se etter programoppdateringer.

command-undo = Angre
    .description = Angre siste handling.

command-redo = Gjør om
    .description = Gjør om den siste angrede handlingen.

command-quit = Avslutt
    .description = Avslutt programmet.

command-text-ghost =
    .description = Legg en liten { -app-name } i terminalen din.
