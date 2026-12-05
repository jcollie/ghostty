### Catalan translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Francesc Arpi <francesc.arpi@gmail.com>, 2025.
### Kristofer Soler <31729650+KristoferSoler@users.noreply.github.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Desenvolupadors de { -app-name }

global-keybind-unavailable = Drecera de teclat global no disponible
    .revoked = El sistema ha revocat la drecera de teclat.
    .denied = El sistema ha denegat la drecera de teclat.

export-io-events-dialog = Exporta els esdeveniments d'E/S del terminal
    .accept = Exporta
    .cancel = Cancel·la

config-editor-window-title = S'està editant el fitxer de configuració { $path }

clipboard-confirm-dialog = Autoritza l'accés al porta-retalls
    .deny = Denegar
    .allow = Permet
    .write-body = Una aplicació està intentant escriure al porta-retalls. El contingut actual del porta-retalls es mostra a continuació.
    .read-body = Una aplicació està intentant llegir del porta-retalls. El contingut actual del porta-retalls es mostra a continuació.
    .unsafe-paste-heading = Avís: Enganxament potencialment insegur
    .unsafe-paste-body = Enganxar aquest text al terminal pot ser perillós, ja que sembla que es podrien executar algunes ordres.
    .remember = Recorda l’opció per a aquest panell dividit
    .remember-hint = Recarrega la configuració per tornar a mostrar aquest missatge

close-confirm-dialog =
    { $target ->
        [app] Surt de { -app-name }?
        [tab] Tanca la pestanya?
        [window] Tanca la finestra?
       *[surface] Tanca la divisió?
    }
    .body =
        { $target ->
            [app] Totes les sessions del terminal es tancaran.
            [tab] Totes les sessions del terminal en aquesta pestanya es tancaran.
            [window] Totes les sessions del terminal en aquesta finestra es tancaran.
           *[surface] El procés actualment en execució en aquesta divisió es tancarà.
        }
    .cancel = Cancel·la
    .close = Tanca

command-palette =
    .placeholder = Executa una ordre…

command-finished-notification =
    .finished = Ordre finalitzada
    .succeeded = Ordre completada amb èxit
    .failed = Ordre fallida

child-exited-banner =
    .succeeded = Ordre completada amb èxit
    .failed = Ordre fallida
    .close = Tanca

config-errors-dialog = Errors de configuració
    .body = S'han trobat un o més errors de configuració. Revisa els errors a continuació i torna a carregar la configuració o ignora aquests errors.
    .ignore = Ignora
    .reload = Carrega la configuració

debug-warning = ⚠️ Estàs executant una versió de depuració de { -app-name }! El rendiment es veurà reduït.

inspector-window = { -app-name }: Inspector de terminal

search-overlay =
    .placeholder = Cerca…
    .previous = Coincidència anterior
    .next = Coincidència següent
    .close = Tanca

surface-error-page = Oh, no.
    .description = No s'ha pogut obtenir un context OpenGL per al renderitzat.

surface-read-only = Només lectura
    .tooltip = Aquest terminal és en mode de només lectura. Encara pots veure, seleccionar i desplaçar-te pel contingut, però no s'enviaran esdeveniments d'entrada a l'aplicació en execució.

surface-context-menu =
    .copy = Copia
    .paste = Enganxa
    .notify-on-next-command-finish = Notifica en finalitzar la propera ordre
    .clear = Neteja
    .reset = Reinicia
    .split = Divideix
    .change-title = Canvia el títol…
    .split-up = Divideix cap amunt
    .split-down = Divideix cap avall
    .split-left = Divideix a l'esquerra
    .split-right = Divideix a la dreta
    .close-split = Tanca la divisió
    .tab = Pestanya
    .change-tab-title = Canvia el títol de la pestanya…
    .new-tab = Nova pestanya
    .close-tab = Tanca la pestanya
    .window = Finestra
    .change-window-title = Canvia el títol de la finestra…
    .new-window = Nova finestra
    .close-window = Tanca la finestra
    .config = Configuració
    .open-config = Obre la configuració amb l'editor del sistema
    .open-config-new-window = Obre la configuració en una finestra nova
    .reload-config = Carrega la configuració

tab-color-dialog =
    .cancel = Cancel·la

title-dialog =
    { $target ->
        [tab] Canvia el títol de la pestanya
        [window] Canvia el títol de la finestra
       *[surface] Canvia el títol del terminal
    }
    .body = Deixa-ho en blanc per restaurar el títol per defecte.
    .cancel = Cancel·la
    .ok = D'acord

window-header =
    .new-tab = Nova pestanya
    .new-split = Nova divisió
    .view-open-tabs = Mostra les pestanyes obertes
    .main-menu = Menú principal

window-toast =
    .config-reloaded = S'ha tornat a carregar la configuració
    .copied = Copiat al porta-retalls
    .cleared = Porta-retalls netejat

window-split-menu =
    .split-up = Divideix cap amunt
    .split-down = Divideix cap avall
    .split-left = Divideix a l'esquerra
    .split-right = Divideix a la dreta

window-main-menu =
    .copy = Copia
    .paste = Enganxa
    .change-window-title = Canvia el títol de la finestra…
    .new-window = Nova finestra
    .close-window = Tanca la finestra
    .change-tab-title = Canvia el títol de la pestanya…
    .new-tab = Nova pestanya
    .close-tab = Tanca la pestanya
    .split = Divideix
    .change-title = Canvia el títol…
    .split-up = Divideix cap amunt
    .split-down = Divideix cap avall
    .split-left = Divideix a l'esquerra
    .split-right = Divideix a la dreta
    .clear = Neteja
    .reset = Reinicia
    .command-palette = Paleta d'ordres
    .terminal-inspector = Inspector de terminal
    .config = Configuració
    .open-config = Obre la configuració amb l'editor del sistema
    .open-config-new-window = Obre la configuració en una finestra nova
    .reload-config = Carrega la configuració
    .about = Sobre { -app-name }
    .quit = Surt

window-tab-menu =
    .change-tab-title = Canvia el títol de la pestanya…

command-reset = Reinicia el terminal
    .description = Restableix el terminal a un estat net.

command-copy-to-clipboard-mixed = Copia al porta-retalls
    .description = Copia el text seleccionat al porta-retalls en format pla i amb estil.

command-copy-to-clipboard-plain = Copia la selecció com a text pla al porta-retalls
    .description = Copia el text seleccionat com a text pla al porta-retalls.

command-copy-to-clipboard-vt = Copia la selecció com a seqüències ANSI al porta-retalls
    .description = Copia el text seleccionat com a seqüències d'escapament ANSI al porta-retalls.

command-copy-to-clipboard-html = Copia la selecció com a HTML al porta-retalls
    .description = Copia el text seleccionat com a HTML al porta-retalls.

command-copy-url-to-clipboard = Copia l'URL al porta-retalls
    .description = Copia l'URL que hi ha sota el cursor al porta-retalls.

command-copy-title-to-clipboard = Copia el títol del terminal al porta-retalls
    .description = Copia el títol del terminal al porta-retalls. Si el títol del terminal no està establert, no té cap efecte.

command-paste-from-clipboard = Enganxa des del porta-retalls
    .description = Enganxa el contingut del porta-retalls principal.

command-paste-from-selection = Enganxa des de la selecció
    .description = Enganxa el contingut del porta-retalls de la selecció.

command-start-search = Inicia la cerca
    .description = Inicia una cerca si no n'hi ha cap d'activa.

command-search-selection = Cerca la selecció
    .description = Inicia una cerca del text seleccionat actualment.

command-end-search = Finalitza la cerca
    .description = Finalitza la cerca actual, si n'hi ha, i amaga els elements de la interfície.

command-navigate-search-next = Resultat de cerca següent
    .description = Navega al resultat de cerca següent, si n'hi ha.

command-navigate-search-previous = Resultat de cerca anterior
    .description = Navega al resultat de cerca anterior, si n'hi ha.

command-increase-font-size = Augmenta la mida de la lletra
    .description = Augmenta la mida de la lletra en 1 punt.

command-decrease-font-size = Redueix la mida de la lletra
    .description = Redueix la mida de la lletra en 1 punt.

command-reset-font-size = Restableix la mida de la lletra
    .description = Restableix la mida de la lletra al valor per defecte.

command-clear-screen = Neteja la pantalla
    .description = Neteja la pantalla i l'historial de desplaçament.

command-select-all = Selecciona-ho tot
    .description = Selecciona tot el text de la pantalla.

command-scroll-to-top = Desplaça't a dalt de tot
    .description = Desplaça't a la part superior de la pantalla.

command-scroll-to-bottom = Desplaça't a baix de tot
    .description = Desplaça't a la part inferior de la pantalla.

command-scroll-to-selection = Desplaça't a la selecció
    .description = Desplaça't al text seleccionat.

command-scroll-page-up = Desplaça una pàgina amunt
    .description = Desplaça la pantalla una pàgina amunt.

command-scroll-page-down = Desplaça una pàgina avall
    .description = Desplaça la pantalla una pàgina avall.

command-write-screen-file-copy = Copia la pantalla a un fitxer temporal i copia'n la ruta
    .description = Copia el contingut de la pantalla a un fitxer temporal i copia la ruta al porta-retalls.

command-write-screen-file-paste = Copia la pantalla a un fitxer temporal i enganxa'n la ruta
    .description = Copia el contingut de la pantalla a un fitxer temporal i enganxa la ruta del fitxer.

command-write-screen-file-open = Copia la pantalla a un fitxer temporal i obre'l
    .description = Copia el contingut de la pantalla a un fitxer temporal i l'obre.

command-write-screen-file-copy-html = Copia la pantalla com a HTML a un fitxer temporal i copia'n la ruta
    .description = Copia el contingut de la pantalla com a HTML a un fitxer temporal i copia la ruta al porta-retalls.

command-write-screen-file-paste-html = Copia la pantalla com a HTML a un fitxer temporal i enganxa'n la ruta
    .description = Copia el contingut de la pantalla com a HTML a un fitxer temporal i enganxa la ruta del fitxer.

command-write-screen-file-open-html = Copia la pantalla com a HTML a un fitxer temporal i obre'l
    .description = Copia el contingut de la pantalla com a HTML a un fitxer temporal i l'obre.

command-write-screen-file-copy-vt = Copia la pantalla com a seqüències ANSI a un fitxer temporal i copia'n la ruta
    .description = Copia el contingut de la pantalla com a seqüències d'escapada ANSI a un fitxer temporal i copia la ruta al porta-retalls.

command-write-screen-file-paste-vt = Copia la pantalla com a seqüències ANSI a un fitxer temporal i enganxa'n la ruta
    .description = Copia el contingut de la pantalla com a seqüències d'escapada ANSI a un fitxer temporal i enganxa la ruta del fitxer.

command-write-screen-file-open-vt = Copia la pantalla com a seqüències ANSI a un fitxer temporal i obre'l
    .description = Copia el contingut de la pantalla com a seqüències d'escapada ANSI a un fitxer temporal i l'obre.

command-write-selection-file-copy = Copia la selecció a un fitxer temporal i copia'n la ruta
    .description = Copia el contingut de la selecció a un fitxer temporal i copia la ruta al porta-retalls.

command-write-selection-file-paste = Copia la selecció a un fitxer temporal i enganxa'n la ruta
    .description = Copia el contingut de la selecció a un fitxer temporal i enganxa la ruta del fitxer.

command-write-selection-file-open = Copia la selecció a un fitxer temporal i obre'l
    .description = Copia el contingut de la selecció a un fitxer temporal i l'obre.

command-write-selection-file-copy-html = Copia la selecció com a HTML a un fitxer temporal i copia'n la ruta
    .description = Copia el contingut de la selecció com a HTML a un fitxer temporal i copia la ruta al porta-retalls.

command-write-selection-file-paste-html = Copia la selecció com a HTML a un fitxer temporal i enganxa'n la ruta
    .description = Copia el contingut de la selecció com a HTML a un fitxer temporal i enganxa la ruta del fitxer.

command-write-selection-file-open-html = Copia la selecció com a HTML a un fitxer temporal i obre'l
    .description = Copia el contingut de la selecció com a HTML a un fitxer temporal i l'obre.

command-write-selection-file-copy-vt = Copia la selecció com a seqüències ANSI a un fitxer temporal i copia'n la ruta
    .description = Copia el contingut de la selecció com a seqüències d'escapada ANSI a un fitxer temporal i copia la ruta al porta-retalls.

command-write-selection-file-paste-vt = Copia la selecció com a seqüències ANSI a un fitxer temporal i enganxa'n la ruta
    .description = Copia el contingut de la selecció com a seqüències d'escapada ANSI a un fitxer temporal i enganxa la ruta del fitxer.

command-write-selection-file-open-vt = Copia la selecció com a seqüències ANSI a un fitxer temporal i obre'l
    .description = Copia el contingut de la selecció com a seqüències d'escapada ANSI a un fitxer temporal i l'obre.

command-new-window = Nova finestra
    .description = Obre una finestra nova.

command-new-tab = Nova pestanya
    .description = Obre una pestanya nova.

command-move-tab-left = Mou la pestanya a l'esquerra
    .description = Mou la pestanya actual a l'esquerra.

command-move-tab-right = Mou la pestanya a la dreta
    .description = Mou la pestanya actual a la dreta.

command-move-tab-to-new-window = Mou la pestanya a una finestra nova
    .description = Mou la pestanya actual a una finestra nova.

command-toggle-tab-overview = Commuta la vista general de pestanyes
    .description = Commuta la vista general de les pestanyes.

command-prompt-surface-title = Canvia el títol del terminal…
    .description = Demana un títol nou per al terminal actual.

command-prompt-tab-title = Canvia el títol de la pestanya…
    .description = Demana un títol nou per a la pestanya actual.

command-prompt-window-title = Canvia el títol de la finestra…

command-new-split-left = Divideix a l'esquerra
    .description = Divideix el terminal a l'esquerra.

command-new-split-right = Divideix a la dreta
    .description = Divideix el terminal a la dreta.

command-new-split-up = Divideix cap amunt
    .description = Divideix el terminal cap amunt.

command-new-split-down = Divideix cap avall
    .description = Divideix el terminal cap avall.

command-goto-split-previous = Enfoca la divisió: anterior
    .description = Enfoca la divisió anterior, si n'hi ha.

command-goto-split-next = Enfoca la divisió: següent
    .description = Enfoca la divisió següent, si n'hi ha.

command-goto-split-left = Enfoca la divisió: esquerra
    .description = Enfoca la divisió de l'esquerra, si existeix.

command-goto-split-right = Enfoca la divisió: dreta
    .description = Enfoca la divisió de la dreta, si existeix.

command-goto-split-up = Enfoca la divisió: amunt
    .description = Enfoca la divisió de dalt, si existeix.

command-goto-split-down = Enfoca la divisió: avall
    .description = Enfoca la divisió de baix, si existeix.

command-goto-window-previous = Enfoca la finestra: anterior
    .description = Enfoca la finestra anterior, si n'hi ha.

command-goto-window-next = Enfoca la finestra: següent
    .description = Enfoca la finestra següent, si n'hi ha.

command-toggle-split-zoom = Commuta el zoom de la divisió
    .description = Commuta l'estat de zoom de la divisió actual.

command-toggle-readonly = Commuta el mode de només lectura
    .description = Commuta el mode de només lectura de la superfície actual.

command-equalize-splits = Iguala les divisions
    .description = Iguala la mida de totes les divisions.

command-reset-window-size = Restableix la mida de la finestra
    .description = Restableix la mida de la finestra al valor per defecte.

command-inspector-toggle = Commuta l'inspector
    .description = Commuta l'inspector.

command-show-gtk-inspector = Mostra l'inspector de GTK
    .description = Mostra l'inspector de GTK.

command-show-on-screen-keyboard = Mostra el teclat en pantalla
    .description = Mostra el teclat en pantalla, si n'hi ha.

command-open-config-os-open = Obre la configuració amb l'editor del sistema
    .description = Obre el fitxer de configuració amb l'editor per defecte del sistema.

command-open-config-new-window = Obre la configuració en una finestra de terminal nova
    .description = Obre el fitxer de configuració en una finestra nova amb $EDITOR o $VISUAL.

command-reload-config = Torna a carregar la configuració
    .description = Torna a carregar el fitxer de configuració.

command-close-surface = Tanca el terminal
    .description = Tanca el terminal actual.

command-close-tab-this = Tanca la pestanya
    .description = Tanca la pestanya actual.

command-close-tab-other = Tanca les altres pestanyes
    .description = Tanca totes les pestanyes d'aquesta finestra excepte l'actual.

command-close-tab-right = Tanca les pestanyes a la dreta
    .description = Tanca totes les pestanyes a la dreta de l'actual.

command-close-window = Tanca la finestra
    .description = Tanca la finestra actual.

command-close-all-windows = Tanca totes les finestres
    .description = Tanca totes les finestres.

command-toggle-maximize = Commuta la maximització
    .description = Commuta l'estat maximitzat de la finestra actual.

command-toggle-fullscreen = Commuta la pantalla completa
    .description = Commuta l'estat de pantalla completa de la finestra actual.

command-toggle-window-decorations = Commuta les decoracions de la finestra
    .description = Commuta les decoracions de la finestra.

command-toggle-window-float-on-top = Commuta el sempre a sobre
    .description = Commuta l'estat de sempre a sobre de la finestra actual.

command-toggle-secure-input = Commuta l'entrada segura
    .description = Commuta el mode d'entrada segura.

command-toggle-mouse-reporting = Commuta la notificació del ratolí
    .description = Commuta si els esdeveniments del ratolí es notifiquen a les aplicacions del terminal.

command-toggle-background-opacity = Commuta l'opacitat del fons
    .description = Commuta l'opacitat del fons d'una finestra que s'ha iniciat transparent.

command-check-for-updates = Comprova si hi ha actualitzacions
    .description = Comprova si hi ha actualitzacions de l'aplicació.

command-undo = Desfés
    .description = Desfés l'última acció.

command-redo = Refés
    .description = Refés l'última acció desfeta.

command-quit = Surt
    .description = Surt de l'aplicació.

command-text-ghost =
    .description = Posa una mica de { -app-name } al teu terminal.
