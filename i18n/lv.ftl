### Latvian translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Ēriks Remess <eriks@remess.lv>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } izstrādātāji

global-keybind-unavailable = Globālā taustiņu sasaiste nav pieejama
    .revoked = Sistēma atsauca taustiņu sasaisti.
    .denied = Sistēma noraidīja taustiņu sasaisti.

export-io-events-dialog = Eksportēt termināļa ievades un izvades notikumus
    .accept = Eksportēt
    .cancel = Atcelt

config-editor-window-title = Konfigurācijas faila rediģēšana: { $path }

clipboard-confirm-dialog = Atļaut piekļuvi starpliktuvei
    .deny = Noraidīt
    .allow = Atļaut
    .write-body = Lietotne mēģina rakstīt starpliktuvē. Zemāk ir redzams pašreizējais starpliktuves saturs.
    .read-body = Lietotne mēģina lasīt no starpliktuves. Zemāk ir redzams pašreizējais starpliktuves saturs.
    .unsafe-paste-heading = Brīdinājums: potenciāli nedroša ielīmēšana
    .unsafe-paste-body = Šī teksta ielīmēšana terminālī var būt bīstama, jo tas, iespējams, satur izpildāmas komandas.
    .remember = Atcerēties izvēli šim nodalījumam
    .remember-hint = Lai šo uzvedni parādītu vēlreiz, pārlādējiet konfigurāciju

close-confirm-dialog =
    { $target ->
        [app] Iziet no { -app-name }?
        [tab] Aizvērt cilni?
        [window] Aizvērt logu?
       *[surface] Aizvērt nodalījumu?
    }
    .body =
        { $target ->
            [app] Visas termināļa sesijas tiks pārtrauktas.
            [tab] Visas termināļa sesijas šajā cilnē tiks pārtrauktas.
            [window] Visas termināļa sesijas šajā logā tiks pārtrauktas.
           *[surface] Pašlaik palaistais process šajā nodalījumā tiks pārtraukts.
        }
    .cancel = Atcelt
    .close = Aizvērt

command-palette =
    .placeholder = Izpildīt komandu…
    .focus = Fokusēt: { $title }
    .untitled = Bez nosaukuma

command-finished-notification =
    .finished = Komanda izpildīta
    .succeeded = Komanda izdevās
    .failed = Komanda neizdevās

child-exited-banner =
    .succeeded = Komanda izdevās
    .failed = Komanda neizdevās
    .close = Aizvērt

config-errors-dialog = Konfigurācijas kļūdas
    .body = Tika atrasta viena vai vairākas konfigurācijas kļūdas. Lūdzu, pārskatiet zemāk redzamās kļūdas un pārlādējiet konfigurāciju vai ignorējiet tās.
    .ignore = Ignorēt
    .reload = Pārlādēt konfigurāciju

debug-warning = ⚠️ Jūs izmantojat { -app-name } atkļūdošanas būvējumu! Veiktspēja būs zemāka.

inspector-window = { -app-name }: Termināļa inspektors

search-overlay =
    .placeholder = Meklēt…
    .previous = Iepriekšējā atbilstība
    .next = Nākamā atbilstība
    .close = Aizvērt

surface-error-page = Ak, nē.
    .description = Neizdevās iegūt OpenGL kontekstu attēlošanai.

surface-read-only = Tikai lasīšanai
    .tooltip = Šis terminālis ir tikai lasīšanas režīmā. Jūs joprojām varat skatīt, atlasīt un ritināt saturu, taču ievade netiks sūtīta palaistajai lietotnei.

surface-context-menu =
    .copy = Kopēt
    .paste = Ielīmēt
    .notify-on-next-command-finish = Paziņot, kad nākamā komanda būs izpildīta
    .clear = Notīrīt
    .reset = Atiestatīt
    .split = Sadalīt
    .change-title = Mainīt virsrakstu…
    .split-up = Sadalīt uz augšu
    .split-down = Sadalīt uz leju
    .split-left = Sadalīt pa kreisi
    .split-right = Sadalīt pa labi
    .close-split = Aizvērt nodalījumu
    .tab = Cilne
    .change-tab-title = Mainīt cilnes virsrakstu…
    .new-tab = Jauna cilne
    .close-tab = Aizvērt cilni
    .window = Logs
    .change-window-title = Mainīt loga virsrakstu…
    .new-window = Jauns logs
    .close-window = Aizvērt logu
    .config = Konfigurācija
    .open-config = Atvērt konfigurāciju noklusējuma redaktorā
    .open-config-new-window = Atvērt konfigurāciju jaunā logā
    .reload-config = Pārlādēt konfigurāciju

tab-color-dialog = Cilnes krāsa
    .cancel = Atcelt
    .none = Bez krāsas
    .blue = Zils
    .teal = Zilganzaļš
    .green = Zaļš
    .yellow = Dzeltens
    .orange = Oranžs
    .red = Sarkans
    .pink = Rozā
    .purple = Violets
    .slate = Pelēks

title-dialog =
    { $target ->
        [tab] Mainīt cilnes virsrakstu
        [window] Mainīt loga virsrakstu
       *[surface] Mainīt termināļa virsrakstu
    }
    .body = Atstājiet lauku tukšu, lai atjaunotu noklusēto virsrakstu.
    .cancel = Atcelt
    .ok = Labi

window-header =
    .new-tab = Jauna cilne
    .new-split = Jauns nodalījums
    .view-open-tabs = Skatīt atvērtās cilnes
    .main-menu = Galvenā izvēlne

window-toast =
    .config-reloaded = Konfigurācija pārlādēta
    .copied = Nokopēts starpliktuvē
    .cleared = Starpliktuve notīrīta

window-split-menu =
    .split-up = Sadalīt uz augšu
    .split-down = Sadalīt uz leju
    .split-left = Sadalīt pa kreisi
    .split-right = Sadalīt pa labi

window-main-menu =
    .copy = Kopēt
    .paste = Ielīmēt
    .change-window-title = Mainīt loga virsrakstu…
    .new-window = Jauns logs
    .close-window = Aizvērt logu
    .change-tab-title = Mainīt cilnes virsrakstu…
    .new-tab = Jauna cilne
    .close-tab = Aizvērt cilni
    .split = Sadalīt
    .change-title = Mainīt virsrakstu…
    .split-up = Sadalīt uz augšu
    .split-down = Sadalīt uz leju
    .split-left = Sadalīt pa kreisi
    .split-right = Sadalīt pa labi
    .clear = Notīrīt
    .reset = Atiestatīt
    .command-palette = Komandu palete
    .terminal-inspector = Termināļa inspektors
    .config = Konfigurācija
    .open-config = Atvērt konfigurāciju noklusējuma redaktorā
    .open-config-new-window = Atvērt konfigurāciju jaunā logā
    .reload-config = Pārlādēt konfigurāciju
    .about = Par { -app-name }
    .quit = Iziet

window-tab-menu =
    .change-tab-title = Mainīt cilnes virsrakstu…
    .change-tab-color = Mainīt cilnes krāsu…

command-reset = Atiestatīt termināli
    .description = Atiestatīt termināli tīrā stāvoklī.

command-copy-to-clipboard-mixed = Kopēt starpliktuvē
    .description = Kopēt atlasīto tekstu starpliktuvē gan kā vienkāršu tekstu, gan ar formatējumu.

command-copy-to-clipboard-plain = Kopēt atlasi starpliktuvē kā vienkāršu tekstu
    .description = Kopēt atlasīto tekstu starpliktuvē kā vienkāršu tekstu.

command-copy-to-clipboard-vt = Kopēt atlasi starpliktuvē kā ANSI sekvences
    .description = Kopēt atlasīto tekstu starpliktuvē kā ANSI vadības sekvences.

command-copy-to-clipboard-html = Kopēt atlasi starpliktuvē kā HTML
    .description = Kopēt atlasīto tekstu starpliktuvē kā HTML.

command-copy-url-to-clipboard = Kopēt URL starpliktuvē
    .description = Kopēt zem kursora esošo URL starpliktuvē.

command-copy-title-to-clipboard = Kopēt termināļa virsrakstu starpliktuvē
    .description = Kopēt termināļa virsrakstu starpliktuvē. Ja termināļa virsraksts nav iestatīts, šī darbība neko nemaina.

command-paste-from-clipboard = Ielīmēt no starpliktuves
    .description = Ielīmēt galvenās starpliktuves saturu.

command-paste-from-selection = Ielīmēt no atlases
    .description = Ielīmēt atlases starpliktuves saturu.

command-start-search = Sākt meklēšanu
    .description = Sākt meklēšanu, ja tā vēl nav aktīva.

command-search-selection = Meklēt atlasīto tekstu
    .description = Sākt meklēt pašreiz atlasīto tekstu.

command-end-search = Beigt meklēšanu
    .description = Beigt pašreizējo meklēšanu, ja tāda ir, un paslēpt GUI elementus.

command-navigate-search-next = Nākamais meklēšanas rezultāts
    .description = Pāriet uz nākamo meklēšanas rezultātu, ja tāds ir.

command-navigate-search-previous = Iepriekšējais meklēšanas rezultāts
    .description = Pāriet uz iepriekšējo meklēšanas rezultātu, ja tāds ir.

command-increase-font-size = Palielināt fonta izmēru
    .description = Palielināt fonta izmēru par 1 punktu.

command-decrease-font-size = Samazināt fonta izmēru
    .description = Samazināt fonta izmēru par 1 punktu.

command-reset-font-size = Atiestatīt fonta izmēru
    .description = Atiestatīt fonta izmēru uz noklusēto.

command-clear-screen = Notīrīt ekrānu
    .description = Notīrīt ekrānu un ritināšanas vēsturi.

command-select-all = Atlasīt visu
    .description = Atlasīt visu ekrānā redzamo tekstu.

command-scroll-to-top = Ritināt līdz sākumam
    .description = Ritināt līdz ekrāna sākumam.

command-scroll-to-bottom = Ritināt līdz beigām
    .description = Ritināt līdz ekrāna beigām.

command-scroll-to-selection = Ritināt līdz atlasei
    .description = Ritināt līdz atlasītajam tekstam.

command-scroll-page-up = Ritināt lapu augšup
    .description = Ritināt ekrānu vienu lapu augšup.

command-scroll-page-down = Ritināt lapu lejup
    .description = Ritināt ekrānu vienu lapu lejup.

command-write-screen-file-copy = Kopēt ekrānu pagaidu failā un kopēt tā ceļu
    .description = Kopēt ekrāna saturu pagaidu failā un kopēt faila ceļu starpliktuvē.

command-write-screen-file-paste = Kopēt ekrānu pagaidu failā un ielīmēt ceļu
    .description = Kopēt ekrāna saturu pagaidu failā un ielīmēt faila ceļu.

command-write-screen-file-open = Kopēt ekrānu pagaidu failā un atvērt
    .description = Kopēt ekrāna saturu pagaidu failā un atvērt to.

command-write-screen-file-copy-html = Kopēt ekrānu kā HTML pagaidu failā un kopēt ceļu
    .description = Kopēt ekrāna saturu kā HTML pagaidu failā un kopēt faila ceļu starpliktuvē.

command-write-screen-file-paste-html = Kopēt ekrānu kā HTML pagaidu failā un ielīmēt ceļu
    .description = Kopēt ekrāna saturu kā HTML pagaidu failā un ielīmēt faila ceļu.

command-write-screen-file-open-html = Kopēt ekrānu kā HTML pagaidu failā un atvērt
    .description = Kopēt ekrāna saturu kā HTML pagaidu failā un atvērt to.

command-write-screen-file-copy-vt = Kopēt ekrānu kā ANSI sekvences pagaidu failā un kopēt ceļu
    .description = Kopēt ekrāna saturu kā ANSI vadības sekvences pagaidu failā un kopēt faila ceļu starpliktuvē.

command-write-screen-file-paste-vt = Kopēt ekrānu kā ANSI sekvences pagaidu failā un ielīmēt ceļu
    .description = Kopēt ekrāna saturu kā ANSI vadības sekvences pagaidu failā un ielīmēt faila ceļu.

command-write-screen-file-open-vt = Kopēt ekrānu kā ANSI sekvences pagaidu failā un atvērt
    .description = Kopēt ekrāna saturu kā ANSI vadības sekvences pagaidu failā un atvērt to.

command-write-selection-file-copy = Kopēt atlasi pagaidu failā un kopēt ceļu
    .description = Kopēt atlases saturu pagaidu failā un kopēt faila ceļu starpliktuvē.

command-write-selection-file-paste = Kopēt atlasi pagaidu failā un ielīmēt ceļu
    .description = Kopēt atlases saturu pagaidu failā un ielīmēt faila ceļu.

command-write-selection-file-open = Kopēt atlasi pagaidu failā un atvērt
    .description = Kopēt atlases saturu pagaidu failā un atvērt to.

command-write-selection-file-copy-html = Kopēt atlasi kā HTML pagaidu failā un kopēt ceļu
    .description = Kopēt atlases saturu kā HTML pagaidu failā un kopēt faila ceļu starpliktuvē.

command-write-selection-file-paste-html = Kopēt atlasi kā HTML pagaidu failā un ielīmēt ceļu
    .description = Kopēt atlases saturu kā HTML pagaidu failā un ielīmēt faila ceļu.

command-write-selection-file-open-html = Kopēt atlasi kā HTML pagaidu failā un atvērt
    .description = Kopēt atlases saturu kā HTML pagaidu failā un atvērt to.

command-write-selection-file-copy-vt = Kopēt atlasi kā ANSI sekvences pagaidu failā un kopēt ceļu
    .description = Kopēt atlases saturu kā ANSI vadības sekvences pagaidu failā un kopēt faila ceļu starpliktuvē.

command-write-selection-file-paste-vt = Kopēt atlasi kā ANSI sekvences pagaidu failā un ielīmēt ceļu
    .description = Kopēt atlases saturu kā ANSI vadības sekvences pagaidu failā un ielīmēt faila ceļu.

command-write-selection-file-open-vt = Kopēt atlasi kā ANSI sekvences pagaidu failā un atvērt
    .description = Kopēt atlases saturu kā ANSI vadības sekvences pagaidu failā un atvērt to.

command-new-window = Jauns logs
    .description = Atvērt jaunu logu.

command-new-tab = Jauna cilne
    .description = Atvērt jaunu cilni.

command-move-tab-left = Pārvietot cilni pa kreisi
    .description = Pārvietot pašreizējo cilni pa kreisi.

command-move-tab-right = Pārvietot cilni pa labi
    .description = Pārvietot pašreizējo cilni pa labi.

command-move-tab-to-new-window = Pārvietot cilni uz jaunu logu
    .description = Pārvietot pašreizējo cilni uz jaunu logu.

command-toggle-tab-overview = Parādīt vai paslēpt ciļņu pārskatu
    .description = Parādīt vai paslēpt ciļņu pārskatu.

command-prompt-surface-title = Mainīt termināļa virsrakstu…
    .description = Parādīt aicinājumu ievadīt jaunu virsrakstu pašreizējam terminālim.

command-prompt-tab-title = Mainīt cilnes virsrakstu…
    .description = Parādīt aicinājumu ievadīt jaunu virsrakstu pašreizējai cilnei.

command-prompt-window-title = Mainīt loga virsrakstu…

command-new-split-left = Sadalīt pa kreisi
    .description = Sadalīt termināli pa kreisi.

command-new-split-right = Sadalīt pa labi
    .description = Sadalīt termināli pa labi.

command-new-split-up = Sadalīt uz augšu
    .description = Sadalīt termināli augšup.

command-new-split-down = Sadalīt uz leju
    .description = Sadalīt termināli lejup.

command-goto-split-previous = Fokusēt iepriekšējo nodalījumu
    .description = Fokusēt iepriekšējo nodalījumu, ja tāds ir.

command-goto-split-next = Fokusēt nākamo nodalījumu
    .description = Fokusēt nākamo nodalījumu, ja tāds ir.

command-goto-split-left = Fokusēt nodalījumu pa kreisi
    .description = Fokusēt nodalījumu pa kreisi, ja tāds ir.

command-goto-split-right = Fokusēt nodalījumu pa labi
    .description = Fokusēt nodalījumu pa labi, ja tāds ir.

command-goto-split-up = Fokusēt augšējo nodalījumu
    .description = Fokusēt augšējo nodalījumu, ja tāds ir.

command-goto-split-down = Fokusēt apakšējo nodalījumu
    .description = Fokusēt apakšējo nodalījumu, ja tāds ir.

command-goto-window-previous = Fokusēt iepriekšējo logu
    .description = Fokusēt iepriekšējo logu, ja tāds ir.

command-goto-window-next = Fokusēt nākamo logu
    .description = Fokusēt nākamo logu, ja tāds ir.

command-toggle-split-zoom = Palielināt nodalījumu vai atjaunot tā izmēru
    .description = Palielināt pašreizējo nodalījumu vai atjaunot tā izmēru.

command-toggle-readonly = Ieslēgt vai izslēgt tikai lasīšanas režīmu
    .description = Ieslēgt vai izslēgt tikai lasīšanas režīmu pašreizējā terminālī.

command-equalize-splits = Izlīdzināt nodalījumu izmērus
    .description = Izlīdzināt visu nodalījumu izmērus.

command-reset-window-size = Atiestatīt loga izmēru
    .description = Atiestatīt loga izmēru uz noklusēto.

command-inspector-toggle = Parādīt vai paslēpt inspektoru
    .description = Parādīt vai paslēpt inspektoru.

command-show-gtk-inspector = Rādīt GTK inspektoru
    .description = Rādīt GTK inspektoru.

command-show-on-screen-keyboard = Rādīt ekrāna tastatūru
    .description = Rādīt ekrāna tastatūru, ja tā ir pieejama.

command-open-config-os-open = Atvērt konfigurāciju noklusējuma redaktorā
    .description = Atvērt konfigurācijas failu noklusējuma redaktorā.

command-open-config-new-window = Atvērt konfigurāciju jaunā termināļa logā
    .description = Atvērt konfigurācijas failu jaunā logā, izmantojot mainīgajā $EDITOR vai $VISUAL norādīto redaktoru.

command-reload-config = Pārlādēt konfigurāciju
    .description = Pārlādēt konfigurācijas failu.

command-set-window-theme-config = Pārslēgties uz konfigurācijā norādīto izskatu
    .description = Izmantot konfigurācijā norādīto lietotnes izskatu.

command-set-window-theme-system = Pārslēgties uz sistēmas izskatu
    .description = Šajā sesijā izmantot sistēmas noteikto lietotnes izskatu.

command-set-window-theme-light = Pārslēgties uz gaišo izskatu
    .description = Šajā sesijā izmantot lietotnes gaišo izskatu.

command-set-window-theme-dark = Pārslēgties uz tumšo izskatu
    .description = Šajā sesijā izmantot lietotnes tumšo izskatu.

command-close-surface = Aizvērt termināli
    .description = Aizvērt pašreizējo termināli.

command-close-tab-this = Aizvērt cilni
    .description = Aizvērt pašreizējo cilni.

command-close-tab-other = Aizvērt citas cilnes
    .description = Aizvērt visas cilnes šajā logā, izņemot pašreizējo.

command-close-tab-right = Aizvērt cilnes pa labi
    .description = Aizvērt visas cilnes pa labi no pašreizējās.

command-close-window = Aizvērt logu
    .description = Aizvērt pašreizējo logu.

command-close-all-windows = Aizvērt visus logus
    .description = Aizvērt visus logus.

command-toggle-maximize = Maksimizēt vai atjaunot logu
    .description = Maksimizēt pašreizējo logu vai atjaunot tā iepriekšējo izmēru.

command-toggle-fullscreen = Ieslēgt vai izslēgt pilnekrāna režīmu
    .description = Ieslēgt vai izslēgt pilnekrāna režīmu pašreizējam logam.

command-toggle-window-decorations = Parādīt vai paslēpt loga apdari
    .description = Parādīt vai paslēpt loga apdari.

command-toggle-window-float-on-top = Ieslēgt vai izslēgt rādīšanu virspusē
    .description = Ieslēgt vai izslēgt pašreizējā loga rādīšanu virs citiem logiem.

command-toggle-secure-input = Ieslēgt vai izslēgt drošo ievadi
    .description = Ieslēgt vai izslēgt drošās ievades režīmu.

command-toggle-mouse-reporting = Ieslēgt vai izslēgt peles notikumu nosūtīšanu
    .description = Ieslēgt vai izslēgt peles notikumu nosūtīšanu termināļa lietotnēm.

command-toggle-background-opacity = Ieslēgt vai izslēgt fona caurspīdīgumu
    .description = Ieslēgt vai izslēgt fona caurspīdīgumu logam, kas tika atvērts ar caurspīdīgu fonu.

command-check-for-updates = Pārbaudīt atjauninājumus
    .description = Pārbaudīt lietotnes atjauninājumus.

command-undo = Atsaukt
    .description = Atsaukt pēdējo darbību.

command-redo = Atkārtot
    .description = Atkārtot pēdējo atsaukto darbību.

command-quit = Iziet
    .description = Iziet no lietotnes.

command-text-ghost =
    .description = Ielaid mazu { -app-name } savā terminālī.
