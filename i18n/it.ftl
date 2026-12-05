### Italian translations for com.mitchellh.ghostty package.
### Traduzioni italiane per il pacchetto com.mitchellh.ghostty.
### Copyright (C) 2025 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Giacomo Bettini <giaco.bettini@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Sviluppatori di { -app-name }

global-keybind-unavailable = Scorciatoia globale non disponibile.
    .revoked = La scorciatoia è stata revocata dal sistema.
    .denied = La scorciatoia è stata negata dal sistema.

export-io-events-dialog = Esporta eventi di I/O del terminale
    .accept = Esporta
    .cancel = Annulla

config-editor-window-title = Modificando il file di configurazione { $path }

clipboard-confirm-dialog = Consenti accesso agli Appunti
    .deny = Non consentire
    .allow = Consenti
    .write-body = Un'applicazione sta cercando di scrivere negli Appunti. Il contenuto attuale degli Appunti è mostrato di seguito.
    .read-body = Un'applicazione sta cercando di leggere dagli Appunti. Il contenuto attuale degli Appunti è mostrato di seguito.
    .unsafe-paste-heading = Attenzione: Incolla potenzialmente pericoloso
    .unsafe-paste-body = Incollare questo testo nel terminale potrebbe essere pericoloso poiché sembra contenere comandi che potrebbero venire eseguiti.
    .remember = Ricorda scelta per questo riquadro
    .remember-hint = Ricarica la configurazione per visualizzare nuovamente questo messaggio

close-confirm-dialog =
    { $target ->
        [app] Chiudere { -app-name }?
        [tab] Chiudere scheda?
        [window] Chiudere finestra?
       *[surface] Chiudere riquadro?
    }
    .body =
        { $target ->
            [app] Tutte le sessioni del terminale saranno terminate.
            [tab] Tutte le sessioni del terminale in questa scheda saranno terminate.
            [window] Tutte le sessioni del terminale in questa finestra saranno terminate.
           *[surface] Il processo attualmente in esecuzione in questo riquadro sarà terminato.
        }
    .cancel = Annulla
    .close = Chiudi

command-palette =
    .placeholder = Esegui un comando…

command-finished-notification =
    .finished = Comando terminato
    .succeeded = Comando riuscito
    .failed = Comando fallito

child-exited-banner =
    .succeeded = Comando riuscito
    .failed = Comando fallito
    .close = Chiudi

config-errors-dialog = Errori di configurazione
    .body = Sono stati trovati uno o più errori di configurazione. Controlla gli errori seguenti, poi ricarica la tua configurazione o ignora quegli errori.
    .ignore = Ignora
    .reload = Ricarica configurazione

debug-warning = ⚠️ Stai usando una build di debug di { -app-name }! Le prestazioni saranno ridotte.

inspector-window = { -app-name }: Ispettore del terminale

search-overlay =
    .placeholder = Cerca…
    .previous = Corrispondenza precedente
    .next = Corrispondenza successiva
    .close = Chiudi

surface-error-page = Oh no!
    .description = Impossibile ottenere un contesto OpenGL per il rendering.

surface-read-only = Sola lettura
    .tooltip = Questo terminale è in modalità di sola lettura. Puoi ancora vedere, selezionare e scorrere il contenuto, ma non verrà inviato alcun evento di input all'applicazione in esecuzione.

surface-context-menu =
    .copy = Copia
    .paste = Incolla
    .notify-on-next-command-finish = Notifica al termine del prossimo comando
    .clear = Pulisci
    .reset = Reimposta
    .split = Riquadro
    .change-title = Cambia titolo…
    .split-up = Dividi in alto
    .split-down = Dividi in basso
    .split-left = Dividi a sinistra
    .split-right = Dividi a destra
    .close-split = Chiudi riquadro
    .tab = Scheda
    .change-tab-title = Cambia titolo scheda…
    .new-tab = Nuova scheda
    .close-tab = Chiudi scheda
    .window = Finestra
    .change-window-title = Cambia titolo finestra…
    .new-window = Nuova finestra
    .close-window = Chiudi finestra
    .config = Configurazione
    .open-config = Apri configurazione nell'editor di sistema
    .open-config-new-window = Apri configurazione in una nuova finestra
    .reload-config = Ricarica configurazione

tab-color-dialog =
    .cancel = Annulla

title-dialog =
    { $target ->
        [tab] Cambia titolo della scheda
        [window] Cambia titolo della finestra
       *[surface] Cambia titolo del terminale
    }
    .body = Lasciare vuoto per ripristinare il titolo predefinito.
    .cancel = Annulla
    .ok = OK

window-header =
    .new-tab = Nuova scheda
    .new-split = Nuovo riquadro
    .view-open-tabs = Vedi schede aperte
    .main-menu = Menù principale

window-toast =
    .config-reloaded = Configurazione ricaricata
    .copied = Copiato negli Appunti
    .cleared = Appunti svuotati

window-split-menu =
    .split-up = Dividi in alto
    .split-down = Dividi in basso
    .split-left = Dividi a sinistra
    .split-right = Dividi a destra

window-main-menu =
    .copy = Copia
    .paste = Incolla
    .change-window-title = Cambia titolo finestra…
    .new-window = Nuova finestra
    .close-window = Chiudi finestra
    .change-tab-title = Cambia titolo scheda…
    .new-tab = Nuova scheda
    .close-tab = Chiudi scheda
    .split = Riquadro
    .change-title = Cambia titolo…
    .split-up = Dividi in alto
    .split-down = Dividi in basso
    .split-left = Dividi a sinistra
    .split-right = Dividi a destra
    .clear = Pulisci
    .reset = Reimposta
    .command-palette = Riquadro comandi
    .terminal-inspector = Ispettore del terminale
    .config = Configurazione
    .open-config = Apri configurazione nell'editor di sistema
    .open-config-new-window = Apri configurazione in una nuova finestra
    .reload-config = Ricarica configurazione
    .about = Informazioni su { -app-name }
    .quit = Chiudi

window-tab-menu =
    .change-tab-title = Cambia titolo scheda…

command-reset = Reimposta terminale
    .description = Reimposta il terminale a uno stato pulito.

command-copy-to-clipboard-mixed = Copia negli Appunti
    .description = Copia il testo selezionato negli Appunti sia in formato semplice che formattato.

command-copy-to-clipboard-plain = Copia selezione come testo semplice negli Appunti
    .description = Copia il testo selezionato come testo semplice negli Appunti.

command-copy-to-clipboard-vt = Copia selezione come sequenze ANSI negli Appunti
    .description = Copia il testo selezionato come sequenze di escape ANSI negli Appunti.

command-copy-to-clipboard-html = Copia selezione come HTML negli Appunti
    .description = Copia il testo selezionato come HTML negli Appunti.

command-copy-url-to-clipboard = Copia URL negli Appunti
    .description = Copia l'URL sotto il cursore negli Appunti.

command-copy-title-to-clipboard = Copia titolo del terminale negli Appunti
    .description = Copia il titolo del terminale negli Appunti. Se il terminale non ha un titolo, questa azione non ha alcun effetto.

command-paste-from-clipboard = Incolla dagli Appunti
    .description = Incolla i contenuti degli Appunti principali.

command-paste-from-selection = Incolla dalla selezione
    .description = Incolla i contenuti dagli Appunti di selezione.

command-start-search = Inizia ricerca
    .description = Inizia una ricerca se non è già in corso.

command-search-selection = Cerca selezione
    .description = Inizia una ricerca per la selezione di testo corrente.

command-end-search = Termina ricerca
    .description = Termina la ricerca in corso, se attiva, e nascondi i relativi elementi dell'interfaccia grafica.

command-navigate-search-next = Prossimo risultato di ricerca
    .description = Vai al prossimo risultato di ricerca, se presente.

command-navigate-search-previous = Risultato di ricerca precedente
    .description = Vai al risultato di ricerca precedente, se presente.

command-increase-font-size = Aumenta dimensione del font
    .description = Aumenta la dimensione del font di 1 punto.

command-decrease-font-size = Diminuisci dimensione del font
    .description = Diminuisci la dimensione del font di 1 punto.

command-reset-font-size = Reimposta dimensione del font
    .description = Reimposta la dimensione del font al valore predefinito.

command-clear-screen = Pulisci schermo
    .description = Pulisci lo schermo e la cronologia di scorrimento.

command-select-all = Seleziona tutto
    .description = Seleziona tutto il testo sullo schermo.

command-scroll-to-top = Scorri all'inizio
    .description = Scorri all'inizio dello schermo.

command-scroll-to-bottom = Scorri alla fine
    .description = Scorri alla fine dello schermo.

command-scroll-to-selection = Scorri alla selezione
    .description = Scorri al testo selezionato.

command-scroll-page-up = Scorri su di una pagina
    .description = Scorri lo schermo in su di una pagina.

command-scroll-page-down = Scorri giù di una pagina
    .description = Scorri lo schermo in giù di una pagina.

command-write-screen-file-copy = Copia schermo in file temporaneo e copia percorso
    .description = Copia i contenuti dello schermo in un file temporaneo e copiane il percorso negli Appunti.

command-write-screen-file-paste = Copia schermo in file temporaneo e incolla il percorso
    .description = Copia i contenuti dello schermo in un file temporaneo e incolla il percorso al file.

command-write-screen-file-open = Copia schermo in file temporaneo e apri
    .description = Copia i contenuti dello schermo in un file temporaneo e aprilo.

command-write-screen-file-copy-html = Copia schermo come HTML in file temporaneo e copia percorso
    .description = Copia i contenuti dello schermo come HTML in un file temporaneo e copiane il percorso negli Appunti.

command-write-screen-file-paste-html = Copia schermo come HTML in file temporaneo e incolla percorso
    .description = Copia i contenuti dello schermo come HTML in un file temporaneo e incolla il percorso al file.

command-write-screen-file-open-html = Copia schermo come HTML in file temporaneo e apri
    .description = Copia i contenuti dello schermo come HTML in un file temporaneo e aprilo.

command-write-screen-file-copy-vt = Copia schermo come sequenze ANSI in file temporaneo e apri
    .description = Copia i contenuti dello schermo come sequenze di escape ANSI in un file temporaneo e copiane il percorso negli Appunti.

command-write-screen-file-paste-vt = Copia schermo come sequenze ANSI in file temporaneo e incolla percorso
    .description = Copia i contenuti dello schermo come sequenze di escape ANSI in un file temporaneo e incolla il percorso al file.

command-write-screen-file-open-vt = Copia schermo come sequenze ANSI in file temporaneo e apri
    .description = Copia i contenuti dello schermo come sequenze di escape ANSI in un file temporaneo e aprilo.

command-write-selection-file-copy = Copia selezione in file temporaneo e copia percorso
    .description = Copia i contenuti della selezione in un file temporaneo e copiane il percorso negli Appunti.

command-write-selection-file-paste = Copia selezione in file temporaneo e incolla percorso
    .description = Copia i contenuti della selezione in un file temporaneo e incolla il percorso al file.

command-write-selection-file-open = Copia selezione in file temporaneo e apri
    .description = Copia i contenuti della selezione in un file temporaneo e aprilo.

command-write-selection-file-copy-html = Copia selezione come HTML in file temporaneo e copia percorso
    .description = Copia i contenuti della selezione come HTML in un file temporaneo e copiane il percorso negli Appunti.

command-write-selection-file-paste-html = Copia selezione come HTML in file temporaneo e incolla percorso
    .description = Copia i contenuti della selezione come HTML in un file temporaneo e incolla il percorso al file.

command-write-selection-file-open-html = Copia selezione come HTML in file temporaneo e apri
    .description = Copia i contenuti della selezione come HTML in un file temporaneo e aprilo.

command-write-selection-file-copy-vt = Copia selezione come sequenze ANSI in file temporaneo e copia percorso
    .description = Copia i contenuti della selezione come sequenze di escape ANSI in un file temporaneo e copia il percorso negli Appunti.

command-write-selection-file-paste-vt = Copia selezione come sequenze ANSI in file temporaneo e incolla percorso
    .description = Copia i contenuti della selezione come sequenze di escape ANSI in un file temporaneo e incolla il percorso al file.

command-write-selection-file-open-vt = Copia selezione come sequenze ANSI in file temporaneo e apri
    .description = Copia i contenuti della selezione come sequenze di escape ANSI in un file temporaneo e aprilo.

command-new-window = Nuova finestra
    .description = Apri una nuova finestra.

command-new-tab = Nuova scheda
    .description = Apri una nuova scheda.

command-move-tab-left = Sposta scheda a sinistra
    .description = Sposta la scheda corrente a sinistra.

command-move-tab-right = Sposta scheda a destra
    .description = Sposta la scheda corrente a destra.

command-move-tab-to-new-window = Sposta scheda in nuova finestra
    .description = Sposta la scheda corrente in una nuova finestra.

command-toggle-tab-overview = Mostra/nascondi panoramica schede
    .description = Mostra/nascondi la panoramica delle schede.

command-prompt-surface-title = Cambia titolo del terminale…
    .description = Richiedi un nuovo titolo per il terminale corrente.

command-prompt-tab-title = Cambia titolo scheda…
    .description = Richiedi un nuovo titolo per la scheda corrente.

command-prompt-window-title = Cambia titolo finestra…

command-new-split-left = Dividi a sinistra
    .description = Dividi il terminale a sinistra.

command-new-split-right = Dividi a destra
    .description = Dividi il terminale a destra.

command-new-split-up = Dividi in alto
    .description = Dividi il terminale in alto.

command-new-split-down = Dividi in basso
    .description = Dividi il terminale in basso.

command-goto-split-previous = Metti a fuoco riquadro: precedente
    .description = Metti a fuoco il riquadro precedente, se presente

command-goto-split-next = Metti a fuoco riquadro: prossima
    .description = Metti a fuoco il prossimo riquadro, se presente

command-goto-split-left = Metti a fuoco riquadro: sinistra
    .description = Metti a fuoco il riquadro a sinistra, se presente.

command-goto-split-right = Metti a fuoco riquadro: destra
    .description = Metti a fuoco il riquadro a destra, se presente.

command-goto-split-up = Metti a fuoco riquadro: sopra
    .description = Metti a fuoco il riquadro sopra, se presente.

command-goto-split-down = Metti a fuoco riquadro: sotto
    .description = Metti a fuoco il riquadro sotto, se presente.

command-goto-window-previous = Metti a fuoco finestra: precedente
    .description = Metti a fuoco la finestra precedente, se presente

command-goto-window-next = Metti a fuoco finestra: prossima
    .description = Metti a fuoco la prossima finestra, se presente

command-toggle-split-zoom = Attiva/disattiva zoom riquadro
    .description = Attiva/disattiva lo zoom del riquadro corrente.

command-toggle-readonly = Attiva/disattiva modalità di sola lettura
    .description = Attiva/disattiva la modalità di sola lettura per la superficie corrente.

command-equalize-splits = Distribuisci riquadri
    .description = Distribuisci uniformemente le dimensioni di tutti i riquadri.

command-reset-window-size = Reimposta dimensione finestra
    .description = Reimposta la dimensione della finestra al valore predefinito.

command-inspector-toggle = Attiva/disattiva ispettore
    .description = Attiva/disattiva l'ispettore.

command-show-gtk-inspector = Mostra l'ispettore GTK
    .description = Mostra l'ispettore GTK.

command-show-on-screen-keyboard = Mostra tastiera su schermo
    .description = Mostra la tastiera su schermo, se presente.

command-open-config-os-open = Apri configurazione usando l'editor di sistema
    .description = Apri il file di configurazione con l'editor predefinito del sistema.

command-open-config-new-window = Apri configurazione in nuova finestra del terminale
    .description = Apri il file di configurazione in una nuova finestra usando $EDITOR o $VISUAL.

command-reload-config = Ricarica configurazione
    .description = Ricarica il file di configurazione.

command-close-surface = Chiudi terminale
    .description = Chiudi il terminale corrente.

command-close-tab-this = Chiudi scheda
    .description = Chiudi la scheda corrente.

command-close-tab-other = Chiudi altre schede
    .description = Chiudi tutte le schede in questa finestra tranne quella corrente.

command-close-tab-right = Chiudi schede a destra
    .description = Chiudi tutte le schede a destra di quella corrente.

command-close-window = Chiudi finestra
    .description = Chiudi la finestra corrente.

command-close-all-windows = Chiudi tutte le finestre
    .description = Chiudi tutte le finestre.

command-toggle-maximize = Attiva/disattiva massimizzazione
    .description = Attiva/disattiva la massimizzazione della finestra corrente.

command-toggle-fullscreen = Attiva/disattiva schermo intero
    .description = Attiva/disattiva la modalità a schermo intero della finestra corrente.

command-toggle-window-decorations = Attiva/disattiva decorazioni finestra
    .description = Attiva/disattiva le decorazioni della finestra.

command-toggle-window-float-on-top = Attiva/disattiva sempre in primo piano
    .description = Attiva/disattiva la modalità sempre in primo piano per la finestra corrente.

command-toggle-secure-input = Attiva/disattiva input sicuro
    .description = Attiva/disattiva la modalità di input sicuro.

command-toggle-mouse-reporting = Attiva/disattiva segnalazione mouse
    .description = Attiva/disattiva l'invio degli eventi del mouse alle applicazioni del terminale.

command-toggle-background-opacity = Attiva/disattiva opacità sfondo
    .description = Attiva/disattiva l'opacità dello sfondo di una finestra avviata come trasparente.

command-check-for-updates = Controlla aggiornamenti
    .description = Controlla la disponibilità di aggiornamenti dell'applicazione.

command-undo = Annulla
    .description = Annulla l'ultima azione.

command-redo = Ripristina
    .description = Ripristina l'ultima azione annullata.

command-quit = Chiudi
    .description = Chiudi l'applicazione.

command-text-ghost =
    .description = Metti un piccolo { -app-name } nel tuo terminale.
