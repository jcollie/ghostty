### Kazakh translation for Ghostty.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Baurzhan Muftakhidinov <baurthefirst@gmail.com>, 2026.
### AnmiTaliDev <anmitalidev@nuros.org>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } әзірлеушілері

global-keybind-unavailable = Глобалды пернелер тіркесімі қолжетімсіз
    .revoked = Пернелер тіркесімін жүйе қайтарып алды.
    .denied = Пернелер тіркесіміне жүйе тыйым салды.

export-io-events-dialog = Терминал енгізу/шығару оқиғаларын экспорттау
    .accept = Экспорттау
    .cancel = Бас тарту

config-editor-window-title = Конфигурация файлын түзету { $path }

clipboard-confirm-dialog = Алмасу буферіне қол жеткізуді рұқсат ету
    .deny = Тыйым салу
    .allow = Рұқсат ету
    .write-body = Қолданба алмасу буферіне жазуға әрекеттенуде. Ағымдағы алмасу буферінің мазмұны төменде көрсетілген.
    .read-body = Қолданба алмасу буферінен оқуға әрекеттенуде. Ағымдағы алмасу буферінің мазмұны төменде көрсетілген.
    .unsafe-paste-heading = Ескерту: Қауіпсіз емес бола алатын кірістіру
    .unsafe-paste-body = Бұл мәтінді терминалға кірістіру қауіпті болуы мүмкін, себебі кейбір командалар орындалуы мүмкін сияқты.
    .remember = Осы бөлу үшін таңдауды есте сақтау
    .remember-hint = Бұл сұрауды қайта көрсету үшін конфигурацияны қайта жүктеңіз

close-confirm-dialog =
    { $target ->
        [app] { -app-name }-ден шығу керек пе?
        [tab] Бетті жабу керек пе?
        [window] Терезені жабу керек пе?
       *[surface] Бөлуді жабу керек пе?
    }
    .body =
        { $target ->
            [app] Барлық терминал сессиялары тоқтатылады.
            [tab] Осы беттегі барлық терминал сессиялары тоқтатылады.
            [window] Осы терезедегі барлық терминал сессиялары тоқтатылады.
           *[surface] Осы бөлудегі ағымдағы орындалып жатқан процесс тоқтатылады.
        }
    .cancel = Бас тарту
    .close = Жабу

command-palette =
    .placeholder = Команданы орындау…

command-finished-notification =
    .finished = Команда аяқталды
    .succeeded = Команда сәтті орындалды
    .failed = Команда сәтсіз аяқталды

child-exited-banner =
    .succeeded = Команда сәтті орындалды
    .failed = Команда сәтсіз аяқталды
    .close = Жабу

config-errors-dialog = Конфигурация қателері
    .body = Бір немесе бірнеше конфигурация қатесі табылды. Төмендегі қателерді қарап шығып, конфигурацияны қайта жүктеңіз немесе бұл қателерді елемеңіз.
    .ignore = Елемеу
    .reload = Конфигурацияны қайта жүктеу

debug-warning = ⚠️ Сіз { -app-name } жөндеу құрастырылымын іске қосып тұрсыз! Өнімділік төмен болуы мүмкін.

inspector-window = { -app-name }: Терминал инспекторы

search-overlay =
    .placeholder = Табу…
    .previous = Алдыңғы сәйкестік
    .next = Келесі сәйкестік
    .close = Жабу

surface-error-page = О, жоқ.
    .description = Рендеринг үшін OpenGL контекстін алу мүмкін емес.

surface-read-only = Тек оқу
    .tooltip = Бұл терминал тек оқу режимінде. Сіз әлі де мазмұнды көре, таңдай және жылжыта аласыз, бірақ іске қосылған қолданбаға ешқандай енгізу оқиғалары жіберілмейді.

surface-context-menu =
    .copy = Көшіріп алу
    .paste = Кірістіру
    .notify-on-next-command-finish = Келесі команда аяқталғанда хабарлау
    .clear = Тазарту
    .reset = Тастау
    .split = Бөлу
    .change-title = Тақырыпты өзгерту…
    .split-up = Жоғарыға бөлу
    .split-down = Төменге бөлу
    .split-left = Сол жаққа бөлу
    .split-right = Оң жаққа бөлу
    .close-split = Бөлуді жабу
    .tab = Бет
    .change-tab-title = Бет атауын өзгерту…
    .new-tab = Жаңа бет
    .close-tab = Бетті жабу
    .window = Терезе
    .change-window-title = Терезе атауын өзгерту…
    .new-window = Жаңа терезе
    .close-window = Терезені жабу
    .config = Конфигурация
    .open-config = Конфигурацияны ОЖ түзеткішінде ашу
    .open-config-new-window = Конфигурацияны жаңа терезеде ашу
    .reload-config = Конфигурацияны қайта жүктеу

tab-color-dialog =
    .cancel = Бас тарту

title-dialog =
    { $target ->
        [tab] Бет атауын өзгерту
        [window] Терезе атауын өзгерту
       *[surface] Терминал атауын өзгерту
    }
    .body = Бастапқы атауды қалпына келтіру үшін бос қалдырыңыз.
    .cancel = Бас тарту
    .ok = ОК

window-header =
    .new-tab = Жаңа бет
    .new-split = Жаңа бөлу
    .view-open-tabs = Ашық беттерді көру
    .main-menu = Бас мәзір

window-toast =
    .config-reloaded = Конфигурация қайта жүктелді
    .copied = Алмасу буферіне көшірілді
    .cleared = Алмасу буфері тазартылды

window-split-menu =
    .split-up = Жоғарыға бөлу
    .split-down = Төменге бөлу
    .split-left = Сол жаққа бөлу
    .split-right = Оң жаққа бөлу

window-main-menu =
    .copy = Көшіріп алу
    .paste = Кірістіру
    .change-window-title = Терезе атауын өзгерту…
    .new-window = Жаңа терезе
    .close-window = Терезені жабу
    .change-tab-title = Бет атауын өзгерту…
    .new-tab = Жаңа бет
    .close-tab = Бетті жабу
    .split = Бөлу
    .change-title = Тақырыпты өзгерту…
    .split-up = Жоғарыға бөлу
    .split-down = Төменге бөлу
    .split-left = Сол жаққа бөлу
    .split-right = Оң жаққа бөлу
    .clear = Тазарту
    .reset = Тастау
    .command-palette = Командалар палитрасы
    .terminal-inspector = Терминал инспекторы
    .config = Конфигурация
    .open-config = Конфигурацияны ОЖ түзеткішінде ашу
    .open-config-new-window = Конфигурацияны жаңа терезеде ашу
    .reload-config = Конфигурацияны қайта жүктеу
    .about = { -app-name } туралы
    .quit = Шығу

window-tab-menu =
    .change-tab-title = Бет атауын өзгерту…

command-reset = Терминалды қалпына келтіру
    .description = Терминалды таза күйге келтіру.

command-copy-to-clipboard-mixed = Алмасу буферіне көшіру
    .description = Таңдалған мәтінді жай және пішімделген түрде алмасу буферіне көшіру.

command-copy-to-clipboard-plain = Таңдауды жай мәтін ретінде алмасу буферіне көшіру
    .description = Таңдалған мәтінді жай мәтін ретінде алмасу буферіне көшіру.

command-copy-to-clipboard-vt = Таңдауды ANSI тізбектері ретінде алмасу буферіне көшіру
    .description = Таңдалған мәтінді ANSI escape-тізбектері ретінде алмасу буферіне көшіру.

command-copy-to-clipboard-html = Таңдауды HTML ретінде алмасу буферіне көшіру
    .description = Таңдалған мәтінді HTML ретінде алмасу буферіне көшіру.

command-copy-url-to-clipboard = URL адресін алмасу буферіне көшіру
    .description = Курсор астындағы URL адресін алмасу буферіне көшіру.

command-copy-title-to-clipboard = Терминал атауын алмасу буферіне көшіру
    .description = Терминал атауын алмасу буферіне көшіру. Терминал атауы орнатылмаған болса, бұл әрекеттің әсері болмайды.

command-paste-from-clipboard = Алмасу буферінен кірістіру
    .description = Негізгі алмасу буферінің мазмұнын кірістіру.

command-paste-from-selection = Таңдаудан кірістіру
    .description = Таңдау алмасу буферінің мазмұнын кірістіру.

command-start-search = Іздеуді бастау
    .description = Егер іздеу әлі белсенді болмаса, оны бастау.

command-search-selection = Таңдалғанды іздеу
    .description = Ағымдағы таңдалған мәтінді іздеуді бастау.

command-end-search = Іздеуді аяқтау
    .description = Ағымдағы іздеу болса, оны аяқтап, барлық графикалық интерфейс элементтерін жасыру.

command-navigate-search-next = Келесі іздеу нәтижесі
    .description = Бар болса, келесі іздеу нәтижесіне өту.

command-navigate-search-previous = Алдыңғы іздеу нәтижесі
    .description = Бар болса, алдыңғы іздеу нәтижесіне өту.

command-increase-font-size = Қаріп өлшемін үлкейту
    .description = Қаріп өлшемін 1 пунктке үлкейту.

command-decrease-font-size = Қаріп өлшемін кішірейту
    .description = Қаріп өлшемін 1 пунктке кішірейту.

command-reset-font-size = Қаріп өлшемін қалпына келтіру
    .description = Қаріп өлшемін бастапқы мәніне келтіру.

command-clear-screen = Экранды тазарту
    .description = Экранды және айналдыру буферін тазарту.

command-select-all = Барлығын таңдау
    .description = Экрандағы барлық мәтінді таңдау.

command-scroll-to-top = Жоғарғы жаққа айналдыру
    .description = Экранның жоғарғы жағына айналдыру.

command-scroll-to-bottom = Төменгі жаққа айналдыру
    .description = Экранның төменгі жағына айналдыру.

command-scroll-to-selection = Таңдалғанға айналдыру
    .description = Таңдалған мәтінге айналдыру.

command-scroll-page-up = Бір бетке жоғары айналдыру
    .description = Экранды бір бетке жоғары айналдыру.

command-scroll-page-down = Бір бетке төмен айналдыру
    .description = Экранды бір бетке төмен айналдыру.

command-write-screen-file-copy = Экранды уақытша файлға көшіріп, жолын көшіру
    .description = Экран мазмұнын уақытша файлға көшіріп, файл жолын алмасу буферіне көшіру.

command-write-screen-file-paste = Экранды уақытша файлға көшіріп, жолын кірістіру
    .description = Экран мазмұнын уақытша файлға көшіріп, файл жолын кірістіру.

command-write-screen-file-open = Экранды уақытша файлға көшіріп, ашу
    .description = Экран мазмұнын уақытша файлға көшіріп, оны ашу.

command-write-screen-file-copy-html = Экранды HTML ретінде уақытша файлға көшіріп, жолын көшіру
    .description = Экран мазмұнын HTML ретінде уақытша файлға көшіріп, файл жолын алмасу буферіне көшіру.

command-write-screen-file-paste-html = Экранды HTML ретінде уақытша файлға көшіріп, жолын кірістіру
    .description = Экран мазмұнын HTML ретінде уақытша файлға көшіріп, файл жолын кірістіру.

command-write-screen-file-open-html = Экранды HTML ретінде уақытша файлға көшіріп, ашу
    .description = Экран мазмұнын HTML ретінде уақытша файлға көшіріп, оны ашу.

command-write-screen-file-copy-vt = Экранды ANSI тізбектері ретінде уақытша файлға көшіріп, жолын көшіру
    .description = Экран мазмұнын ANSI escape-тізбектері ретінде уақытша файлға көшіріп, файл жолын алмасу буферіне көшіру.

command-write-screen-file-paste-vt = Экранды ANSI тізбектері ретінде уақытша файлға көшіріп, жолын кірістіру
    .description = Экран мазмұнын ANSI escape-тізбектері ретінде уақытша файлға көшіріп, файл жолын кірістіру.

command-write-screen-file-open-vt = Экранды ANSI тізбектері ретінде уақытша файлға көшіріп, ашу
    .description = Экран мазмұнын ANSI escape-тізбектері ретінде уақытша файлға көшіріп, оны ашу.

command-write-selection-file-copy = Таңдауды уақытша файлға көшіріп, жолын көшіру
    .description = Таңдау мазмұнын уақытша файлға көшіріп, файл жолын алмасу буферіне көшіру.

command-write-selection-file-paste = Таңдауды уақытша файлға көшіріп, жолын кірістіру
    .description = Таңдау мазмұнын уақытша файлға көшіріп, файл жолын кірістіру.

command-write-selection-file-open = Таңдауды уақытша файлға көшіріп, ашу
    .description = Таңдау мазмұнын уақытша файлға көшіріп, оны ашу.

command-write-selection-file-copy-html = Таңдауды HTML ретінде уақытша файлға көшіріп, жолын көшіру
    .description = Таңдау мазмұнын HTML ретінде уақытша файлға көшіріп, файл жолын алмасу буферіне көшіру.

command-write-selection-file-paste-html = Таңдауды HTML ретінде уақытша файлға көшіріп, жолын кірістіру
    .description = Таңдау мазмұнын HTML ретінде уақытша файлға көшіріп, файл жолын кірістіру.

command-write-selection-file-open-html = Таңдауды HTML ретінде уақытша файлға көшіріп, ашу
    .description = Таңдау мазмұнын HTML ретінде уақытша файлға көшіріп, оны ашу.

command-write-selection-file-copy-vt = Таңдауды ANSI тізбектері ретінде уақытша файлға көшіріп, жолын көшіру
    .description = Таңдау мазмұнын ANSI escape-тізбектері ретінде уақытша файлға көшіріп, файл жолын алмасу буферіне көшіру.

command-write-selection-file-paste-vt = Таңдауды ANSI тізбектері ретінде уақытша файлға көшіріп, жолын кірістіру
    .description = Таңдау мазмұнын ANSI escape-тізбектері ретінде уақытша файлға көшіріп, файл жолын кірістіру.

command-write-selection-file-open-vt = Таңдауды ANSI тізбектері ретінде уақытша файлға көшіріп, ашу
    .description = Таңдау мазмұнын ANSI escape-тізбектері ретінде уақытша файлға көшіріп, оны ашу.

command-new-window = Жаңа терезе
    .description = Жаңа терезе ашу.

command-new-tab = Жаңа бет
    .description = Жаңа бет ашу.

command-move-tab-left = Бетті солға жылжыту
    .description = Ағымдағы бетті солға жылжыту.

command-move-tab-right = Бетті оңға жылжыту
    .description = Ағымдағы бетті оңға жылжыту.

command-move-tab-to-new-window = Бетті жаңа терезеге жылжыту
    .description = Ағымдағы бетті жаңа терезеге жылжыту.

command-toggle-tab-overview = Беттер шолуын іске қосу/сөндіру
    .description = Беттер шолуын іске қосу немесе сөндіру.

command-prompt-surface-title = Терминал атауын өзгерту…
    .description = Ағымдағы терминал үшін жаңа атау сұрау.

command-prompt-tab-title = Бет атауын өзгерту…
    .description = Ағымдағы бет үшін жаңа атау сұрау.

command-prompt-window-title = Терезе атауын өзгерту…

command-new-split-left = Сол жаққа бөлу
    .description = Терминалды солға бөлу.

command-new-split-right = Оң жаққа бөлу
    .description = Терминалды оңға бөлу.

command-new-split-up = Жоғарыға бөлу
    .description = Терминалды жоғары қарай бөлу.

command-new-split-down = Төменге бөлу
    .description = Терминалды төмен қарай бөлу.

command-goto-split-previous = Фокусты бөлікке ауыстыру: алдыңғы
    .description = Бар болса, алдыңғы бөлікке фокусты ауыстыру.

command-goto-split-next = Фокусты бөлікке ауыстыру: келесі
    .description = Бар болса, келесі бөлікке фокусты ауыстыру.

command-goto-split-left = Фокусты бөлікке ауыстыру: сол жақ
    .description = Бар болса, сол жақтағы бөлікке фокусты ауыстыру.

command-goto-split-right = Фокусты бөлікке ауыстыру: оң жақ
    .description = Бар болса, оң жақтағы бөлікке фокусты ауыстыру.

command-goto-split-up = Фокусты бөлікке ауыстыру: жоғары
    .description = Бар болса, жоғарыдағы бөлікке фокусты ауыстыру.

command-goto-split-down = Фокусты бөлікке ауыстыру: төмен
    .description = Бар болса, төмендегі бөлікке фокусты ауыстыру.

command-goto-window-previous = Фокусты терезеге ауыстыру: алдыңғы
    .description = Бар болса, алдыңғы терезеге фокусты ауыстыру.

command-goto-window-next = Фокусты терезеге ауыстыру: келесі
    .description = Бар болса, келесі терезеге фокусты ауыстыру.

command-toggle-split-zoom = Бөлікті ұлғайтуды іске қосу/сөндіру
    .description = Ағымдағы бөліктің ұлғайту күйін іске қосу немесе сөндіру.

command-toggle-readonly = Тек оқу режимін іске қосу/сөндіру
    .description = Ағымдағы терминал үшін тек оқу режимін іске қосу немесе сөндіру.

command-equalize-splits = Бөліктерді теңестіру
    .description = Барлық бөліктердің өлшемін теңестіру.

command-reset-window-size = Терезе өлшемін қалпына келтіру
    .description = Терезе өлшемін бастапқы мәніне келтіру.

command-inspector-toggle = Инспекторды іске қосу/сөндіру
    .description = Инспекторды іске қосу немесе сөндіру.

command-show-gtk-inspector = GTK инспекторын көрсету
    .description = GTK инспекторын көрсету.

command-show-on-screen-keyboard = Экрандағы пернетақтаны көрсету
    .description = Бар болса, экрандағы пернетақтаны көрсету.

command-open-config-os-open = Конфигурацияны ОЖ түзеткішімен ашу
    .description = Конфигурация файлын ОЖ бастапқы түзеткішімен ашу.

command-open-config-new-window = Конфигурацияны жаңа терминал терезесінде ашу
    .description = Конфигурация файлын $EDITOR немесе $VISUAL арқылы жаңа терезеде ашу.

command-reload-config = Конфигурацияны қайта жүктеу
    .description = Конфигурация файлын қайта жүктеу.

command-close-surface = Терминалды жабу
    .description = Ағымдағы терминалды жабу.

command-close-tab-this = Бетті жабу
    .description = Ағымдағы бетті жабу.

command-close-tab-other = Басқа беттерді жабу
    .description = Осы терезедегі ағымдағыдан басқа барлық беттерді жабу.

command-close-tab-right = Оң жақтағы беттерді жабу
    .description = Ағымдағы беттің оң жағындағы барлық беттерді жабу.

command-close-window = Терезені жабу
    .description = Ағымдағы терезені жабу.

command-close-all-windows = Барлық терезелерді жабу
    .description = Барлық терезелерді жабу.

command-toggle-maximize = Жаюды іске қосу/сөндіру
    .description = Ағымдағы терезенің жайылған күйін іске қосу немесе сөндіру.

command-toggle-fullscreen = Толық экранды іске қосу/сөндіру
    .description = Ағымдағы терезенің толық экран күйін іске қосу немесе сөндіру.

command-toggle-window-decorations = Терезе безендірулерін іске қосу/сөндіру
    .description = Терезе безендірулерін іске қосу немесе сөндіру.

command-toggle-window-float-on-top = Үстінде қалқып тұруды іске қосу/сөндіру
    .description = Ағымдағы терезенің үстінде қалқып тұру күйін іске қосу немесе сөндіру.

command-toggle-secure-input = Қауіпсіз енгізуді іске қосу/сөндіру
    .description = Қауіпсіз енгізу режимін іске қосу немесе сөндіру.

command-toggle-mouse-reporting = Тышқан туралы хабарлауды іске қосу/сөндіру
    .description = Тышқан оқиғалары терминал қолданбаларына хабарлануын іске қосу немесе сөндіру.

command-toggle-background-opacity = Фон мөлдірсіздігін іске қосу/сөндіру
    .description = Мөлдір күйде іске қосылған терезенің фон мөлдірсіздігін іске қосу немесе сөндіру.

command-check-for-updates = Жаңартуларды тексеру
    .description = Қолданба жаңартуларын тексеру.

command-undo = Болдырмау
    .description = Соңғы әрекетті болдырмау.

command-redo = Қайталау
    .description = Соңғы болдырылмаған әрекетті қайталау.

command-quit = Шығу
    .description = Қолданбадан шығу.

command-text-ghost =
    .description = Терминалыңызға аздап { -app-name } қосыңыз.
