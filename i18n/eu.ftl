### Basque translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Mikel Larreategi <mlarreategi@codesyntax.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } garatzaileak

global-keybind-unavailable = Laster-tekla globala ezin da erabili
    .revoked = Sistemak laster-tekla baztertu egin du.
    .denied = Sistemak laster-tekla ukatu egin du.

export-io-events-dialog = Esportatu terminalaren sarrera/irteera ebentuak
    .accept = Esportatu
    .cancel = Utzi

config-editor-window-title = Konfigurazio fitxategia editatzen { $path }

clipboard-confirm-dialog = Baimendu arbelera sartzea
    .deny = Ukatu
    .allow = Baimendu
    .write-body = Aplikazio bat arbelean idatzi nahian dabil. Hau da arbelaren uneko edukia.
    .read-body = Aplikazio bat arbeletik irakurri nahian dabil. Hau da arbelaren gaur egungo edukia.
    .unsafe-paste-heading = Oharra: hau itsastea ez da segurua
    .unsafe-paste-body = Testu hau terminalean itsastea arriskutsua izan daiteke komandoren batzuk exekutatzea ekar dezakeelako.
    .remember = Gogoratu zatiketa-aukera hau
    .remember-hint = Birkargatu konfigurazioa eta erakutsi hau berriz

close-confirm-dialog =
    { $target ->
        [app] { -app-name } itxi?
        [tab] Fitxa itxi?
        [window] Leihoa itxi?
       *[surface] Zatikatzea itxi?
    }
    .body =
        { $target ->
            [app] Terminal saio guztiak itxi egingo dira.
            [tab] Fitxa honetako terminal saioa itxi egingo da.
            [window] Leiho honetako terminal saio guztiak itxi egingo dira.
           *[surface] Zatikatze honetan martxan dagoen prozesua itxi egingo da.
        }
    .cancel = Utzi
    .close = Itxi

command-palette =
    .placeholder = Exekutatu komando bat…

command-finished-notification =
    .finished = Komandoa amaitu da
    .succeeded = Komandoa ondo amaitu da
    .failed = Komandoak huts egin du

child-exited-banner =
    .succeeded = Komandoa ondo amaitu da
    .failed = Komandoak huts egin du
    .close = Itxi

config-errors-dialog = Konfigurazio erroreak
    .body = Konfigurazio erroreren bat aurkitu da. Begiratu erroreak azpian, eta birkargatu konfigurazioa edo baztertu erroreak.
    .ignore = Baztertu
    .reload = Birkargatu konfigurazioa

debug-warning = ⚠️ Garapeneko { -app-name } bertsio bat erabiltzen ari zara! Errendimendua ez da ona izango.

inspector-window = { -app-name }: terminal ikuskatzailea

search-overlay =
    .placeholder = Bilatu…
    .previous = Aurreko bilaketa
    .next = Hurrengo bilaketa
    .close = Itxi

surface-error-page = Oh, ez!
    .description = Ezin izan da OpenGL kontestua erabili.

surface-read-only = Irakurtzeko-bakarrik
    .tooltip = Terminal hau irakurtzeko moduan dago. Ikusi, aukeratu eta kontestuan zehar gora eta behera ibili zaitezke, baina ez da sarrera ekintzarik bidaliko.

surface-context-menu =
    .copy = Kopiatu
    .paste = Itsatsi
    .notify-on-next-command-finish = Jakinarazi hurrengo komandoa amaitzean
    .clear = Garbitu
    .reset = Berrezarri
    .split = Zatitu
    .change-title = Aldatu izenburua…
    .split-up = Zatitu gorantz
    .split-down = Zatitu beherantz
    .split-left = Zatitu ezkerrera
    .split-right = Zatitu eskuinera
    .close-split = Itxi zatikatzea
    .tab = Fitxa
    .change-tab-title = Aldatu fitxaren izenburua…
    .new-tab = Fitxa berria
    .close-tab = Itxi fitxa
    .window = Leihoa
    .change-window-title = Aldatu leihoaren izenburua...
    .new-window = Leiho berria
    .close-window = Itxi leihoa
    .config = Konfigurazioa
    .open-config = Ireki konfigurazioa Sistema Eragilearen editorean
    .open-config-new-window = Ireki konfigurazioa leiho berrian
    .reload-config = Birkargatu konfigurazioa

tab-color-dialog =
    .cancel = Utzi

title-dialog =
    { $target ->
        [tab] Aldatu fitxaren izenburua
        [window] Aldatu leihoaren izenburua
       *[surface] Aldatu terminalaren izenburua
    }
    .body = Utzi hutsik defektuzko izenburua berrezartzeko
    .cancel = Utzi
    .ok = OK

window-header =
    .new-tab = Fitxa berria
    .new-split = Zatitu
    .view-open-tabs = Ikusi irekitako fitxak
    .main-menu = Menu nagusia

window-toast =
    .config-reloaded = Konfigurazioa berriz kargatu da
    .copied = Arbelera kopiatu da
    .cleared = Arbela garbitu da

window-split-menu =
    .split-up = Zatitu gorantz
    .split-down = Zatitu beherantz
    .split-left = Zatitu ezkerrera
    .split-right = Zatitu eskuinera

window-main-menu =
    .copy = Kopiatu
    .paste = Itsatsi
    .change-window-title = Aldatu leihoaren izenburua...
    .new-window = Leiho berria
    .close-window = Itxi leihoa
    .change-tab-title = Aldatu fitxaren izenburua…
    .new-tab = Fitxa berria
    .close-tab = Itxi fitxa
    .split = Zatitu
    .change-title = Aldatu izenburua…
    .split-up = Zatitu gorantz
    .split-down = Zatitu beherantz
    .split-left = Zatitu ezkerrera
    .split-right = Zatitu eskuinera
    .clear = Garbitu
    .reset = Berrezarri
    .command-palette = Komando paleta
    .terminal-inspector = Terminal ikuskatzailea
    .config = Konfigurazioa
    .open-config = Ireki konfigurazioa Sistema Eragilearen editorean
    .open-config-new-window = Ireki konfigurazioa leiho berrian
    .reload-config = Birkargatu konfigurazioa
    .about = { -app-name }ri buruz
    .quit = Irten

window-tab-menu =
    .change-tab-title = Aldatu fitxaren izenburua…

command-reset = Berrezarri terminala
    .description = Berrezarri terminala egoera garbi batera.

command-copy-to-clipboard-mixed = Kopiatu arbelera
    .description = Kopiatu aukeratutako testua arbelera, testu arruntean eta estilodunean.

command-copy-to-clipboard-plain = Kopiatu hautapena arbelera testu arrunt gisa
    .description = Kopiatu aukeratutako testua arbelera testu arrunt gisa.

command-copy-to-clipboard-vt = Kopiatu hautapena arbelera ANSI sekuentzia gisa
    .description = Kopiatu aukeueratutako testua arbelera ANSI eskape-sekuentzia gisa

command-copy-to-clipboard-html = Kopiatu hautapena arbelera HTML gisa
    .description = Kopiatu aukeratutako testua arbelera HTML gisa.

command-copy-url-to-clipboard = Kopiatu URLa arbelera
    .description = Kopiatu arbelera kurtsorearen azpiko URLa

command-copy-title-to-clipboard = Kopiatu arbelera terminalaren izenburua
    .description = Kopiatu arbelera terminalaren izenburua. Izenburua ezarri gabe badago ez du ezer egingo.

command-paste-from-clipboard = Itsatsi arbeletik
    .description = Itsatsi arbel nagusiaren edukiak

command-paste-from-selection = Itsatsi hautapenetik
    .description = Itsatsi hautapena arbelaren edukiak

command-start-search = Hasi bilaketa
    .description = Hasi bilaketa beste bat aktibo ez badago

command-search-selection = Bilatu hautapena
    .description = Hasi bilaketa unean aukeratuta dagoen testuan

command-end-search = Amaitu bilaketa
    .description = Amaitu uneko bilaketa eta ezkutatu interfazeko elementuak.

command-navigate-search-next = Hurrengo bilaketa-emaitza
    .description = Joan hurrengo bilaketa emaitzera, baldin badago.

command-navigate-search-previous = Aurreko bilaketa-emaitza
    .description = Joan aurreko bilaketa emaitzera, baldin badago.

command-increase-font-size = Handitu letra-tamaina
    .description = Handitu letra-tamaina puntu 1.

command-decrease-font-size = Txikitu letra-tamaina
    .description = Txikitu letra-tamaina puntu 1.

command-reset-font-size = Berrezarri letra-tamaina
    .description = Berrezarri letra-tamaina defektuzkora.

command-clear-screen = Garbitu pantaila
    .description = Garbitu pantaila

command-select-all = Aukeratu guztia
    .description = Aukeratu pantaila testu guztia.

command-scroll-to-top = Joan gora
    .description = Joan pantailaren goiko aldera

command-scroll-to-bottom = Joan behera
    .description = Joan pantailaren beheko aldera

command-scroll-to-selection = Joan hautapenera
    .description = Joan aukeratutako testura

command-scroll-page-up = Joan orrialde bat gora
    .description = Joan orrialde bat gora.

command-scroll-page-down = Joan orrialde bat behera.
    .description = Joan orrialde bat behera.

command-write-screen-file-copy = Kopiatu pantaila behin-behineko fitxategi batera eta kopiatu bere bidea
    .description = Kopiatu pantailaren edukia behin-behineko fitxategi batera eta kopiatu fitxategiaren bidea arbelera.

command-write-screen-file-paste = Kopiatu pantaila behin-behineko fitxategi batera eta itsatsi bere bidea
    .description = Kopiatu pantailaren edukia behin-behineko fitxategi batera eta fitxategiaren bidea itsatsi.

command-write-screen-file-open = Kopiatu pantaila behin-behineko fitxategi batera eta ireki
    .description = Kopiatu pantailaren edukia behin-behineko fitxategi batera eta fitxategia ireki.

command-write-screen-file-copy-html = Kopiatu pantaila HTML gisa behin-behineko fitxategi batera eta kopiatu bidea.
    .description = Kopiatu pantailaren edukia HTML gisa behin-behineko fitxategi batera eta kopiatu bere bidea arbelera.

command-write-screen-file-paste-html = Kopiatu pantaila HTML gisa behin-behineko fitxategi batera eta itsatsi bere bidea
    .description = Kopiatu pantailaren edukia HTML gisa behin-behineko fitxategi batera eta fitxategiaren bidea itsatsi.

command-write-screen-file-open-html = Kopiatu pantaila HTML gisa behin-behineko fitxategi batera eta ireki
    .description = Kopiatu pantailaren edukia HTML gisa behin-behineko fitxategi batera eta fitxategia ireki.

command-write-screen-file-copy-vt = Kopiatu pantaila ANSI sekuentzia gisa behin-behineko fitxategi batera eta kopiatu bidea.
    .description = Kopiatu pantailaren edukia ANSI eskape-sekuentzia gisa behin-behineko fitxategi batera eta kopiatu bere bidea arbelera.

command-write-screen-file-paste-vt = Kopiatu pantaila ANSI sekuentzia gisa behin-behineko fitxategi batera eta itsatsi bere bidea
    .description = Kopiatu pantailaren edukia ANSI eskape-sekuentzia gisa behin-behineko fitxategi batera eta fitxategiaren bidea itsatsi.

command-write-screen-file-open-vt = Kopiatu pantaila ANSI sekuentzia gisa behin-behineko fitxategi batera eta ireki
    .description = Kopiatu pantailaren edukia ANSI eskape-sekuentzia gisa behin-behineko fitxategi batera eta fitxategia ireki.

command-write-selection-file-copy = Kopiatu aukeratutakoa behin-behineko fitxategi batera eta kopiatu bidea
    .description = Kopiatu aukeratutakoa behin-behineko fitxategi batera eta kopiatu bidea arbelera.

command-write-selection-file-paste = Kopiatu aukeratutakoa behin-behineko fitxategi batera eta itsatsi bidea
    .description = Kopiatu aukeratutakoa behin-behineko fitxategi batera eta itsatsi bidea fitxategian.

command-write-selection-file-open = Kopiatu aukeratutakoa behin-behineko fitxategi batera eta ireki
    .description = Kopiatu aukeratutakoa behin-behineko fitxategi batera eta ireki.

command-write-selection-file-copy-html = Kopiatu aukeratutakoa HTML gisa behin-behineko fitxategi batera eta kopiatu bidea
    .description = Kopiatu aukeratutakoa HTML gisa behin-behineko fitxategi batera eta kopiatu bidea arbelera.

command-write-selection-file-paste-html = Kopiatu aukeratutakoa HTML gisa behin-behineko fitxategi batera eta itsatsi bidea
    .description = Kopiatu aukeratutakoa HTML gisa behin-behineko fitxategi batera eta itsatsi bidea fitxategian.

command-write-selection-file-open-html = Kopiatu aukeratutakoa HTML gisa behin-behineko fitxategi batera eta ireki
    .description = Kopiatu aukeratutakoa HTML gisa behin-behineko fitxategi batera eta ireki.

command-write-selection-file-copy-vt = Kopiatu aukeratutakoa ANSI sekuentzia gisa behin-behineko fitxategi batera eta kopiatu bidea
    .description = Kopiatu aukeratutakoa ANSI eskape-sekuentzia gisa behin-behineko fitxategi batera eta kopiatu bidea arbelera.

command-write-selection-file-paste-vt = Kopiatu aukeratutakoa ANSI sekuentzia gisa behin-behineko fitxategi batera eta itsatsi bidea
    .description = Kopiatu aukeratutakoa ANSI eskape-sekuentzia gisa behin-behineko fitxategi batera eta itsatsi bidea fitxategian.

command-write-selection-file-open-vt = Kopiatu aukeratutakoa ANSI sekuentzia gisa behin-behineko fitxategi batera eta ireki
    .description = Kopiatu hautapenaren edukiak ANSI eskape-sekuentzia gisa behin-behineko fitxategi batera eta ireki.open it.

command-new-window = Leiho berria
    .description = Ireki leiho berria.

command-new-tab = Fitxa berria
    .description = Ireki fitxa berria.

command-move-tab-left = Mugitu fitxa ezkerrera
    .description = Mugitu uneko fitxa ezkerrera.

command-move-tab-right = Mugitu fitxa eskuinera
    .description = Mugitu uneko fitxa eskuinera.

command-move-tab-to-new-window = Mugitu fitxa leiho berrira
    .description = Mugitu uneko fitxa leiho berri batera.

command-toggle-tab-overview = Fitxen bista erakutsi/ezkutatu
    .description = Fitxen bista erakutsi/ezkutatu

command-prompt-surface-title = Aldatu terminalaren izenburua...
    .description = Eskatu izenburu berria uneko terminalarentzat.

command-prompt-tab-title = Aldatu fitxaren izenburua…
    .description = Eskatu izenburu berria uneko fitxarentzat.

command-prompt-window-title = Aldatu leihoaren izenburua...

command-new-split-left = Zatitu ezkerrera
    .description = Banatu terminala ezkerrera.

command-new-split-right = Zatitu eskuinera
    .description = Banatu terminala eskuinera.

command-new-split-up = Zatitu gorantz
    .description = Banatu terminala gora.

command-new-split-down = Zatitu beherantz
    .description = Banatu terminala berhera.

command-goto-split-previous = Eraman fokua: aurrekoa
    .description = Eraman fokua aurreko zatikatzera, baldin badago.

command-goto-split-next = Eraman fokua: hurrengoa
    .description = Eraman fokua hurrengo zatikatzera, baldin badago.

command-goto-split-left = Eraman fokua: ezkerrera
    .description = Eraman fokua ezkerrera, ezer baldin badago.

command-goto-split-right = Eraman fokua: eskuinera
    .description = Eraman fokua eskuinera, ezer baldin badago.

command-goto-split-up = Eraman fokua: gora
    .description = Eraman fokua gora, ezer baldin badago.

command-goto-split-down = Eramak fokua: behera
    .description = Eraman fokua behera, ezer baldin badago.

command-goto-window-previous = Eraman fokua leihora: aurrekoa
    .description = Eraman fokua aurreko leihora, baldin badago.

command-goto-window-next = Eraman fokua leihora: hurrengoa
    .description = Eraman fokua hurrengo leihora, baldin badago.

command-toggle-split-zoom = Zatikatzearen zooma aldatu
    .description = Uneko zatikatzearen zoom egoera aldatu.

command-toggle-readonly = Aldatu irakurri-bakarrik modua
    .description = Uneko gainazalaren irakurketa-modua aldatu.

command-equalize-splits = Berdindu zatikatzeak
    .description = Berdindu zatikatze guztien tamainak

command-reset-window-size = Berezarri leihoaren tamaina
    .description = Berrezarri leihoaren tamaina defekutzkora.

command-inspector-toggle = Aldatu ikuskatzailea
    .description = Aldatu ikuskatzailea.

command-show-gtk-inspector = Erakutsi GTK ikuskatzailea
    .description = Erakutsi GTK ikuskatzailea.

command-show-on-screen-keyboard = Erakutsi pantailako teklatua
    .description = Erakutsi pantailako teklatua baldin badago.

command-open-config-os-open = Ireki konfigurazioa SEren editorearekin
    .description = Ireki konfigurazio-fitxategia sistema eragilearen defekutzko editorearekin.

command-open-config-new-window = Ireki konfigurazioa terminal-leiho berri batean
    .description = Ireki konfigurazio fitxategia leiho berri baten $EDITOR edo $VISUAL erabiliz.

command-reload-config = Birgarkatu konfigurazioa
    .description = Birkargatu konfigurazio-fitxategia.

command-close-surface = Itxi terminala
    .description = Itxi uneko terminala.

command-close-tab-this = Itxi fitxa
    .description = Itxi uneko fitxa.

command-close-tab-other = Itxi beste fitxak
    .description = Itxi fitxa guztian unekoa ezik.

command-close-tab-right = Itxi eskuineko fitxak
    .description = Itxi unekoaren eskuinean dauden fitxa guztiak.

command-close-window = Itxi leihoa
    .description = Itxi uneko leihoa

command-close-all-windows = Itxi leiho guztiak
    .description = Itxi leiho guztiak.

command-toggle-maximize = Aldatu maximizatzea
    .description = Aldatu uneko leihoa maximizatzeko egoerara.

command-toggle-fullscreen = Aldatu pantaila osoa
    .description = Aldatu pantaila osoko egoerara.

command-toggle-window-decorations = Aldatu leihoaren dekorazioak
    .description = Aldatu leihoaren dekorazioak.

command-toggle-window-float-on-top = Aldatu gainean flotatzea
    .description = Aldatu uneko leihoa gainean flotatzeko egoerara.

command-toggle-secure-input = Aldatu sarrera segurua
    .description = Aldatu sarrera seguruko modua.

command-toggle-mouse-reporting = Aldatu sagua informatzea
    .description = Aldatu saguaren mugimenduak terminaleko aplikazioei informatzeko modua

command-toggle-background-opacity = Aldatu atzeko-planoaren opakotasuna
    .description = Aldatu atzeko planoaren opakotasuna, garden hasi den leiho batentzat.

command-check-for-updates = Bilatu eguneraketak
    .description = Bilatu aplikazioaren eguneraketak

command-undo = Desegin
    .description = Desegin azken eragiketa.

command-redo = Berregin
    .description = Berregin desegindako azken eragiketa.

command-quit = Irten
    .description = Itxi aplikazioa

command-text-ghost =
    .description = Jarri { -app-name } txiki bat zure terminalean.
