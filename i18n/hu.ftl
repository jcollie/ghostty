### Hungarian translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Balázs Szücs <bszucs1209@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } fejlesztők

global-keybind-unavailable = A globális billentyűparancs nem áll rendelkezésre
    .revoked = A billentyűparancsot a rendszer visszavonta.
    .denied = A billentyűparancsot a rendszer megtagadta.

export-io-events-dialog = Terminál I/O események exportálása
    .accept = Exportálás
    .cancel = Mégse

config-editor-window-title = Konfigurációs fájl szerkesztése { $path }

clipboard-confirm-dialog = Vágólap-hozzáférés engedélyezése
    .deny = Elutasítás
    .allow = Engedélyezés
    .write-body = Egy alkalmazás megpróbál írni a vágólapra. A vágólap jelenlegi tartalma lent látható.
    .read-body = Egy alkalmazás megpróbál olvasni a vágólapról. A vágólap jelenlegi tartalma lent látható.
    .unsafe-paste-heading = Figyelem: potenciálisan veszélyes beillesztés
    .unsafe-paste-body = Ennek a szövegnek a terminálba való beillesztése veszélyes lehet, mivel néhány parancs végrehajtásra kerülhet.
    .remember = Választás megjegyzése erre a felosztásra
    .remember-hint = Konfiguráció frissítése a kérdés újbóli megjelenítéséhez

close-confirm-dialog =
    { $target ->
        [app] Kilép a { -app-name }-ból?
        [tab] Fül bezárása?
        [window] Ablak bezárása?
       *[surface] Felosztás bezárása?
    }
    .body =
        { $target ->
            [app] Minden terminál munkamenet lezárul.
            [tab] Ezen a fülön minden terminál munkamenet lezárul.
            [window] Ebben az ablakban minden terminál munkamenet lezárul.
           *[surface] Ebben a felosztásban a jelenleg futó folyamat lezárul.
        }
    .cancel = Mégse
    .close = Bezárás

command-palette =
    .placeholder = Parancs végrehajtása…

command-finished-notification =
    .finished = Parancs befejeződött
    .succeeded = Parancs sikeres
    .failed = Parancs sikertelen

child-exited-banner =
    .succeeded = Parancs sikeres
    .failed = Parancs sikertelen
    .close = Bezárás

config-errors-dialog = Konfigurációs hibák
    .body = Egy vagy több konfigurációs hiba található. Kérjük, ellenőrizze az alábbi hibákat, és frissítse a konfigurációt, vagy hagyja figyelmen kívül ezeket a hibákat.
    .ignore = Figyelmen kívül hagyás
    .reload = Konfiguráció frissítése

debug-warning = ⚠️ A { -app-name } hibakereső verzióját futtatja! A teljesítmény csökkenni fog.

inspector-window = { -app-name }: Terminálvizsgáló

search-overlay =
    .placeholder = Keresés…
    .previous = Előző találat
    .next = Következő találat
    .close = Bezárás

surface-error-page = Jaj, ne.
    .description = Nem sikerült OpenGL-környezetet létrehozni a megjelenítéshez.

surface-read-only = Csak olvasható
    .tooltip = Ez a terminál csak olvasható módban van. A tartalmat továbbra is megtekintheti, kijelölheti és görgetheti, de nem küld bemeneti eseményeket a futó alkalmazásnak.

surface-context-menu =
    .copy = Másolás
    .paste = Beillesztés
    .notify-on-next-command-finish = Értesítés a következő parancs befejezésekor
    .clear = Törlés
    .reset = Visszaállítás
    .split = Felosztás
    .change-title = Cím módosítása…
    .split-up = Felosztás felfelé
    .split-down = Felosztás lefelé
    .split-left = Felosztás balra
    .split-right = Felosztás jobbra
    .close-split = Felosztás bezárása
    .tab = Fül
    .change-tab-title = Fül címének módosítása…
    .new-tab = Új fül
    .close-tab = Fül bezárása
    .window = Ablak
    .change-window-title = Ablak címének módosítása…
    .new-window = Új ablak
    .close-window = Ablak bezárása
    .config = Konfiguráció
    .open-config = Konfiguráció megnyitása az operációs rendszer szerkesztőjében
    .open-config-new-window = Konfiguráció megnyitása új ablakban
    .reload-config = Konfiguráció frissítése

tab-color-dialog =
    .cancel = Mégse

title-dialog =
    { $target ->
        [tab] Fül címének módosítása
        [window] Ablak címének módosítása
       *[surface] Terminál címének módosítása
    }
    .body = Hagyja üresen az alapértelmezett cím visszaállításához.
    .cancel = Mégse
    .ok = Rendben

window-header =
    .new-tab = Új fül
    .new-split = Új felosztás
    .view-open-tabs = Megnyitott fülek megtekintése
    .main-menu = Főmenü

window-toast =
    .config-reloaded = Konfiguráció frissítve
    .copied = Vágólapra másolva
    .cleared = Vágólap törölve

window-split-menu =
    .split-up = Felosztás felfelé
    .split-down = Felosztás lefelé
    .split-left = Felosztás balra
    .split-right = Felosztás jobbra

window-main-menu =
    .copy = Másolás
    .paste = Beillesztés
    .change-window-title = Ablak címének módosítása…
    .new-window = Új ablak
    .close-window = Ablak bezárása
    .change-tab-title = Fül címének módosítása…
    .new-tab = Új fül
    .close-tab = Fül bezárása
    .split = Felosztás
    .change-title = Cím módosítása…
    .split-up = Felosztás felfelé
    .split-down = Felosztás lefelé
    .split-left = Felosztás balra
    .split-right = Felosztás jobbra
    .clear = Törlés
    .reset = Visszaállítás
    .command-palette = Parancspaletta
    .terminal-inspector = Terminálvizsgáló
    .config = Konfiguráció
    .open-config = Konfiguráció megnyitása az operációs rendszer szerkesztőjében
    .open-config-new-window = Konfiguráció megnyitása új ablakban
    .reload-config = Konfiguráció frissítése
    .about = A { -app-name } névjegye
    .quit = Kilépés

window-tab-menu =
    .change-tab-title = Fül címének módosítása…

command-reset = Terminál visszaállítása
    .description = A terminál visszaállítása tiszta állapotba.

command-copy-to-clipboard-mixed = Másolás vágólapra
    .description = A kijelölt szöveg vágólapra másolása egyszerű és formázott formátumban is.

command-copy-to-clipboard-plain = Kijelölés másolása egyszerű szövegként vágólapra
    .description = A kijelölt szöveg egyszerű szövegként vágólapra másolása.

command-copy-to-clipboard-vt = Kijelölés másolása ANSI szekvenciákként vágólapra
    .description = A kijelölt szöveg ANSI escape szekvenciákként vágólapra másolása.

command-copy-to-clipboard-html = Kijelölés másolása HTML-ként vágólapra
    .description = A kijelölt szöveg HTML-ként vágólapra másolása.

command-copy-url-to-clipboard = URL másolása vágólapra
    .description = A kurzor alatti URL vágólapra másolása.

command-copy-title-to-clipboard = Terminál címének másolása vágólapra
    .description = A terminál címének vágólapra másolása. Ha a terminál címe nincs beállítva, ennek nincs hatása.

command-paste-from-clipboard = Beillesztés vágólapról
    .description = A fő vágólap tartalmának beillesztése.

command-paste-from-selection = Beillesztés kijelölésből
    .description = A kijelölési vágólap tartalmának beillesztése.

command-start-search = Keresés indítása
    .description = Keresés indítása, ha még nincs aktív keresés.

command-search-selection = Kijelölés keresése
    .description = Keresés indítása a jelenlegi szövegkijelölésre.

command-end-search = Keresés befejezése
    .description = A jelenlegi keresés befejezése, ha van, és a GUI elemek elrejtése.

command-navigate-search-next = Következő keresési találat
    .description = Ugrás a következő keresési találatra, ha van.

command-navigate-search-previous = Előző keresési találat
    .description = Ugrás az előző keresési találatra, ha van.

command-increase-font-size = Betűméret növelése
    .description = A betűméret növelése 1 ponttal.

command-decrease-font-size = Betűméret csökkentése
    .description = A betűméret csökkentése 1 ponttal.

command-reset-font-size = Betűméret visszaállítása
    .description = A betűméret visszaállítása az alapértelmezettre.

command-clear-screen = Képernyő törlése
    .description = A képernyő és a visszagörgethető előzmények törlése.

command-select-all = Összes kijelölése
    .description = A képernyőn lévő összes szöveg kijelölése.

command-scroll-to-top = Görgetés a tetejére
    .description = Görgetés a képernyő tetejére.

command-scroll-to-bottom = Görgetés az aljára
    .description = Görgetés a képernyő aljára.

command-scroll-to-selection = Görgetés a kijelöléshez
    .description = Görgetés a kijelölt szöveghez.

command-scroll-page-up = Görgetés egy oldalt felfelé
    .description = A képernyő görgetése felfelé egy oldallal.

command-scroll-page-down = Görgetés egy oldalt lefelé
    .description = A képernyő görgetése lefelé egy oldallal.

command-write-screen-file-copy = Képernyő másolása ideiglenes fájlba és útvonal másolása
    .description = A képernyő tartalmának másolása egy ideiglenes fájlba, és az útvonal vágólapra másolása.

command-write-screen-file-paste = Képernyő másolása ideiglenes fájlba és útvonal beillesztése
    .description = A képernyő tartalmának másolása egy ideiglenes fájlba, és a fájl útvonalának beillesztése.

command-write-screen-file-open = Képernyő másolása ideiglenes fájlba és megnyitás
    .description = A képernyő tartalmának másolása egy ideiglenes fájlba, és megnyitása.

command-write-screen-file-copy-html = Képernyő másolása HTML-ként ideiglenes fájlba és útvonal másolása
    .description = A képernyő tartalmának HTML-ként másolása egy ideiglenes fájlba, és az útvonal vágólapra másolása.

command-write-screen-file-paste-html = Képernyő másolása HTML-ként ideiglenes fájlba és útvonal beillesztése
    .description = A képernyő tartalmának HTML-ként másolása egy ideiglenes fájlba, és a fájl útvonalának beillesztése.

command-write-screen-file-open-html = Képernyő másolása HTML-ként ideiglenes fájlba és megnyitás
    .description = A képernyő tartalmának HTML-ként másolása egy ideiglenes fájlba, és megnyitása.

command-write-screen-file-copy-vt = Képernyő másolása ANSI szekvenciákként ideiglenes fájlba és útvonal másolása
    .description = A képernyő tartalmának ANSI escape szekvenciákként másolása egy ideiglenes fájlba, és az útvonal vágólapra másolása.

command-write-screen-file-paste-vt = Képernyő másolása ANSI szekvenciákként ideiglenes fájlba és útvonal beillesztése
    .description = A képernyő tartalmának ANSI escape szekvenciákként másolása egy ideiglenes fájlba, és a fájl útvonalának beillesztése.

command-write-screen-file-open-vt = Képernyő másolása ANSI szekvenciákként ideiglenes fájlba és megnyitás
    .description = A képernyő tartalmának ANSI escape szekvenciákként másolása egy ideiglenes fájlba, és megnyitása.

command-write-selection-file-copy = Kijelölés másolása ideiglenes fájlba és útvonal másolása
    .description = A kijelölés tartalmának másolása egy ideiglenes fájlba, és az útvonal vágólapra másolása.

command-write-selection-file-paste = Kijelölés másolása ideiglenes fájlba és útvonal beillesztése
    .description = A kijelölés tartalmának másolása egy ideiglenes fájlba, és a fájl útvonalának beillesztése.

command-write-selection-file-open = Kijelölés másolása ideiglenes fájlba és megnyitás
    .description = A kijelölés tartalmának másolása egy ideiglenes fájlba, és megnyitása.

command-write-selection-file-copy-html = Kijelölés másolása HTML-ként ideiglenes fájlba és útvonal másolása
    .description = A kijelölés tartalmának HTML-ként másolása egy ideiglenes fájlba, és az útvonal vágólapra másolása.

command-write-selection-file-paste-html = Kijelölés másolása HTML-ként ideiglenes fájlba és útvonal beillesztése
    .description = A kijelölés tartalmának HTML-ként másolása egy ideiglenes fájlba, és a fájl útvonalának beillesztése.

command-write-selection-file-open-html = Kijelölés másolása HTML-ként ideiglenes fájlba és megnyitás
    .description = A kijelölés tartalmának HTML-ként másolása egy ideiglenes fájlba, és megnyitása.

command-write-selection-file-copy-vt = Kijelölés másolása ANSI szekvenciákként ideiglenes fájlba és útvonal másolása
    .description = A kijelölés tartalmának ANSI escape szekvenciákként másolása egy ideiglenes fájlba, és az útvonal vágólapra másolása.

command-write-selection-file-paste-vt = Kijelölés másolása ANSI szekvenciákként ideiglenes fájlba és útvonal beillesztése
    .description = A kijelölés tartalmának ANSI escape szekvenciákként másolása egy ideiglenes fájlba, és a fájl útvonalának beillesztése.

command-write-selection-file-open-vt = Kijelölés másolása ANSI szekvenciákként ideiglenes fájlba és megnyitás
    .description = A kijelölés tartalmának ANSI escape szekvenciákként másolása egy ideiglenes fájlba, és megnyitása.

command-new-window = Új ablak
    .description = Új ablak megnyitása.

command-new-tab = Új fül
    .description = Új fül megnyitása.

command-move-tab-left = Fül mozgatása balra
    .description = A jelenlegi fül balra mozgatása.

command-move-tab-right = Fül mozgatása jobbra
    .description = A jelenlegi fül jobbra mozgatása.

command-move-tab-to-new-window = Fül mozgatása új ablakba
    .description = A jelenlegi fül mozgatása egy új ablakba.

command-toggle-tab-overview = Fülnézet váltása
    .description = A fülnézet váltása.

command-prompt-surface-title = Terminál címének módosítása…
    .description = Új cím megadásának kérése a jelenlegi terminálhoz.

command-prompt-tab-title = Fül címének módosítása…
    .description = Új cím megadásának kérése a jelenlegi fülhöz.

command-prompt-window-title = Ablak címének módosítása…

command-new-split-left = Felosztás balra
    .description = A terminál felosztása balra.

command-new-split-right = Felosztás jobbra
    .description = A terminál felosztása jobbra.

command-new-split-up = Felosztás felfelé
    .description = A terminál felosztása felfelé.

command-new-split-down = Felosztás lefelé
    .description = A terminál felosztása lefelé.

command-goto-split-previous = Fókusz a felosztásra: előző
    .description = Fókusz az előző felosztásra, ha van.

command-goto-split-next = Fókusz a felosztásra: következő
    .description = Fókusz a következő felosztásra, ha van.

command-goto-split-left = Fókusz a felosztásra: bal
    .description = Fókusz a bal oldali felosztásra, ha létezik.

command-goto-split-right = Fókusz a felosztásra: jobb
    .description = Fókusz a jobb oldali felosztásra, ha létezik.

command-goto-split-up = Fókusz a felosztásra: fel
    .description = Fókusz a fölötte lévő felosztásra, ha létezik.

command-goto-split-down = Fókusz a felosztásra: le
    .description = Fókusz az alatta lévő felosztásra, ha létezik.

command-goto-window-previous = Fókusz az ablakra: előző
    .description = Fókusz az előző ablakra, ha van.

command-goto-window-next = Fókusz az ablakra: következő
    .description = Fókusz a következő ablakra, ha van.

command-toggle-split-zoom = Felosztás nagyításának váltása
    .description = A jelenlegi felosztás nagyítási állapotának váltása.

command-toggle-readonly = Csak olvasható mód váltása
    .description = A csak olvasható mód váltása a jelenlegi felületen.

command-equalize-splits = Felosztások egyenlítése
    .description = Az összes felosztás méretének egyenlítése.

command-reset-window-size = Ablakméret visszaállítása
    .description = Az ablakméret visszaállítása az alapértelmezettre.

command-inspector-toggle = Vizsgáló váltása
    .description = A vizsgáló váltása.

command-show-gtk-inspector = GTK-vizsgáló megjelenítése
    .description = A GTK-vizsgáló megjelenítése.

command-show-on-screen-keyboard = Képernyő-billentyűzet megjelenítése
    .description = A képernyő-billentyűzet megjelenítése, ha elérhető.

command-open-config-os-open = Konfiguráció megnyitása az operációs rendszer szerkesztőjével
    .description = A konfigurációs fájl megnyitása az operációs rendszer alapértelmezett szerkesztőjével.

command-open-config-new-window = Konfiguráció megnyitása új terminálablakban
    .description = A konfigurációs fájl megnyitása egy új ablakban a $EDITOR vagy $VISUAL használatával.

command-reload-config = Konfiguráció frissítése
    .description = A konfigurációs fájl frissítése.

command-close-surface = Terminál bezárása
    .description = A jelenlegi terminál bezárása.

command-close-tab-this = Fül bezárása
    .description = A jelenlegi fül bezárása.

command-close-tab-other = Egyéb fülek bezárása
    .description = Az ebben az ablakban lévő összes fül bezárása a jelenlegi kivételével.

command-close-tab-right = Jobb oldali fülek bezárása
    .description = A jelenlegi fültől jobbra lévő összes fül bezárása.

command-close-window = Ablak bezárása
    .description = A jelenlegi ablak bezárása.

command-close-all-windows = Összes ablak bezárása
    .description = Az összes ablak bezárása.

command-toggle-maximize = Maximalizálás váltása
    .description = A jelenlegi ablak maximalizált állapotának váltása.

command-toggle-fullscreen = Teljes képernyő váltása
    .description = A jelenlegi ablak teljes képernyős állapotának váltása.

command-toggle-window-decorations = Ablakdíszítések váltása
    .description = Az ablakdíszítések váltása.

command-toggle-window-float-on-top = Mindig felül váltása
    .description = A jelenlegi ablak mindig felül állapotának váltása.

command-toggle-secure-input = Biztonságos beviteli mód váltása
    .description = A biztonságos beviteli mód váltása.

command-toggle-mouse-reporting = Egérjelentés váltása
    .description = Annak váltása, hogy az egéresemények eljutnak-e a terminálalkalmazásokhoz.

command-toggle-background-opacity = Háttér átlátszóságának váltása
    .description = A háttér átlátszóságának váltása egy átlátszóként indított ablaknál.

command-check-for-updates = Frissítések keresése
    .description = Az alkalmazás frissítéseinek keresése.

command-undo = Visszavonás
    .description = Az utolsó művelet visszavonása.

command-redo = Ismétlés
    .description = Az utolsó visszavont művelet ismétlése.

command-quit = Kilépés
    .description = Az alkalmazásból kilépés.

command-text-ghost =
    .description = Egy kis { -app-name } a terminálban.
