### Dutch translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Nico Geesink <geesinknico@gmail.com>, 2025.
### Merijntje Tak <merijntje@tak.io>, 2025.
### Kris van der Ven <306806+kjvdven@users.noreply.github.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name }-ontwikkelaars

global-keybind-unavailable = Globale sneltoets niet beschikbaar
    .revoked = De sneltoets is door het systeem ingetrokken.
    .denied = De sneltoets is door het systeem geweigerd.

export-io-events-dialog = Terminal-IO-gebeurtenissen exporteren
    .accept = Exporteren
    .cancel = Annuleren

config-editor-window-title = Configuratiebestand bewerken { $path }

clipboard-confirm-dialog = Verleen toegang tot klembord
    .deny = Weigeren
    .allow = Toestaan
    .write-body = Een applicatie probeert de inhoud van het klembord te wijzigen. De huidige inhoud van het klembord wordt hieronder weergegeven.
    .read-body = Een applicatie probeert de inhoud van het klembord te lezen. De huidige inhoud van het klembord wordt hieronder weergegeven.
    .unsafe-paste-heading = Waarschuwing: mogelijk onveilige plakactie
    .unsafe-paste-body = Het plakken van deze tekst in de terminal is mogelijk gevaarlijk, omdat het lijkt op een commando dat uitgevoerd kan worden.
    .remember = Onthoud keuze voor deze splitsing
    .remember-hint = Herlaad de configuratie om deze prompt opnieuw weer te geven

close-confirm-dialog =
    { $target ->
        [app] Wil je { -app-name } afsluiten?
        [tab] Wil je dit tabblad afsluiten?
        [window] Wil je dit venster afsluiten?
       *[surface] Wil je deze splitsing afsluiten?
    }
    .body =
        { $target ->
            [app] Alle terminalsessies zullen worden beëindigd.
            [tab] Alle terminalsessies binnen dit tabblad zullen worden beëindigd.
            [window] Alle terminalsessies binnen dit venster zullen worden beëindigd.
           *[surface] Alle processen in deze splitsing zullen worden beëindigd.
        }
    .cancel = Annuleren
    .close = Afsluiten

command-palette =
    .placeholder = Voer een commando uit…
    .focus = Focus: { $title }
    .untitled = Naamloos

command-finished-notification =
    .finished = Commando afgerond
    .succeeded = Commando succesvol afgerond
    .failed = Commando onsuccesvol afgerond

child-exited-banner =
    .succeeded = Commando succesvol afgerond
    .failed = Commando onsuccesvol afgerond
    .close = Afsluiten

config-errors-dialog = Configuratiefouten
    .body = Er zijn één of meer configuratiefouten gevonden. Bekijk de onderstaande fouten en herlaad je configuratie of negeer deze fouten.
    .ignore = Negeer
    .reload = Herlaad configuratie

debug-warning = ⚠️ Je draait een debugversie van { -app-name }! Prestaties zullen minder zijn dan normaal.

inspector-window = { -app-name }: terminalinspecteur

search-overlay =
    .placeholder = Zoeken…
    .previous = Vorige resultaat
    .next = Volgende resultaat
    .close = Afsluiten

surface-error-page = Oh, nee.
    .description = OpenGL-context voor rendering aanmaken mislukt.

surface-read-only = Alleen-lezen
    .tooltip = Deze terminal staat in alleen-lezen modus. Je kunt de inhoud nog steeds bekijken en selecteren, maar er wordt geen invoer naar de applicatie verzonden.

surface-context-menu =
    .copy = Kopiëren
    .paste = Plakken
    .notify-on-next-command-finish = Meld wanneer het volgende commando is afgerond
    .clear = Leegmaken
    .reset = Herstellen
    .split = Splitsen
    .change-title = Wijzig titel…
    .split-up = Splits naar boven
    .split-down = Splits naar beneden
    .split-left = Splits naar links
    .split-right = Splits naar rechts
    .close-split = Sluit splitsing
    .tab = Tabblad
    .change-tab-title = Wijzig tabbladtitel…
    .new-tab = Nieuw tabblad
    .close-tab = Sluit tabblad
    .window = Venster
    .change-window-title = Wijzig venstertitel…
    .new-window = Nieuw venster
    .close-window = Sluit venster
    .config = Configuratie
    .open-config = Open configuratie in standaardeditor
    .open-config-new-window = Open configuratie in nieuw venster
    .reload-config = Herlaad configuratie

tab-color-dialog = Tabbladkleur
    .cancel = Annuleren
    .none = Geen
    .blue = Blauw
    .teal = Groenblauw
    .green = Groen
    .yellow = Geel
    .orange = Oranje
    .red = Rood
    .pink = Roze
    .purple = Paars
    .slate = Grijs

title-dialog =
    { $target ->
        [tab] Wijzig tabbladtitel
        [window] Venstertitel wijzigen
       *[surface] Titel van de terminal wijzigen
    }
    .body = Laat leeg om de standaardtitel te herstellen.
    .cancel = Annuleren
    .ok = OK

window-header =
    .new-tab = Nieuw tabblad
    .new-split = Nieuwe splitsing
    .view-open-tabs = Open tabbladen bekijken
    .main-menu = Hoofdmenu

window-toast =
    .config-reloaded = De configuratie is herladen
    .copied = Gekopieerd naar klembord
    .cleared = Klembord geleegd

window-split-menu =
    .split-up = Splits naar boven
    .split-down = Splits naar beneden
    .split-left = Splits naar links
    .split-right = Splits naar rechts

window-main-menu =
    .copy = Kopiëren
    .paste = Plakken
    .change-window-title = Wijzig venstertitel…
    .new-window = Nieuw venster
    .close-window = Sluit venster
    .change-tab-title = Wijzig tabbladtitel…
    .new-tab = Nieuw tabblad
    .close-tab = Sluit tabblad
    .split = Splitsen
    .change-title = Wijzig titel…
    .split-up = Splits naar boven
    .split-down = Splits naar beneden
    .split-left = Splits naar links
    .split-right = Splits naar rechts
    .clear = Leegmaken
    .reset = Herstellen
    .command-palette = Opdrachtpalet
    .terminal-inspector = Terminalinspecteur
    .config = Configuratie
    .open-config = Open configuratie in standaardeditor
    .open-config-new-window = Open configuratie in nieuw venster
    .reload-config = Herlaad configuratie
    .about = Over { -app-name }
    .quit = Afsluiten

window-tab-menu =
    .change-tab-title = Wijzig tabbladtitel…
    .change-tab-color = Wijzig tabbladkleur…

command-reset = Herstel terminal
    .description = Herstel de terminal naar een schone staat.

command-copy-to-clipboard-mixed = Kopieer naar klembord
    .description = Kopieer de geselecteerde tekst naar het klembord, zowel als platte tekst als met opmaak.

command-copy-to-clipboard-plain = Kopieer selectie als platte tekst naar klembord
    .description = Kopieer de geselecteerde tekst als platte tekst naar het klembord.

command-copy-to-clipboard-vt = Kopieer selectie als ANSI-reeksen naar klembord
    .description = Kopieer de geselecteerde tekst als ANSI-escapereeksen naar het klembord.

command-copy-to-clipboard-html = Kopieer selectie als HTML naar klembord
    .description = Kopieer de geselecteerde tekst als HTML naar het klembord.

command-copy-url-to-clipboard = Kopieer URL naar klembord
    .description = Kopieer de URL onder de cursor naar het klembord.

command-copy-title-to-clipboard = Kopieer terminaltitel naar klembord
    .description = Kopieer de titel van de terminal naar het klembord. Als de terminal geen titel heeft, heeft dit geen effect.

command-paste-from-clipboard = Plak vanaf klembord
    .description = Plak de inhoud van het hoofdklembord.

command-paste-from-selection = Plak vanaf selectie
    .description = Plak de inhoud van het selectieklembord.

command-start-search = Start zoekopdracht
    .description = Start een zoekopdracht als er nog geen actief is.

command-search-selection = Zoek selectie
    .description = Start een zoekopdracht voor de huidige tekstselectie.

command-end-search = Beëindig zoekopdracht
    .description = Beëindig een eventuele zoekopdracht en verberg de bijbehorende interface-elementen.

command-navigate-search-next = Volgend zoekresultaat
    .description = Ga naar het volgende zoekresultaat, als dat er is.

command-navigate-search-previous = Vorig zoekresultaat
    .description = Ga naar het vorige zoekresultaat, als dat er is.

command-increase-font-size = Vergroot lettergrootte
    .description = Vergroot de lettergrootte met 1 punt.

command-decrease-font-size = Verklein lettergrootte
    .description = Verklein de lettergrootte met 1 punt.

command-reset-font-size = Herstel lettergrootte
    .description = Herstel de lettergrootte naar de standaardwaarde.

command-clear-screen = Maak scherm leeg
    .description = Maak het scherm en de scrollbuffer leeg.

command-select-all = Selecteer alles
    .description = Selecteer alle tekst op het scherm.

command-scroll-to-top = Scroll naar het begin
    .description = Scroll naar de bovenkant van het scherm.

command-scroll-to-bottom = Scroll naar het einde
    .description = Scroll naar de onderkant van het scherm.

command-scroll-to-selection = Scroll naar selectie
    .description = Scroll naar de geselecteerde tekst.

command-scroll-page-up = Scroll pagina omhoog
    .description = Scroll het scherm een pagina omhoog.

command-scroll-page-down = Scroll pagina omlaag
    .description = Scroll het scherm een pagina omlaag.

command-write-screen-file-copy = Kopieer scherm naar tijdelijk bestand en kopieer pad
    .description = Kopieer de inhoud van het scherm naar een tijdelijk bestand en kopieer het pad naar het klembord.

command-write-screen-file-paste = Kopieer scherm naar tijdelijk bestand en plak pad
    .description = Kopieer de inhoud van het scherm naar een tijdelijk bestand en plak het pad van dat bestand.

command-write-screen-file-open = Kopieer scherm naar tijdelijk bestand en open het
    .description = Kopieer de inhoud van het scherm naar een tijdelijk bestand en open het.

command-write-screen-file-copy-html = Kopieer scherm als HTML naar tijdelijk bestand en kopieer pad
    .description = Kopieer de inhoud van het scherm als HTML naar een tijdelijk bestand en kopieer het pad naar het klembord.

command-write-screen-file-paste-html = Kopieer scherm als HTML naar tijdelijk bestand en plak pad
    .description = Kopieer de inhoud van het scherm als HTML naar een tijdelijk bestand en plak het pad van dat bestand.

command-write-screen-file-open-html = Kopieer scherm als HTML naar tijdelijk bestand en open het
    .description = Kopieer de inhoud van het scherm als HTML naar een tijdelijk bestand en open het.

command-write-screen-file-copy-vt = Kopieer scherm als ANSI-reeksen naar tijdelijk bestand en kopieer pad
    .description = Kopieer de inhoud van het scherm als ANSI-escapereeksen naar een tijdelijk bestand en kopieer het pad naar het klembord.

command-write-screen-file-paste-vt = Kopieer scherm als ANSI-reeksen naar tijdelijk bestand en plak pad
    .description = Kopieer de inhoud van het scherm als ANSI-escapereeksen naar een tijdelijk bestand en plak het pad van dat bestand.

command-write-screen-file-open-vt = Kopieer scherm als ANSI-reeksen naar tijdelijk bestand en open het
    .description = Kopieer de inhoud van het scherm als ANSI-escapereeksen naar een tijdelijk bestand en open het.

command-write-selection-file-copy = Kopieer selectie naar tijdelijk bestand en kopieer pad
    .description = Kopieer de inhoud van de selectie naar een tijdelijk bestand en kopieer het pad naar het klembord.

command-write-selection-file-paste = Kopieer selectie naar tijdelijk bestand en plak pad
    .description = Kopieer de inhoud van de selectie naar een tijdelijk bestand en plak het pad van dat bestand.

command-write-selection-file-open = Kopieer selectie naar tijdelijk bestand en open het
    .description = Kopieer de inhoud van de selectie naar een tijdelijk bestand en open het.

command-write-selection-file-copy-html = Kopieer selectie als HTML naar tijdelijk bestand en kopieer pad
    .description = Kopieer de inhoud van de selectie als HTML naar een tijdelijk bestand en kopieer het pad naar het klembord.

command-write-selection-file-paste-html = Kopieer selectie als HTML naar tijdelijk bestand en plak pad
    .description = Kopieer de inhoud van de selectie als HTML naar een tijdelijk bestand en plak het pad van dat bestand.

command-write-selection-file-open-html = Kopieer selectie als HTML naar tijdelijk bestand en open het
    .description = Kopieer de inhoud van de selectie als HTML naar een tijdelijk bestand en open het.

command-write-selection-file-copy-vt = Kopieer selectie als ANSI-reeksen naar tijdelijk bestand en kopieer pad
    .description = Kopieer de inhoud van de selectie als ANSI-escapereeksen naar een tijdelijk bestand en kopieer het pad naar het klembord.

command-write-selection-file-paste-vt = Kopieer selectie als ANSI-reeksen naar tijdelijk bestand en plak pad
    .description = Kopieer de inhoud van de selectie als ANSI-escapereeksen naar een tijdelijk bestand en plak het pad van dat bestand.

command-write-selection-file-open-vt = Kopieer selectie als ANSI-reeksen naar tijdelijk bestand en open het
    .description = Kopieer de inhoud van de selectie als ANSI-escapereeksen naar een tijdelijk bestand en open het.

command-new-window = Nieuw venster
    .description = Open een nieuw venster.

command-new-tab = Nieuw tabblad
    .description = Open een nieuw tabblad.

command-move-tab-left = Verplaats tabblad naar links
    .description = Verplaats het huidige tabblad naar links.

command-move-tab-right = Verplaats tabblad naar rechts
    .description = Verplaats het huidige tabblad naar rechts.

command-move-tab-to-new-window = Verplaats tabblad naar nieuw venster
    .description = Verplaats het huidige tabblad naar een nieuw venster.

command-toggle-tab-overview = Tabbladoverzicht aan/uit
    .description = Schakel het tabbladoverzicht in of uit.

command-prompt-surface-title = Wijzig terminaltitel…
    .description = Vraag om een nieuwe titel voor de huidige terminal.

command-prompt-tab-title = Wijzig tabbladtitel…
    .description = Vraag om een nieuwe titel voor het huidige tabblad.

command-prompt-window-title = Wijzig venstertitel…

command-new-split-left = Splits naar links
    .description = Splits de terminal naar links.

command-new-split-right = Splits naar rechts
    .description = Splits de terminal naar rechts.

command-new-split-up = Splits naar boven
    .description = Splits de terminal naar boven.

command-new-split-down = Splits naar beneden
    .description = Splits de terminal naar beneden.

command-goto-split-previous = Focus splitsing: vorige
    .description = Focus op de vorige splitsing, als die er is.

command-goto-split-next = Focus splitsing: volgende
    .description = Focus op de volgende splitsing, als die er is.

command-goto-split-left = Focus splitsing: links
    .description = Focus op de splitsing links, als die er is.

command-goto-split-right = Focus splitsing: rechts
    .description = Focus op de splitsing rechts, als die er is.

command-goto-split-up = Focus splitsing: boven
    .description = Focus op de splitsing boven, als die er is.

command-goto-split-down = Focus splitsing: onder
    .description = Focus op de splitsing onder, als die er is.

command-goto-window-previous = Focus venster: vorige
    .description = Focus op het vorige venster, als dat er is.

command-goto-window-next = Focus venster: volgende
    .description = Focus op het volgende venster, als dat er is.

command-toggle-split-zoom = Splitsing zoomen aan/uit
    .description = Schakel het zoomen van de huidige splitsing in of uit.

command-toggle-readonly = Alleen-lezenmodus aan/uit
    .description = Schakel de alleen-lezenmodus voor de huidige terminal in of uit.

command-equalize-splits = Verdeel splitsingen gelijkmatig
    .description = Verdeel de ruimte gelijkmatig over alle splitsingen.

command-reset-window-size = Herstel venstergrootte
    .description = Herstel de venstergrootte naar de standaardwaarde.

command-inspector-toggle = Inspecteur aan/uit
    .description = Schakel de inspecteur in of uit.

command-show-gtk-inspector = Toon de GTK-inspecteur
    .description = Toon de GTK-inspecteur.

command-show-on-screen-keyboard = Toon schermtoetsenbord
    .description = Toon het schermtoetsenbord, als dat aanwezig is.

command-open-config-os-open = Open configuratie in standaardeditor
    .description = Open het configuratiebestand met de standaardeditor van het systeem.

command-open-config-new-window = Open configuratie in nieuw terminalvenster
    .description = Open het configuratiebestand in een nieuw venster met $EDITOR of $VISUAL.

command-reload-config = Herlaad configuratie
    .description = Herlaad het configuratiebestand.

command-set-window-theme-config = Schakel over op het ingestelde thema
    .description = Gebruik het thema zoals ingesteld in de configuratie.

command-set-window-theme-system = Schakel over op het systeemthema
    .description = Gebruik het systeemthema voor deze sessie.

command-set-window-theme-light = Schakel over op het lichte thema
    .description = Gebruik het lichte thema voor deze sessie.

command-set-window-theme-dark = Schakel over op het donkere thema
    .description = Gebruik het donkere thema voor deze sessie.

command-close-surface = Sluit terminal
    .description = Sluit de huidige terminal.

command-close-tab-this = Sluit tabblad
    .description = Sluit het huidige tabblad.

command-close-tab-other = Sluit andere tabbladen
    .description = Sluit alle tabbladen in dit venster behalve het huidige.

command-close-tab-right = Sluit tabbladen aan de rechterkant
    .description = Sluit alle tabbladen rechts van het huidige.

command-close-window = Sluit venster
    .description = Sluit het huidige venster.

command-close-all-windows = Sluit alle vensters
    .description = Sluit alle vensters.

command-toggle-maximize = Maximaliseren aan/uit
    .description = Schakel het maximaliseren van het huidige venster in of uit.

command-toggle-fullscreen = Volledig scherm aan/uit
    .description = Schakel volledig scherm voor het huidige venster in of uit.

command-toggle-window-decorations = Vensterdecoraties aan/uit
    .description = Schakel de vensterdecoraties in of uit.

command-toggle-window-float-on-top = Altijd op voorgrond aan/uit
    .description = Schakel altijd-op-voorgrond voor het huidige venster in of uit.

command-toggle-secure-input = Veilige invoer aan/uit
    .description = Schakel de veilige-invoermodus in of uit.

command-toggle-mouse-reporting = Muisrapportage aan/uit
    .description = Schakel het doorgeven van muisgebeurtenissen aan terminalapplicaties in of uit.

command-toggle-background-opacity = Achtergrondtransparantie aan/uit
    .description = Schakel de achtergrondtransparantie in of uit voor een venster dat transparant is gestart.

command-check-for-updates = Controleer op updates
    .description = Controleer of er updates voor de applicatie zijn.

command-undo = Ongedaan maken
    .description = Maak de laatste actie ongedaan.

command-redo = Opnieuw uitvoeren
    .description = Voer de laatst ongedaan gemaakte actie opnieuw uit.

command-quit = Afsluiten
    .description = Sluit de applicatie af.

command-text-ghost =
    .description = Een beetje { -app-name } in je terminal.
