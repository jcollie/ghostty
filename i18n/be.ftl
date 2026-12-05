### Belarusian translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Illia Krauchanka <illiakrauchanka@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Распрацоўшчыкі { -app-name }

global-keybind-unavailable = Глабальнае спалучэнне клавіш недаступна.
    .revoked = Спалучэнне клавіш адклікана сістэмай.
    .denied = Спалучэнне клавіш адхілена сістэмай.

export-io-events-dialog = Экспартаваць падзеі ўводу-вываду тэрмінала
    .accept = Экспартаваць
    .cancel = Скасаваць

config-editor-window-title = Рэдагаванне файла канфігурацыі { $path }

clipboard-confirm-dialog = Дазволіць доступ да буфера абмену
    .deny = Адхіліць
    .allow = Дазволіць
    .write-body = Праграма спрабуе запісаць у буфер абмену. Бягучы змест буфера абмену паказаны ніжэй.
    .read-body = Праграма спрабуе чытаць з буфера абмену. Бягучы змест буфера абмену паказаны ніжэй.
    .unsafe-paste-heading = Увага: магчыма небяспечная ўстаўка
    .unsafe-paste-body = Устаўка гэтага тэксту ў тэрмінал можа быць небяспечнай, бо падобна на тое, што некаторыя каманды могуць быць выкананы.
    .remember = Запомніць выбар для гэтага падзелу
    .remember-hint = Перазагрузіць канфігурацыю, каб паказаць гэты запыт зноў

close-confirm-dialog =
    { $target ->
        [app] Выйсці з { -app-name }?
        [tab] Закрыць укладку?
        [window] Закрыць акно?
       *[surface] Закрыць падзел?
    }
    .body =
        { $target ->
            [app] Усе сесіі тэрмінала будуць завершаны.
            [tab] Усе сесіі тэрмінала ў гэтай укладцы будуць завершаны.
            [window] Усе сесіі тэрмінала ў гэтым акне будуць завершаны.
           *[surface] Бягучы працэс у гэтым падзеле будзе завершаны.
        }
    .cancel = Скасаваць
    .close = Закрыць

command-palette =
    .placeholder = Выканаць каманду…

command-finished-notification =
    .finished = Каманда завершана
    .succeeded = Каманда выканана паспяхова
    .failed = Каманда завершылася з памылкай

child-exited-banner =
    .succeeded = Каманда выканана паспяхова
    .failed = Каманда завершылася з памылкай
    .close = Закрыць

config-errors-dialog = Канфігурацыйныя памылкі
    .body = Знойдзена адна або некалькі канфігурацыйных памылак. Прагледзьце памылкі ніжэй і альбо перазагрузіце канфігурацыю, альбо ігнаруйце гэтыя памылкі.
    .ignore = Ігнараваць
    .reload = Перазагрузіць канфігурацыю

debug-warning = ⚠️ Вы запускаеце адладачную зборку { -app-name }! Прадукцыйнасць будзе зніжана.

inspector-window = { -app-name }: інспектар тэрмінала

search-overlay =
    .placeholder = Знайсці…
    .previous = Папярэдняе супадзенне
    .next = Наступнае супадзенне
    .close = Закрыць

surface-error-page = Ой.
    .description = Не ўдалося атрымаць кантэкст OpenGL для адмалёўкі.

surface-read-only = Толькі для чытання
    .tooltip = Гэты тэрмінал знаходзіцца ў рэжыме толькі для чытання. Вы ўсё яшчэ можаце праглядаць, вылучаць і пракручваць змест, але ніякія падзеі ўводу не будуць адпраўлены ў запушчаную праграму.

surface-context-menu =
    .copy = Скапіяваць
    .paste = Уставіць
    .notify-on-next-command-finish = Апавясціць пры завяршэнні наступнай каманды
    .clear = Ачысціць
    .reset = Скінуць
    .split = Падзяліць
    .change-title = Змяніць назву…
    .split-up = Падзяліць уверх
    .split-down = Падзяліць уніз
    .split-left = Падзяліць улева
    .split-right = Падзяліць управа
    .close-split = Закрыць падзел
    .tab = Укладка
    .change-tab-title = Змяніць назву ўкладкі…
    .new-tab = Новая ўкладка
    .close-tab = Закрыць укладку
    .window = Акно
    .change-window-title = Змяніць назву акна…
    .new-window = Новае акно
    .close-window = Закрыць акно
    .config = Налады
    .open-config = Адкрыць канфігурацыю ў сістэмным рэдактары
    .open-config-new-window = Адкрыць канфігурацыю ў новым акне
    .reload-config = Перазагрузіць канфігурацыю

tab-color-dialog =
    .cancel = Скасаваць

title-dialog =
    { $target ->
        [tab] Змяніць назву ўкладкі
        [window] Змяніць назву акна
       *[surface] Змяніць назву тэрмінала
    }
    .body = Пакіньце пустым, каб аднавіць назву па змаўчанні.
    .cancel = Скасаваць
    .ok = ОК

window-header =
    .new-tab = Новая ўкладка
    .new-split = Новы падзел
    .view-open-tabs = Паглядзець адкрытыя ўкладкі
    .main-menu = Галоўнае меню

window-toast =
    .config-reloaded = Канфігурацыя перазагружана
    .copied = Скапіявана ў буфер абмену
    .cleared = Буфер абмену ачышчаны

window-split-menu =
    .split-up = Падзяліць уверх
    .split-down = Падзяліць уніз
    .split-left = Падзяліць улева
    .split-right = Падзяліць управа

window-main-menu =
    .copy = Скапіяваць
    .paste = Уставіць
    .change-window-title = Змяніць назву акна…
    .new-window = Новае акно
    .close-window = Закрыць акно
    .change-tab-title = Змяніць назву ўкладкі…
    .new-tab = Новая ўкладка
    .close-tab = Закрыць укладку
    .split = Падзяліць
    .change-title = Змяніць назву…
    .split-up = Падзяліць уверх
    .split-down = Падзяліць уніз
    .split-left = Падзяліць улева
    .split-right = Падзяліць управа
    .clear = Ачысціць
    .reset = Скінуць
    .command-palette = Палітра каманд
    .terminal-inspector = Інспектар тэрмінала
    .config = Налады
    .open-config = Адкрыць канфігурацыю ў сістэмным рэдактары
    .open-config-new-window = Адкрыць канфігурацыю ў новым акне
    .reload-config = Перазагрузіць канфігурацыю
    .about = Пра { -app-name }
    .quit = Выйсці

window-tab-menu =
    .change-tab-title = Змяніць назву ўкладкі…

command-reset = Скінуць тэрмінал
    .description = Скінуць тэрмінал да чыстага стану.

command-copy-to-clipboard-mixed = Скапіяваць у буфер абмену
    .description = Скапіяваць вылучаны тэкст у буфер абмену ў двух фарматах: звычайным і фарматаваным.

command-copy-to-clipboard-plain = Скапіяваць вылучэнне як просты тэкст у буфер абмену
    .description = Скапіяваць вылучаны тэкст як просты тэкст у буфер абмену.

command-copy-to-clipboard-vt = Скапіяваць вылучэнне як ANSI-паслядоўнасці ў буфер абмену
    .description = Скапіяваць вылучаны тэкст як кіруючыя паслядоўнасці ANSI ў буфер абмену.

command-copy-to-clipboard-html = Скапіяваць вылучэнне як HTML у буфер абмену
    .description = Скапіяваць вылучаны тэкст як HTML у буфер абмену.

command-copy-url-to-clipboard = Скапіяваць URL у буфер абмену
    .description = Скапіяваць URL пад курсорам у буфер абмену.

command-copy-title-to-clipboard = Скапіяваць назву тэрмінала ў буфер абмену
    .description = Скапіяваць назву тэрмінала ў буфер абмену. Калі назва тэрмінала не ўстаноўлена, дзеянне не мае эфекту.

command-paste-from-clipboard = Уставіць з буфера абмену
    .description = Уставіць змест асноўнага буфера абмену.

command-paste-from-selection = Уставіць з вылучэння
    .description = Уставіць змест буфера абмену вылучэння.

command-start-search = Пачаць пошук
    .description = Пачаць пошук, калі ён яшчэ не актыўны.

command-search-selection = Пошук па вылучэнні
    .description = Пачаць пошук па бягучым вылучаным тэксце.

command-end-search = Скончыць пошук
    .description = Скончыць бягучы пошук, калі ён ёсць, і схаваць элементы інтэрфейсу.

command-navigate-search-next = Наступны вынік пошуку
    .description = Перайсці да наступнага выніку пошуку, калі ён ёсць.

command-navigate-search-previous = Папярэдні вынік пошуку
    .description = Перайсці да папярэдняга выніку пошуку, калі ён ёсць.

command-increase-font-size = Павялічыць памер шрыфту
    .description = Павялічыць памер шрыфту на 1 пункт.

command-decrease-font-size = Паменшыць памер шрыфту
    .description = Паменшыць памер шрыфту на 1 пункт.

command-reset-font-size = Скінуць памер шрыфту
    .description = Скінуць памер шрыфту да прадвызначанага.

command-clear-screen = Ачысціць экран
    .description = Ачысціць экран і гісторыю пракруткі.

command-select-all = Вылучыць усё
    .description = Вылучыць увесь тэкст на экране.

command-scroll-to-top = Пракруціць да пачатку
    .description = Пракруціць да пачатку экрана.

command-scroll-to-bottom = Пракруціць да канца
    .description = Пракруціць да канца экрана.

command-scroll-to-selection = Пракруціць да вылучэння
    .description = Пракруціць да вылучанага тэксту.

command-scroll-page-up = Пракруціць старонку ўверх
    .description = Пракруціць экран уверх на адну старонку.

command-scroll-page-down = Пракруціць старонку ўніз
    .description = Пракруціць экран уніз на адну старонку.

command-write-screen-file-copy = Скапіяваць экран у часовы файл і скапіяваць шлях
    .description = Скапіяваць змест экрана ў часовы файл і скапіяваць шлях у буфер абмену.

command-write-screen-file-paste = Скапіяваць экран у часовы файл і ўставіць шлях
    .description = Скапіяваць змест экрана ў часовы файл і ўставіць шлях да яго.

command-write-screen-file-open = Скапіяваць экран у часовы файл і адкрыць
    .description = Скапіяваць змест экрана ў часовы файл і адкрыць яго.

command-write-screen-file-copy-html = Скапіяваць экран як HTML у часовы файл і скапіяваць шлях
    .description = Скапіяваць змест экрана як HTML у часовы файл і скапіяваць шлях у буфер абмену.

command-write-screen-file-paste-html = Скапіяваць экран як HTML у часовы файл і ўставіць шлях
    .description = Скапіяваць змест экрана як HTML у часовы файл і ўставіць шлях да яго.

command-write-screen-file-open-html = Скапіяваць экран як HTML у часовы файл і адкрыць
    .description = Скапіяваць змест экрана як HTML у часовы файл і адкрыць яго.

command-write-screen-file-copy-vt = Скапіяваць экран як ANSI-паслядоўнасці ў часовы файл і скапіяваць шлях
    .description = Скапіяваць змест экрана як кіруючыя паслядоўнасці ANSI ў часовы файл і скапіяваць шлях у буфер абмену.

command-write-screen-file-paste-vt = Скапіяваць экран як ANSI-паслядоўнасці ў часовы файл і ўставіць шлях
    .description = Скапіяваць змест экрана як кіруючыя паслядоўнасці ANSI ў часовы файл і ўставіць шлях да яго.

command-write-screen-file-open-vt = Скапіяваць экран як ANSI-паслядоўнасці ў часовы файл і адкрыць
    .description = Скапіяваць змест экрана як кіруючыя паслядоўнасці ANSI ў часовы файл і адкрыць яго.

command-write-selection-file-copy = Скапіяваць вылучэнне ў часовы файл і скапіяваць шлях
    .description = Скапіяваць змест вылучэння ў часовы файл і скапіяваць шлях у буфер абмену.

command-write-selection-file-paste = Скапіяваць вылучэнне ў часовы файл і ўставіць шлях
    .description = Скапіяваць змест вылучэння ў часовы файл і ўставіць шлях да яго.

command-write-selection-file-open = Скапіяваць вылучэнне ў часовы файл і адкрыць
    .description = Скапіяваць змест вылучэння ў часовы файл і адкрыць яго.

command-write-selection-file-copy-html = Скапіяваць вылучэнне як HTML у часовы файл і скапіяваць шлях
    .description = Скапіяваць змест вылучэння як HTML у часовы файл і скапіяваць шлях у буфер абмену.

command-write-selection-file-paste-html = Скапіяваць вылучэнне як HTML у часовы файл і ўставіць шлях
    .description = Скапіяваць змест вылучэння як HTML у часовы файл і ўставіць шлях да яго.

command-write-selection-file-open-html = Скапіяваць вылучэнне як HTML у часовы файл і адкрыць
    .description = Скапіяваць змест вылучэння як HTML у часовы файл і адкрыць яго.

command-write-selection-file-copy-vt = Скапіяваць вылучэнне як ANSI-паслядоўнасці ў часовы файл і скапіяваць шлях
    .description = Скапіяваць змест вылучэння як кіруючыя паслядоўнасці ANSI ў часовы файл і скапіяваць шлях у буфер абмену.

command-write-selection-file-paste-vt = Скапіяваць вылучэнне як ANSI-паслядоўнасці ў часовы файл і ўставіць шлях
    .description = Скапіяваць змест вылучэння як кіруючыя паслядоўнасці ANSI ў часовы файл і ўставіць шлях да яго.

command-write-selection-file-open-vt = Скапіяваць вылучэнне як ANSI-паслядоўнасці ў часовы файл і адкрыць
    .description = Скапіяваць змест вылучэння як кіруючыя паслядоўнасці ANSI ў часовы файл і адкрыць яго.

command-new-window = Новае акно
    .description = Адкрыць новае акно.

command-new-tab = Новая ўкладка
    .description = Адкрыць новую ўкладку.

command-move-tab-left = Перамясціць укладку ўлева
    .description = Перамясціць бягучую ўкладку ўлева.

command-move-tab-right = Перамясціць укладку ўправа
    .description = Перамясціць бягучую ўкладку ўправа.

command-move-tab-to-new-window = Перамясціць укладку ў новае акно
    .description = Перамясціць бягучую ўкладку ў новае акно.

command-toggle-tab-overview = Пераключыць агляд укладак
    .description = Пераключыць агляд укладак.

command-prompt-surface-title = Змяніць назву тэрмінала…
    .description = Запытаць новую назву для бягучага тэрмінала.

command-prompt-tab-title = Змяніць назву ўкладкі…
    .description = Запытаць новую назву для бягучай укладкі.

command-prompt-window-title = Змяніць назву акна…

command-new-split-left = Падзяліць улева
    .description = Падзяліць тэрмінал улева.

command-new-split-right = Падзяліць управа
    .description = Падзяліць тэрмінал управа.

command-new-split-up = Падзяліць уверх
    .description = Падзяліць тэрмінал уверх.

command-new-split-down = Падзяліць уніз
    .description = Падзяліць тэрмінал уніз.

command-goto-split-previous = Фокус падзела: папярэдні
    .description = Перавесці фокус на папярэдні падзел, калі ён ёсць.

command-goto-split-next = Фокус падзела: наступны
    .description = Перавесці фокус на наступны падзел, калі ён ёсць.

command-goto-split-left = Фокус падзела: злева
    .description = Перавесці фокус на падзел злева, калі ён існуе.

command-goto-split-right = Фокус падзела: справа
    .description = Перавесці фокус на падзел справа, калі ён існуе.

command-goto-split-up = Фокус падзела: уверх
    .description = Перавесці фокус на падзел зверху, калі ён існуе.

command-goto-split-down = Фокус падзела: уніз
    .description = Перавесці фокус на падзел знізу, калі ён існуе.

command-goto-window-previous = Фокус акна: папярэдняе
    .description = Перавесці фокус на папярэдняе акно, калі яно ёсць.

command-goto-window-next = Фокус акна: наступнае
    .description = Перавесці фокус на наступнае акно, калі яно ёсць.

command-toggle-split-zoom = Пераключыць маштабаванне падзела
    .description = Пераключыць маштабаванне бягучага падзела.

command-toggle-readonly = Пераключыць рэжым толькі для чытання
    .description = Пераключыць рэжым толькі для чытання бягучага тэрмінала.

command-equalize-splits = Выраўнаваць падзелы
    .description = Выраўнаваць памер усіх падзелаў.

command-reset-window-size = Скінуць памер акна
    .description = Скінуць памер акна да прадвызначанага.

command-inspector-toggle = Пераключыць інспектар
    .description = Пераключыць інспектар.

command-show-gtk-inspector = Паказаць інспектар GTK
    .description = Паказаць інспектар GTK.

command-show-on-screen-keyboard = Паказаць экранную клавіятуру
    .description = Паказаць экранную клавіятуру, калі яна ёсць.

command-open-config-os-open = Адкрыць канфігурацыю ў сістэмным рэдактары
    .description = Адкрыць файл канфігурацыі ў прадвызначаным рэдактары сістэмы.

command-open-config-new-window = Адкрыць канфігурацыю ў новым акне тэрмінала
    .description = Адкрыць файл канфігурацыі ў новым акне з дапамогай $EDITOR або $VISUAL.

command-reload-config = Перазагрузіць канфігурацыю
    .description = Перазагрузіць файл канфігурацыі.

command-close-surface = Закрыць тэрмінал
    .description = Закрыць бягучы тэрмінал.

command-close-tab-this = Закрыць укладку
    .description = Закрыць бягучую ўкладку.

command-close-tab-other = Закрыць іншыя ўкладкі
    .description = Закрыць усе ўкладкі ў гэтым акне, акрамя бягучай.

command-close-tab-right = Закрыць укладкі справа
    .description = Закрыць усе ўкладкі справа ад бягучай.

command-close-window = Закрыць акно
    .description = Закрыць бягучае акно.

command-close-all-windows = Закрыць усе акны
    .description = Закрыць усе акны.

command-toggle-maximize = Пераключыць разгорнуты стан
    .description = Пераключыць разгорнуты стан бягучага акна.

command-toggle-fullscreen = Пераключыць поўнаэкранны рэжым
    .description = Пераключыць поўнаэкранны рэжым бягучага акна.

command-toggle-window-decorations = Пераключыць аздабленне акна
    .description = Пераключыць аздабленне акна.

command-toggle-window-float-on-top = Пераключыць рэжым «заўсёды зверху»
    .description = Пераключыць рэжым «заўсёды зверху» бягучага акна.

command-toggle-secure-input = Пераключыць бяспечны ўвод
    .description = Пераключыць бяспечны ўвод.

command-toggle-mouse-reporting = Пераключыць перадачу падзей мышы
    .description = Пераключыць, ці перадаюцца падзеі мышы праграмам тэрмінала.

command-toggle-background-opacity = Пераключыць непразрыстасць фону
    .description = Пераключыць непразрыстасць фону акна, якое было запушчана празрыстым.

command-check-for-updates = Праверыць абнаўленні
    .description = Праверыць наяўнасць абнаўленняў праграмы.

command-undo = Адмяніць
    .description = Адмяніць апошняе дзеянне.

command-redo = Аднавіць
    .description = Аднавіць апошняе адмененае дзеянне.

command-quit = Выйсці
    .description = Выйсці з праграмы.

command-text-ghost =
    .description = Дадаць трохі { -app-name } ў свой тэрмінал.
