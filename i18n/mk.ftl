### Macedonian translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Andrej Daskalov <andrej.daskalov@gmail.com>, 2025.
### Marija Gjorgjieva Gjondeva <mgjorgjieva2013@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Развивачи на { -app-name }

global-keybind-unavailable = Глобалната кратенка на тастатурата е недостапна
    .revoked = Системот ја отповика кратенката на тастатурата.
    .denied = Системот ја одби кратенката на тастатурата.

export-io-events-dialog = Извези ги влезно-излезните настани на терминалот
    .accept = Извези
    .cancel = Откажи

config-editor-window-title = Уредување на конфигурациската датотека { $path }

clipboard-confirm-dialog = Авторизирај пристап до привремена меморија
    .deny = Одбиј
    .allow = Дозволи
    .write-body = Апликација се обидува да запише во привремената меморија. Содржината е прикажана подолу.
    .read-body = Апликација се обидува да чита од привремената меморија. Содржината е прикажана подолу.
    .unsafe-paste-heading = Предупредување: Потенцијално небезбедно вметнување
    .unsafe-paste-body = Вметнувањето на овој текст во терминалот може да биде опасно, бидејќи изгледа како да ќе се извршат одредени команди.
    .remember = Запомни го изборот за оваа поделба
    .remember-hint = Одново вчитај конфигурација за да се повторно прикаже пораката

close-confirm-dialog =
    { $target ->
        [app] Излези од { -app-name }?
        [tab] Затвори јазиче?
        [window] Затвори прозор?
       *[surface] Затвори поделба?
    }
    .body =
        { $target ->
            [app] Сите сесии на терминал ќе бидат прекинати.
            [tab] Сите сесии во ова јазиче ќе бидат прекинати.
            [window] Сите сесии во овој прозорец ќе бидат прекинати.
           *[surface] Процесот кој моментално се извршува во оваа поделба ќе биде прекинат.
        }
    .cancel = Откажи
    .close = Затвори

command-palette =
    .placeholder = Изврши команда…

command-finished-notification =
    .finished = Командата заврши
    .succeeded = Командата успеа
    .failed = Командата не успеа

child-exited-banner =
    .succeeded = Командата успеа
    .failed = Командата не успеа
    .close = Затвори

config-errors-dialog = Грешки во конфигурацијата
    .body = Пронајдени се една или повеќе грешки во конфигурацијата. Прегледајте ги грешките подолу и повторно вчитајте ја конфигурацијата или игнорирајте ги овие грешки.
    .ignore = Игнорирај
    .reload = Одново вчитај конфигурација

debug-warning = ⚠️ Извршувате дебаг верзија на { -app-name }! Перформансите ќе бидат намалени.

inspector-window = { -app-name }: Инспектор на терминал

search-overlay =
    .placeholder = Пронајди…
    .previous = Претходно совпаѓање
    .next = Следно совпаѓање
    .close = Затвори

surface-error-page = Упс.
    .description = Не може да се добие OpenGL контекст за рендерирање.

surface-read-only = Само читање
    .tooltip = Овој терминал е во режим за читање. Сè уште можете да гледате, избирате и да се движите низ содржината, но влезните настани нема да бидат испратени до апликацијата.

surface-context-menu =
    .copy = Копирај
    .paste = Вметни
    .notify-on-next-command-finish = Извести по завршување на следната команда
    .clear = Исчисти
    .reset = Ресетирај
    .split = Подели
    .change-title = Промени наслов…
    .split-up = Подели нагоре
    .split-down = Подели надолу
    .split-left = Подели налево
    .split-right = Подели надесно
    .close-split = Затвори поделба
    .tab = Јазиче
    .change-tab-title = Промени наслов на јазиче…
    .new-tab = Ново јазиче
    .close-tab = Затвори јазиче
    .window = Прозор
    .change-window-title = Промени наслов на прозор…
    .new-window = Нов прозор
    .close-window = Затвори прозор
    .config = Конфигурација
    .open-config = Отвори ја конфигурацијата во уредувачот на оперативниот систем
    .open-config-new-window = Отвори ја конфигурацијата во нов прозор
    .reload-config = Одново вчитај конфигурација

tab-color-dialog =
    .cancel = Откажи

title-dialog =
    { $target ->
        [tab] Промени наслов на јазиче
        [window] Промени наслов на прозор
       *[surface] Промени наслов на терминал
    }
    .body = Оставете празно за враќање на стандарсниот наслов.
    .cancel = Откажи
    .ok = Во ред

window-header =
    .new-tab = Ново јазиче
    .new-split = Нова поделба
    .view-open-tabs = Прегледај отворени јазичиња
    .main-menu = Главно мени

window-toast =
    .config-reloaded = Конфигурацијата е одново вчитана
    .copied = Копирано во привремена меморија
    .cleared = Исчистена привремена меморија

window-split-menu =
    .split-up = Подели нагоре
    .split-down = Подели надолу
    .split-left = Подели налево
    .split-right = Подели надесно

window-main-menu =
    .copy = Копирај
    .paste = Вметни
    .change-window-title = Промени наслов на прозор…
    .new-window = Нов прозор
    .close-window = Затвори прозор
    .change-tab-title = Промени наслов на јазиче…
    .new-tab = Ново јазиче
    .close-tab = Затвори јазиче
    .split = Подели
    .change-title = Промени наслов…
    .split-up = Подели нагоре
    .split-down = Подели надолу
    .split-left = Подели налево
    .split-right = Подели надесно
    .clear = Исчисти
    .reset = Ресетирај
    .command-palette = Командна палета
    .terminal-inspector = Инспектор на терминал
    .config = Конфигурација
    .open-config = Отвори ја конфигурацијата во уредувачот на оперативниот систем
    .open-config-new-window = Отвори ја конфигурацијата во нов прозор
    .reload-config = Одново вчитај конфигурација
    .about = За { -app-name }
    .quit = Излез

window-tab-menu =
    .change-tab-title = Промени наслов на јазиче…

command-reset = Ресетирај терминал
    .description = Ресетирај го терминалот во чиста состојба.

command-copy-to-clipboard-mixed = Копирај во привремена меморија
    .description = Копирај го избраниот текст во привремената меморија и како обичен и како форматиран текст.

command-copy-to-clipboard-plain = Копирај го избраното како обичен текст во привремена меморија
    .description = Копирај го избраниот текст како обичен текст во привремената меморија.

command-copy-to-clipboard-vt = Копирај го избраното како ANSI-секвенци во привремена меморија
    .description = Копирај го избраниот текст како ANSI-контролни секвенци во привремената меморија.

command-copy-to-clipboard-html = Копирај го избраното како HTML во привремена меморија
    .description = Копирај го избраниот текст како HTML во привремената меморија.

command-copy-url-to-clipboard = Копирај URL во привремена меморија
    .description = Копирај го URL-то под покажувачот во привремената меморија.

command-copy-title-to-clipboard = Копирај го насловот на терминалот во привремена меморија
    .description = Копирај го насловот на терминалот во привремената меморија. Ако насловот не е поставен, ова нема дејство.

command-paste-from-clipboard = Вметни од привремена меморија
    .description = Вметни ја содржината од главната привремена меморија.

command-paste-from-selection = Вметни од избраното
    .description = Вметни ја содржината од привремената меморија за избраното.

command-start-search = Започни пребарување
    .description = Започни пребарување ако веќе нема активно.

command-search-selection = Пребарај го избраното
    .description = Започни пребарување на тековно избраниот текст.

command-end-search = Заврши пребарување
    .description = Заврши го тековното пребарување, ако постои, и скриј ги сите елементи на графичкиот интерфејс.

command-navigate-search-next = Следен резултат од пребарувањето
    .description = Оди до следниот резултат од пребарувањето, ако постои.

command-navigate-search-previous = Претходен резултат од пребарувањето
    .description = Оди до претходниот резултат од пребарувањето, ако постои.

command-increase-font-size = Зголеми ја големината на фонтот
    .description = Зголеми ја големината на фонтот за 1 точка.

command-decrease-font-size = Намали ја големината на фонтот
    .description = Намали ја големината на фонтот за 1 точка.

command-reset-font-size = Ресетирај ја големината на фонтот
    .description = Врати ја големината на фонтот на стандардната.

command-clear-screen = Исчисти екран
    .description = Исчисти ги екранот и историјата на лизгање.

command-select-all = Избери сè
    .description = Избери го целиот текст на екранот.

command-scroll-to-top = Лизгај до врвот
    .description = Лизгај до врвот на екранот.

command-scroll-to-bottom = Лизгај до дното
    .description = Лизгај до дното на екранот.

command-scroll-to-selection = Лизгај до избраното
    .description = Лизгај до избраниот текст.

command-scroll-page-up = Лизгај една страница нагоре
    .description = Лизгај го екранот една страница нагоре.

command-scroll-page-down = Лизгај една страница надолу
    .description = Лизгај го екранот една страница надолу.

command-write-screen-file-copy = Копирај го екранот во привремена датотека и копирај ја патеката
    .description = Копирај ја содржината на екранот во привремена датотека и копирај ја патеката во привремената меморија.

command-write-screen-file-paste = Копирај го екранот во привремена датотека и вметни ја патеката
    .description = Копирај ја содржината на екранот во привремена датотека и вметни ја патеката до датотеката.

command-write-screen-file-open = Копирај го екранот во привремена датотека и отвори ја
    .description = Копирај ја содржината на екранот во привремена датотека и отвори ја.

command-write-screen-file-copy-html = Копирај го екранот како HTML во привремена датотека и копирај ја патеката
    .description = Копирај ја содржината на екранот како HTML во привремена датотека и копирај ја патеката во привремената меморија.

command-write-screen-file-paste-html = Копирај го екранот како HTML во привремена датотека и вметни ја патеката
    .description = Копирај ја содржината на екранот како HTML во привремена датотека и вметни ја патеката до датотеката.

command-write-screen-file-open-html = Копирај го екранот како HTML во привремена датотека и отвори ја
    .description = Копирај ја содржината на екранот како HTML во привремена датотека и отвори ја.

command-write-screen-file-copy-vt = Копирај го екранот како ANSI-секвенци во привремена датотека и копирај ја патеката
    .description = Копирај ја содржината на екранот како ANSI-контролни секвенци во привремена датотека и копирај ја патеката во привремената меморија.

command-write-screen-file-paste-vt = Копирај го екранот како ANSI-секвенци во привремена датотека и вметни ја патеката
    .description = Копирај ја содржината на екранот како ANSI-контролни секвенци во привремена датотека и вметни ја патеката до датотеката.

command-write-screen-file-open-vt = Копирај го екранот како ANSI-секвенци во привремена датотека и отвори ја
    .description = Копирај ја содржината на екранот како ANSI-контролни секвенци во привремена датотека и отвори ја.

command-write-selection-file-copy = Копирај го избраното во привремена датотека и копирај ја патеката
    .description = Копирај ја избраната содржина во привремена датотека и копирај ја патеката во привремената меморија.

command-write-selection-file-paste = Копирај го избраното во привремена датотека и вметни ја патеката
    .description = Копирај ја избраната содржина во привремена датотека и вметни ја патеката до датотеката.

command-write-selection-file-open = Копирај го избраното во привремена датотека и отвори ја
    .description = Копирај ја избраната содржина во привремена датотека и отвори ја.

command-write-selection-file-copy-html = Копирај го избраното како HTML во привремена датотека и копирај ја патеката
    .description = Копирај ја избраната содржина како HTML во привремена датотека и копирај ја патеката во привремената меморија.

command-write-selection-file-paste-html = Копирај го избраното како HTML во привремена датотека и вметни ја патеката
    .description = Копирај ја избраната содржина како HTML во привремена датотека и вметни ја патеката до датотеката.

command-write-selection-file-open-html = Копирај го избраното како HTML во привремена датотека и отвори ја
    .description = Копирај ја избраната содржина како HTML во привремена датотека и отвори ја.

command-write-selection-file-copy-vt = Копирај го избраното како ANSI-секвенци во привремена датотека и копирај ја патеката
    .description = Копирај ја избраната содржина како ANSI-контролни секвенци во привремена датотека и копирај ја патеката во привремената меморија.

command-write-selection-file-paste-vt = Копирај го избраното како ANSI-секвенци во привремена датотека и вметни ја патеката
    .description = Копирај ја избраната содржина како ANSI-контролни секвенци во привремена датотека и вметни ја патеката до датотеката.

command-write-selection-file-open-vt = Копирај го избраното како ANSI-секвенци во привремена датотека и отвори ја
    .description = Копирај ја избраната содржина како ANSI-контролни секвенци во привремена датотека и отвори ја.

command-new-window = Нов прозор
    .description = Отвори нов прозор.

command-new-tab = Ново јазиче
    .description = Отвори ново јазиче.

command-move-tab-left = Премести го јазичето налево
    .description = Премести го тековното јазиче налево.

command-move-tab-right = Премести го јазичето надесно
    .description = Премести го тековното јазиче надесно.

command-move-tab-to-new-window = Премести го јазичето во нов прозор
    .description = Премести го тековното јазиче во нов прозор.

command-toggle-tab-overview = Вклучи или исклучи го прегледот на јазичиња
    .description = Вклучи или исклучи го прегледот на јазичиња.

command-prompt-surface-title = Промени наслов на терминал…
    .description = Побарај нов наслов за тековниот терминал.

command-prompt-tab-title = Промени наслов на јазиче…
    .description = Побарај нов наслов за тековното јазиче.

command-prompt-window-title = Промени наслов на прозор…

command-new-split-left = Подели налево
    .description = Подели го терминалот налево.

command-new-split-right = Подели надесно
    .description = Подели го терминалот надесно.

command-new-split-up = Подели нагоре
    .description = Подели го терминалот нагоре.

command-new-split-down = Подели надолу
    .description = Подели го терминалот надолу.

command-goto-split-previous = Фокусирај поделба: претходна
    .description = Фокусирај ја претходната поделба, ако постои.

command-goto-split-next = Фокусирај поделба: следна
    .description = Фокусирај ја следната поделба, ако постои.

command-goto-split-left = Фокусирај поделба: лево
    .description = Фокусирај ја поделбата одлево, ако постои.

command-goto-split-right = Фокусирај поделба: десно
    .description = Фокусирај ја поделбата оддесно, ако постои.

command-goto-split-up = Фокусирај поделба: горе
    .description = Фокусирај ја поделбата погоре, ако постои.

command-goto-split-down = Фокусирај поделба: долу
    .description = Фокусирај ја поделбата подолу, ако постои.

command-goto-window-previous = Фокусирај прозор: претходен
    .description = Фокусирај го претходниот прозор, ако постои.

command-goto-window-next = Фокусирај прозор: следен
    .description = Фокусирај го следниот прозор, ако постои.

command-toggle-split-zoom = Вклучи или исклучи зумирање на поделбата
    .description = Вклучи или исклучи ја зумираната состојба на тековната поделба.

command-toggle-readonly = Вклучи или исклучи режим само за читање
    .description = Вклучи или исклучи го режимот само за читање за тековната површина.

command-equalize-splits = Изедначи ги поделбите
    .description = Изедначи ја големината на сите поделби.

command-reset-window-size = Ресетирај ја големината на прозорецот
    .description = Врати ја големината на прозорецот на стандардната.

command-inspector-toggle = Вклучи или исклучи го инспекторот
    .description = Вклучи или исклучи го инспекторот.

command-show-gtk-inspector = Прикажи го GTK-инспекторот
    .description = Прикажи го GTK-инспекторот.

command-show-on-screen-keyboard = Прикажи тастатура на екранот
    .description = Прикажи ја тастатурата на екранот ако е достапна.

command-open-config-os-open = Отвори ја конфигурацијата со уредувачот на оперативниот систем
    .description = Отвори ја конфигурациската датотека со стандардниот уредувач на оперативниот систем.

command-open-config-new-window = Отвори ја конфигурацијата во нов терминал прозор
    .description = Отвори ја конфигурациската датотека во нов прозор користејќи $EDITOR или $VISUAL.

command-reload-config = Одново вчитај ја конфигурацијата
    .description = Одново вчитај ја конфигурациската датотека.

command-close-surface = Затвори терминал
    .description = Затвори го тековниот терминал.

command-close-tab-this = Затвори јазиче
    .description = Затвори го тековното јазиче.

command-close-tab-other = Затвори ги другите јазичиња
    .description = Затвори ги сите јазичиња во овој прозор освен тековното.

command-close-tab-right = Затвори ги јазичињата надесно
    .description = Затвори ги сите јазичиња десно од тековното.

command-close-window = Затвори прозор
    .description = Затвори го тековниот прозор.

command-close-all-windows = Затвори ги сите прозорци
    .description = Затвори ги сите прозорци.

command-toggle-maximize = Вклучи или исклучи максимизирање
    .description = Вклучи или исклучи ја максимизираната состојба на тековниот прозор.

command-toggle-fullscreen = Вклучи или исклучи цел екран
    .description = Вклучи или исклучи го приказот на цел екран за тековниот прозор.

command-toggle-window-decorations = Вклучи или исклучи ги декорациите на прозорецот
    .description = Вклучи или исклучи ги декорациите на прозорецот.

command-toggle-window-float-on-top = Вклучи или исклучи лебдење на врвот
    .description = Вклучи или исклучи го лебдењето на тековниот прозор над другите прозорци.

command-toggle-secure-input = Вклучи или исклучи безбеден внес
    .description = Вклучи или исклучи го режимот за безбеден внес.

command-toggle-mouse-reporting = Вклучи или исклучи пријавување на глувчето
    .description = Вклучи или исклучи дали настаните од глувчето се пријавуваат на терминал апликациите.

command-toggle-background-opacity = Вклучи или исклучи непроѕирност на заднината
    .description = Вклучи или исклучи ја непроѕирноста на заднината на прозорец што е отворен како проѕирен.

command-check-for-updates = Провери за ажурирања
    .description = Провери дали има ажурирања за апликацијата.

command-undo = Врати
    .description = Врати го последното дејство.

command-redo = Повтори
    .description = Повтори го последното вратено дејство.

command-quit = Излез
    .description = Прекини ја апликацијата.

command-text-ghost =
    .description = Внеси мал { -app-name } во твојот терминал.
