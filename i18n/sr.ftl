### Language SR translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Марко Костић <marko.m.kostic@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Програмери { -app-name }-ја

global-keybind-unavailable = Глобална пречица није доступна
    .revoked = Систем је опозвао пречицу.
    .denied = Систем је одбио пречицу.

export-io-events-dialog = Извези догађаје улаза/излаза терминала
    .accept = Извези
    .cancel = Откажи

config-editor-window-title = Уређивање датотеке са подешавањима { $path }

clipboard-confirm-dialog = Одобри приступ остави
    .deny = Одбиј
    .allow = Дозволи
    .write-body = Програм покушава да пише у оставу. Тренутни садржај оставе је приказан испод.
    .read-body = Програм покушава да чита из оставе. Тренутни садржај оставе је приказан испод.
    .unsafe-paste-heading = Упозорење: потенцијално небезбедно убацивање
    .unsafe-paste-body = Убацивање овог текста у терминал може бити опасно јер изгледа као да се неке наредбе могу извршити.
    .remember = Запамти избор за ову разделу
    .remember-hint = Поново учитај подешавања да би се овај упит поново приказао

close-confirm-dialog =
    { $target ->
        [app] Изаћи из { -app-name }-ја?
        [tab] Да затворим језичак?
        [window] Да затворим прозор?
       *[surface] Затворити разделу?
    }
    .body =
        { $target ->
            [app] Све сесије терминала биће прекинуте.
            [tab] Све сесије терминала у овом језичку биће прекинуте.
            [window] Све сесије терминала у овом прозору биће прекинуте.
           *[surface] Тренутно покренут процес у овој раздели биће прекинут.
        }
    .cancel = Откажи
    .close = Затвори

command-palette =
    .placeholder = Изврши наредбу…

command-finished-notification =
    .finished = Наредба је завршена
    .succeeded = Наредба је успешно извршена
    .failed = Наредба није успела

child-exited-banner =
    .succeeded = Наредба је успешно извршена
    .failed = Наредба није успела
    .close = Затвори

config-errors-dialog = Грешке у подешавањима
    .body = Пронађена је једна или више грешака у подешавањима. Прегледај грешке испод, и поново учитај своја подешавања или занемари ове грешке.
    .ignore = Занемари
    .reload = Поново учитај подешавања

debug-warning = ⚠️ Покрећеш издање { -app-name }-ја за отклањање грешака! Перформансе биће смањене.

inspector-window = { -app-name }: инспектор терминала

search-overlay =
    .placeholder = Нађи…
    .previous = Претходно поклапање
    .next = Следеће поклапање
    .close = Затвори

surface-error-page = О, не.
    .description = Није било могуће обезбедити OpenGL контекст за исцртавање.

surface-read-only = Само за читање
    .tooltip = Овај терминал је у режиму само за читање. И даље можеш прегледати, бирати и помицати садржај, али догађаји уноса неће бити послати покренутом програму.

surface-context-menu =
    .copy = Копирај
    .paste = Убаци
    .notify-on-next-command-finish = Обавести када се следећа наредба заврши
    .clear = Очисти
    .reset = Врати
    .split = Раздели
    .change-title = Промени наслов…
    .split-up = Раздели нагоре
    .split-down = Раздели доле
    .split-left = Раздели улево
    .split-right = Раздели удесно
    .close-split = Затвори разделу
    .tab = Језичак
    .change-tab-title = Промени наслов језичка…
    .new-tab = Нови језичак
    .close-tab = Затвори језичак
    .window = Прозор
    .change-window-title = Промени наслов прозора…
    .new-window = Нови прозор
    .close-window = Затвори прозор
    .config = Подешавања
    .open-config = Отвори подешавања у уређивачу ОС-а
    .open-config-new-window = Отвори подешавања у новом прозору
    .reload-config = Поново учитај подешавања

tab-color-dialog =
    .cancel = Откажи

title-dialog =
    { $target ->
        [tab] Промени наслов језичка
        [window] Промени наслов прозора
       *[surface] Промени наслов терминала
    }
    .body = Остави празно да вратиш подразумевани наслов.
    .cancel = Откажи
    .ok = У реду

window-header =
    .new-tab = Нови језичак
    .new-split = Нова раздела
    .view-open-tabs = Прикажи отворене језичке
    .main-menu = Главни мени

window-toast =
    .config-reloaded = Поново учитана подешавања
    .copied = Копирано у оставу
    .cleared = Остава очишћена

window-split-menu =
    .split-up = Раздели нагоре
    .split-down = Раздели доле
    .split-left = Раздели улево
    .split-right = Раздели удесно

window-main-menu =
    .copy = Копирај
    .paste = Убаци
    .change-window-title = Промени наслов прозора…
    .new-window = Нови прозор
    .close-window = Затвори прозор
    .change-tab-title = Промени наслов језичка…
    .new-tab = Нови језичак
    .close-tab = Затвори језичак
    .split = Раздели
    .change-title = Промени наслов…
    .split-up = Раздели нагоре
    .split-down = Раздели доле
    .split-left = Раздели улево
    .split-right = Раздели удесно
    .clear = Очисти
    .reset = Врати
    .command-palette = Палета наредби
    .terminal-inspector = Инспектор терминала
    .config = Подешавања
    .open-config = Отвори подешавања у уређивачу ОС-а
    .open-config-new-window = Отвори подешавања у новом прозору
    .reload-config = Поново учитај подешавања
    .about = О програму { -app-name }
    .quit = Изађи

window-tab-menu =
    .change-tab-title = Промени наслов језичка…

command-reset = Поврати терминал
    .description = Врати терминал у чисто стање.

command-copy-to-clipboard-mixed = Копирај у оставу
    .description = Копирај изабрани текст у оставу у обичном и обликованом формату.

command-copy-to-clipboard-plain = Копирај изабрано као обичан текст у оставу
    .description = Копирај изабрани текст као обичан текст у оставу.

command-copy-to-clipboard-vt = Копирај изабрано као ANSI секвенце у оставу
    .description = Копирај изабрани текст као ANSI излазне секвенце у оставу.

command-copy-to-clipboard-html = Копирај изабрано као HTML у оставу
    .description = Копирај изабрани текст као HTML у оставу.

command-copy-url-to-clipboard = Копирај URL у оставу
    .description = Копирај URL испод показивача у оставу.

command-copy-title-to-clipboard = Копирај наслов терминала у оставу
    .description = Копирај наслов терминала у оставу. Ако наслов терминала није постављен, ово неће имати дејства.

command-paste-from-clipboard = Убаци из оставе
    .description = Убаци садржај главне оставе.

command-paste-from-selection = Убаци из избора
    .description = Убаци садржај оставе избора.

command-start-search = Покрени претрагу
    .description = Покрени претрагу ако већ ниједна није активна.

command-search-selection = Претражи избор
    .description = Покрени претрагу за тренутно изабрани текст.

command-end-search = Заврши претрагу
    .description = Заврши тренутну претрагу, ако постоји, и сакриј све графичке елементе.

command-navigate-search-next = Следећи резултат претраге
    .description = Иди до следећег резултата претраге, ако постоји.

command-navigate-search-previous = Претходни резултат претраге
    .description = Иди до претходног резултата претраге, ако постоји.

command-increase-font-size = Повећај величину фонта
    .description = Увећај величину фонта за 1 тачку.

command-decrease-font-size = Смањи величину фонта
    .description = Умањи величину фонта за 1 тачку.

command-reset-font-size = Врати величину фонта
    .description = Врати величину фонта на подразумевану.

command-clear-screen = Очисти екран
    .description = Очисти екран и историју помицања.

command-select-all = Изабери све
    .description = Изабери сав текст на екрану.

command-scroll-to-top = Помакни на врх
    .description = Помакни на врх екрана.

command-scroll-to-bottom = Помакни на дно
    .description = Помакни на дно екрана.

command-scroll-to-selection = Помакни до избора
    .description = Помакни до изабраног текста.

command-scroll-page-up = Помакни страницу нагоре
    .description = Помакни екран нагоре за једну страницу.

command-scroll-page-down = Помакни страницу надоле
    .description = Помакни екран надоле за једну страницу.

command-write-screen-file-copy = Копирај екран у привремену датотеку и копирај путању
    .description = Копирај садржај екрана у привремену датотеку и копирај путању у оставу.

command-write-screen-file-paste = Копирај екран у привремену датотеку и убаци путању
    .description = Копирај садржај екрана у привремену датотеку и убаци путању до те датотеке.

command-write-screen-file-open = Копирај екран у привремену датотеку и отвори
    .description = Копирај садржај екрана у привремену датотеку и отвори је.

command-write-screen-file-copy-html = Копирај екран као HTML у привремену датотеку и копирај путању
    .description = Копирај садржај екрана као HTML у привремену датотеку и копирај путању у оставу.

command-write-screen-file-paste-html = Копирај екран као HTML у привремену датотеку и убаци путању
    .description = Копирај садржај екрана као HTML у привремену датотеку и убаци путању до те датотеке.

command-write-screen-file-open-html = Копирај екран као HTML у привремену датотеку и отвори
    .description = Копирај садржај екрана као HTML у привремену датотеку и отвори је.

command-write-screen-file-copy-vt = Копирај екран као ANSI секвенце у привремену датотеку и копирај путању
    .description = Копирај садржај екрана као излазне ANSI секвенце у привремену датотеку и копирај путању у оставу.

command-write-screen-file-paste-vt = Копирај екран као ANSI секвенце у привремену датотеку и убаци путању
    .description = Копирај садржај екрана као излазне ANSI секвенце у привремену датотеку и убаци путању до датотеке.

command-write-screen-file-open-vt = Копирај екран као ANSI секвенце у привремену датотеку и отвори
    .description = Копирај садржај екрана као излазне ANSI секвенце у привремену датотеку и отвори је.

command-write-selection-file-copy = Копирај изабрано у привремену датотеку и копирај путању
    .description = Копирај садржај изабраног у привремену датотеку и копирај путању у оставу.

command-write-selection-file-paste = Копирај изабрано у привремену датотеку и убаци путању
    .description = Копирај садржај изабраног у привремену датотеку и убаци путању до датотеке.

command-write-selection-file-open = Копирај изабрано у привремену датотеку и отвори
    .description = Копирај садржај изабраног у привремену датотеку и отвори је.

command-write-selection-file-copy-html = Копирај изабрано као HTML у привремену датотеку и копирај путању
    .description = Копирај садржај изабраног као HTML у привремену датотеку и копирај путању у оставу.

command-write-selection-file-paste-html = Копирај изабрано као HTML у привремену датотеку и убаци путању
    .description = Копирај садржај изабраног као HTML у привремену датотеку и убаци путању до датотеке.

command-write-selection-file-open-html = Копирај изабрано као HTML у привремену датотеку и отвори
    .description = Копирај садржај изабраног као HTML у привремену датотеку и отвори је.

command-write-selection-file-copy-vt = Копирај изабрано као ANSI секвенце у привремену датотеку и копирај путању
    .description = Копирај садржај избора као излазне ANSI секвенце у привремену датотеку и копирај путању у оставу.

command-write-selection-file-paste-vt = Копирај изабрано као ANSI секвенце у привремену датотеку и убаци путању
    .description = Копирај садржај избора као излазне ANSI секвенце у привремену датотеку и убаци путању до те датотеке.

command-write-selection-file-open-vt = Копирај изабрано као ANSI секвенце у привремену датотеку и отвори
    .description = Копирај садржај избора као излазне ANSI секвенце у привремену датотеку и отвори је.

command-new-window = Нови прозор
    .description = Отвори нови прозор.

command-new-tab = Нови језичак
    .description = Отвори нови језичак.

command-move-tab-left = Помери језичак улево
    .description = Премести тренутни језичак улево.

command-move-tab-right = Помери језичак удесно
    .description = Премести тренутни језичак удесно.

command-move-tab-to-new-window = Помери језичак у нови прозор
    .description = Премести тренутни језичак у нови прозор.

command-toggle-tab-overview = Окини преглед језичака
    .description = Окини преглед језичака.

command-prompt-surface-title = Промени наслов терминала…
    .description = Затражи унос новог наслова за тренутни терминал.

command-prompt-tab-title = Промени наслов језичка…
    .description = Затражи унос новог наслова за тренутни језичак.

command-prompt-window-title = Промени наслов прозора…

command-new-split-left = Раздели улево
    .description = Раздели терминал улево.

command-new-split-right = Раздели удесно
    .description = Раздели терминал удесно.

command-new-split-up = Раздели нагоре
    .description = Раздели терминал горе.

command-new-split-down = Раздели доле
    .description = Раздели терминал доле.

command-goto-split-previous = Фокус разделе: претходна
    .description = Фокусирај претходну разделу, ако постоји.

command-goto-split-next = Фокус разделе: следећа
    .description = Фокусирај следећу разделу, ако постоји.

command-goto-split-left = Фокус разделе: улево
    .description = Фокусирај разделу улево, ако постоји.

command-goto-split-right = Фокус разделе: удесно
    .description = Фокусирај разделу удесно, ако постоји.

command-goto-split-up = Фокусирај разделу: горе
    .description = Фокусирај горњу разделу, ако постоји.

command-goto-split-down = Фокусирај разделу: доле
    .description = Фокусирај доњу разделу, ако постоји.

command-goto-window-previous = Фокусирај прозор: претходни
    .description = Фокусирај претходни прозор, ако постоји.

command-goto-window-next = Фокусирај прозор: следећи
    .description = Фокусирај следећи прозор, ако постоји.

command-toggle-split-zoom = Окини увећање разделе
    .description = Промени стање увећања тренутне разделе.

command-toggle-readonly = Окини режим само за читање
    .description = Окини режим само за читање за тренутну површину.

command-equalize-splits = Изједначи разделе
    .description = Изједначи величину свих раздела.

command-reset-window-size = Врати величину прозора
    .description = Врати величину прозора на подразумевану.

command-inspector-toggle = Окини инспектор
    .description = Окини инспектор.

command-show-gtk-inspector = Прикажи ГТК инспектор
    .description = Прикажи ГТК инспектор.

command-show-on-screen-keyboard = Прикажи тастатуру на екрану
    .description = Прикажи тастатуру на екрану ако постоји.

command-open-config-os-open = Отвори подешавања помоћу уређивача ОС-а
    .description = Отвори датотеку подешавања помоћу подразумеваног уређивача ОС-а.

command-open-config-new-window = Отвори подешавања у новом прозору терминала
    .description = Отвори датотеку подешавања у новом прозору помоћу $EDITOR или $VISUAL.

command-reload-config = Поново учитај подешавања
    .description = Поново учитај датотеку подешавања.

command-close-surface = Затвори терминал
    .description = Затвори тренутни терминал.

command-close-tab-this = Затвори језичак
    .description = Затвори тренутни језичак.

command-close-tab-other = Затвори друге језичке
    .description = Затвори све језичке у овом прозору изузев тренутног.

command-close-tab-right = Затвори језичке удесно
    .description = Затвори све језичке десно од тренутног.

command-close-window = Затвори прозор
    .description = Затвори тренутни прозор.

command-close-all-windows = Затвори све прозоре
    .description = Затвори све прозоре.

command-toggle-maximize = Окини увећање
    .description = Промени стање увећања тренутног прозора.

command-toggle-fullscreen = Пребаци преко целог екрана
    .description = Промени стање приказивања тренутног прозора преко целог екрана.

command-toggle-window-decorations = Окини декорације прозора
    .description = Промени стање декорације прозора.

command-toggle-window-float-on-top = Окини плутајуће на врху
    .description = Промени стање плутања на врху тренутног прозора.

command-toggle-secure-input = Окини безбедан унос
    .description = Промени режим безбедног уноса.

command-toggle-mouse-reporting = Окини прослеђивање догађаја миша
    .description = Пребаци да ли се догађаји миша пријављују терминалним програмима.

command-toggle-background-opacity = Окини непровидност позадине
    .description = Пребаци непровидност позадине прозора који је првобитно био провидан.

command-check-for-updates = Провери ажурирања
    .description = Провери ажурирања за програм.

command-undo = Опозови
    .description = Опозови последњу радњу.

command-redo = Понови
    .description = Понови последњу опозвану радњу.

command-quit = Изађи
    .description = Изађи из програма.

command-text-ghost =
    .description = Убаци мало { -app-name }-ја у свој терминал.
