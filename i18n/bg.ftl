### Bulgarian translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Damyan Bogoev <damyan.bogoev@gmail.com>, 2025.
### reo101 <pavel.atanasov2001@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Разработчици на { -app-name }

global-keybind-unavailable = Глобалната клавишна комбинация не е достъпна
    .revoked = Клавишната комбинация е отменена от системата.
    .denied = Клавишната комбинация е отказана от системата.

export-io-events-dialog = Експортиране на входно-изходните събития на терминала
    .accept = Експортирай
    .cancel = Отказ

config-editor-window-title = Редактиране на конфигурационния файл { $path }

clipboard-confirm-dialog = Разрешаване на достъп до клипборда
    .deny = Откажи
    .allow = Позволи
    .write-body = Приложение се опитва да запише в клипборда. Текущото съдържание на клипборда е показано по-долу.
    .read-body = Приложение се опитва да чете от клипборда. Текущото съдържание на клипборда е показано по-долу.
    .unsafe-paste-heading = Предупреждение: Потенциално опасно поставяне
    .unsafe-paste-body = Поставянето на този текст в терминала може да е опасно, тъй като изглежда, че може да бъдат изпълнени някои команди.
    .remember = Запомни избора за това разделяне
    .remember-hint = За да покажеш това съобщение отново, презареди конфигурацията

close-confirm-dialog =
    { $target ->
        [app] Изход от { -app-name }?
        [tab] Затваряне на раздела?
        [window] Затваряне на прозореца?
       *[surface] Затваряне на разделянето?
    }
    .body =
        { $target ->
            [app] Всички терминални сесии ще бъдат прекратени.
            [tab] Всички терминални сесии в този раздел ще бъдат прекратени.
            [window] Всички терминални сесии в този прозорец ще бъдат прекратени.
           *[surface] Текущият процес в това разделяне ще бъде прекратен.
        }
    .cancel = Отказ
    .close = Затвори

command-palette =
    .placeholder = Изпълни команда…

command-finished-notification =
    .finished = Командата завърши
    .succeeded = Командата завърши успешно
    .failed = Командата завърши неуспешно

child-exited-banner =
    .succeeded = Командата завърши успешно
    .failed = Командата завърши неуспешно
    .close = Затвори

config-errors-dialog = Грешки в конфигурацията
    .body = Открити са една или повече грешки в конфигурацията. Моля, прегледайте грешките по-долу и или презаредете конфигурацията си, или ги игнорирайте.
    .ignore = Игнорирай
    .reload = Презареди конфигурацията

debug-warning = ⚠️ Използвате дебъг версия на { -app-name }! Производителността ще бъде намалена.

inspector-window = { -app-name }: Инспектор на терминала

search-overlay =
    .placeholder = Намери…
    .previous = Предишно съвпадение
    .next = Следващо съвпадение
    .close = Затвори

surface-error-page = О, не.
    .description = Неуспешно придобиване на OpenGL контекст за рендиране.

surface-read-only = Само за четене
    .tooltip = Този терминал е режим само за четене. Все още можете да преглеждате, селектирате и превъртате съдържанието, но към работещото приложение няма да бъдат изпращани входни събития.

surface-context-menu =
    .copy = Копирай
    .paste = Постави
    .notify-on-next-command-finish = Уведомяване при завършване на следващата команда
    .clear = Изчисти
    .reset = Нулирай
    .split = Раздели
    .change-title = Промени заглавие…
    .split-up = Раздели нагоре
    .split-down = Раздели надолу
    .split-left = Раздели наляво
    .split-right = Раздели надясно
    .close-split = Затвори разделянето
    .tab = Раздел
    .change-tab-title = Промени заглавието на раздела…
    .new-tab = Нов раздел
    .close-tab = Затвори раздел
    .window = Прозорец
    .change-window-title = Промени заглавието на прозореца…
    .new-window = Нов прозорец
    .close-window = Затвори прозорец
    .config = Конфигурация
    .open-config = Отвори конфигурацията в редактора на операционната система
    .open-config-new-window = Отвори конфигурацията в нов прозорец
    .reload-config = Презареди конфигурацията

tab-color-dialog =
    .cancel = Отказ

title-dialog =
    { $target ->
        [tab] Промяна на заглавието на раздела
        [window] Промяна на заглавието на прозореца
       *[surface] Промяна на заглавието на терминала
    }
    .body = Оставете празно за възстановяване на заглавието по подразбиране.
    .cancel = Отказ
    .ok = ОК

window-header =
    .new-tab = Нов раздел
    .new-split = Ново разделяне
    .view-open-tabs = Преглед на отворените раздели
    .main-menu = Главно меню

window-toast =
    .config-reloaded = Конфигурацията е презаредена
    .copied = Копирано в клипборда
    .cleared = Клипбордът е изчистен

window-split-menu =
    .split-up = Раздели нагоре
    .split-down = Раздели надолу
    .split-left = Раздели наляво
    .split-right = Раздели надясно

window-main-menu =
    .copy = Копирай
    .paste = Постави
    .change-window-title = Промени заглавието на прозореца…
    .new-window = Нов прозорец
    .close-window = Затвори прозорец
    .change-tab-title = Промени заглавието на раздела…
    .new-tab = Нов раздел
    .close-tab = Затвори раздел
    .split = Раздели
    .change-title = Промени заглавие…
    .split-up = Раздели нагоре
    .split-down = Раздели надолу
    .split-left = Раздели наляво
    .split-right = Раздели надясно
    .clear = Изчисти
    .reset = Нулирай
    .command-palette = Командна палитра
    .terminal-inspector = Инспектор на терминала
    .config = Конфигурация
    .open-config = Отвори конфигурацията в редактора на операционната система
    .open-config-new-window = Отвори конфигурацията в нов прозорец
    .reload-config = Презареди конфигурацията
    .about = За { -app-name }
    .quit = Изход

window-tab-menu =
    .change-tab-title = Промени заглавието на раздела…

command-reset = Нулиране на терминала
    .description = Връщане на терминала в начално състояние.

command-copy-to-clipboard-mixed = Копиране в клипборда
    .description = Копиране на избрания текст в клипборда както в обикновен, така и във форматиран вид.

command-copy-to-clipboard-plain = Копиране на избраното като обикновен текст в клипборда
    .description = Копиране на избрания текст като обикновен текст в клипборда.

command-copy-to-clipboard-vt = Копиране на избраното с ANSI форматиране в клипборда
    .description = Копиране на избрания текст с ANSI форматиране в клипборда.

command-copy-to-clipboard-html = Копиране на избраното като HTML в клипборда
    .description = Копиране на избрания текст като HTML в клипборда.

command-copy-url-to-clipboard = Копиране на URL адреса в клипборда
    .description = Копиране на URL адреса под курсора в клипборда.

command-copy-title-to-clipboard = Копиране на заглавието на терминала в клипборда
    .description = Копиране на заглавието на терминала в клипборда. Ако няма зададено заглавие, действието няма ефект.

command-paste-from-clipboard = Поставяне от клипборда
    .description = Поставяне на съдържанието на основния клипборд.

command-paste-from-selection = Поставяне от избраното
    .description = Поставяне на съдържанието на клипборда за избраното.

command-start-search = Начало на търсенето
    .description = Започване на търсене, ако в момента няма активно такова.

command-search-selection = Търсене на избраното
    .description = Започване на търсене на текущо избрания текст.

command-end-search = Край на търсенето
    .description = Прекратяване на текущото търсене, ако има такова, и скриване на всички елементи на графичния интерфейс.

command-navigate-search-next = Следващ резултат от търсенето
    .description = Преминаване към следващия резултат от търсенето, ако има такъв.

command-navigate-search-previous = Предишен резултат от търсенето
    .description = Преминаване към предишния резултат от търсенето, ако има такъв.

command-increase-font-size = Увеличаване на размера на шрифта
    .description = Увеличаване на размера на шрифта с 1 пункт.

command-decrease-font-size = Намаляване на размера на шрифта
    .description = Намаляване на размера на шрифта с 1 пункт.

command-reset-font-size = Възстановяване на размера на шрифта
    .description = Възстановяване на размера на шрифта до стойността по подразбиране.

command-clear-screen = Изчистване на екрана
    .description = Изчистване на екрана и буфера за превъртане назад.

command-select-all = Избиране на всичко
    .description = Избиране на целия текст на екрана.

command-scroll-to-top = Превъртане до началото
    .description = Превъртане до началото на екрана.

command-scroll-to-bottom = Превъртане до края
    .description = Превъртане до края на екрана.

command-scroll-to-selection = Превъртане до избраното
    .description = Превъртане до избрания текст.

command-scroll-page-up = Превъртане с една страница нагоре
    .description = Превъртане на екрана с една страница нагоре.

command-scroll-page-down = Превъртане с една страница надолу
    .description = Превъртане на екрана с една страница надолу.

command-write-screen-file-copy = Записване на екрана във временен файл и копиране на пътя
    .description = Съдържанието на екрана се записва във временен файл, а пътят до файла се копира в клипборда.

command-write-screen-file-paste = Записване на екрана във временен файл и поставяне на пътя
    .description = Съдържанието на екрана се записва във временен файл и се поставя пътят до файла.

command-write-screen-file-open = Записване на екрана във временен файл и отваряне на файла
    .description = Съдържанието на екрана се записва във временен файл, който след това се отваря.

command-write-screen-file-copy-html = Записване на екрана като HTML във временен файл и копиране на пътя
    .description = Съдържанието на екрана се записва във временен файл в HTML формат, а пътят до файла се копира в клипборда.

command-write-screen-file-paste-html = Записване на екрана като HTML във временен файл и поставяне на пътя
    .description = Съдържанието на екрана се записва във временен файл в HTML формат и се поставя пътят до файла.

command-write-screen-file-open-html = Записване на екрана като HTML във временен файл и отваряне на файла
    .description = Съдържанието на екрана се записва във временен файл в HTML формат, който след това се отваря.

command-write-screen-file-copy-vt = Записване на екрана с ANSI форматиране във временен файл и копиране на пътя
    .description = Съдържанието на екрана се записва във временен файл с ANSI форматиране, а пътят до файла се копира в клипборда.

command-write-screen-file-paste-vt = Записване на екрана с ANSI форматиране във временен файл и поставяне на пътя
    .description = Съдържанието на екрана се записва във временен файл с ANSI форматиране и се поставя пътят до файла.

command-write-screen-file-open-vt = Записване на екрана с ANSI форматиране във временен файл и отваряне на файла
    .description = Съдържанието на екрана се записва във временен файл с ANSI форматиране, който след това се отваря.

command-write-selection-file-copy = Записване на избраното във временен файл и копиране на пътя
    .description = Избраното съдържание се записва във временен файл, а пътят до файла се копира в клипборда.

command-write-selection-file-paste = Записване на избраното във временен файл и поставяне на пътя
    .description = Избраното съдържание се записва във временен файл и се поставя пътят до файла.

command-write-selection-file-open = Записване на избраното във временен файл и отваряне на файла
    .description = Избраното съдържание се записва във временен файл, който след това се отваря.

command-write-selection-file-copy-html = Записване на избраното като HTML във временен файл и копиране на пътя
    .description = Избраното съдържание се записва във временен файл в HTML формат, а пътят до файла се копира в клипборда.

command-write-selection-file-paste-html = Записване на избраното като HTML във временен файл и поставяне на пътя
    .description = Избраното съдържание се записва във временен файл в HTML формат и се поставя пътят до файла.

command-write-selection-file-open-html = Записване на избраното като HTML във временен файл и отваряне на файла
    .description = Избраното съдържание се записва във временен файл в HTML формат, който след това се отваря.

command-write-selection-file-copy-vt = Записване на избраното с ANSI форматиране във временен файл и копиране на пътя
    .description = Избраното съдържание се записва във временен файл с ANSI форматиране, а пътят до файла се копира в клипборда.

command-write-selection-file-paste-vt = Записване на избраното с ANSI форматиране във временен файл и поставяне на пътя
    .description = Избраното съдържание се записва във временен файл с ANSI форматиране и се поставя пътят до файла.

command-write-selection-file-open-vt = Записване на избраното с ANSI форматиране във временен файл и отваряне на файла
    .description = Избраното съдържание се записва във временен файл с ANSI форматиране, който след това се отваря.

command-new-window = Нов прозорец
    .description = Отваряне на нов прозорец.

command-new-tab = Нов раздел
    .description = Отваряне на нов раздел.

command-move-tab-left = Преместване на раздела наляво
    .description = Преместване на текущия раздел наляво.

command-move-tab-right = Преместване на раздела надясно
    .description = Преместване на текущия раздел надясно.

command-move-tab-to-new-window = Преместване на раздела в нов прозорец
    .description = Преместване на текущия раздел в нов прозорец.

command-toggle-tab-overview = Превключване на прегледа на разделите
    .description = Превключване на прегледа на разделите.

command-prompt-surface-title = Промяна на заглавието на терминала…
    .description = Показване на подкана за ново заглавие на текущия терминал.

command-prompt-tab-title = Промени заглавието на раздела…
    .description = Показване на подкана за ново заглавие на текущия раздел.

command-prompt-window-title = Промени заглавието на прозореца…

command-new-split-left = Раздели наляво
    .description = Разделяне на терминала наляво.

command-new-split-right = Раздели надясно
    .description = Разделяне на терминала надясно.

command-new-split-up = Раздели нагоре
    .description = Разделяне на терминала нагоре.

command-new-split-down = Раздели надолу
    .description = Разделяне на терминала надолу.

command-goto-split-previous = Фокусиране на предишното разделяне
    .description = Фокусиране на предишното разделяне, ако има такова.

command-goto-split-next = Фокусиране на следващото разделяне
    .description = Фокусиране на следващото разделяне, ако има такова.

command-goto-split-left = Фокусиране на разделянето отляво
    .description = Фокусиране на разделянето отляво, ако съществува.

command-goto-split-right = Фокусиране на разделянето отдясно
    .description = Фокусиране на разделянето отдясно, ако съществува.

command-goto-split-up = Фокусиране на разделянето отгоре
    .description = Фокусиране на разделянето отгоре, ако съществува.

command-goto-split-down = Фокусиране на разделянето отдолу
    .description = Фокусиране на разделянето отдолу, ако съществува.

command-goto-window-previous = Фокусиране на предишния прозорец
    .description = Фокусиране на предишния прозорец, ако има такъв.

command-goto-window-next = Фокусиране на следващия прозорец
    .description = Фокусиране на следващия прозорец, ако има такъв.

command-toggle-split-zoom = Превключване на увеличението на разделянето
    .description = Превключване на увеличението на текущото разделяне.

command-toggle-readonly = Превключване на режима само за четене
    .description = Превключване на режима само за четене за текущия терминал.

command-equalize-splits = Изравняване на разделянията
    .description = Изравняване на размера на всички разделяния.

command-reset-window-size = Възстановяване на размера на прозореца
    .description = Възстановяване на размера на прозореца до стойността по подразбиране.

command-inspector-toggle = Превключване на инспектора
    .description = Превключване на инспектора.

command-show-gtk-inspector = Показване на GTK инспектора
    .description = Показване на GTK инспектора.

command-show-on-screen-keyboard = Показване на екранната клавиатура
    .description = Показване на екранната клавиатура, ако е налична.

command-open-config-os-open = Отваряне на конфигурацията с редактора на операционната система
    .description = Отваряне на конфигурационния файл с редактора по подразбиране на операционната система.

command-open-config-new-window = Отваряне на конфигурацията в нов терминален прозорец
    .description = Отваряне на конфигурационния файл в нов прозорец чрез $EDITOR или $VISUAL.

command-reload-config = Презареждане на конфигурацията
    .description = Презареждане на конфигурационния файл.

command-close-surface = Затваряне на терминала
    .description = Затваряне на текущия терминал.

command-close-tab-this = Затвори раздел
    .description = Затваряне на текущия раздел.

command-close-tab-other = Затваряне на другите раздели
    .description = Затваряне на всички раздели в този прозорец освен текущия.

command-close-tab-right = Затваряне на разделите отдясно
    .description = Затваряне на всички раздели вдясно от текущия.

command-close-window = Затвори прозорец
    .description = Затваряне на текущия прозорец.

command-close-all-windows = Затваряне на всички прозорци
    .description = Затваряне на всички прозорци.

command-toggle-maximize = Превключване на максимизирането
    .description = Превключване на максимизираното състояние на текущия прозорец.

command-toggle-fullscreen = Превключване на цял екран
    .description = Превключване на състоянието на цял екран на текущия прозорец.

command-toggle-window-decorations = Превключване на декорациите на прозореца
    .description = Показване или скриване на декорациите на прозореца.

command-toggle-window-float-on-top = Превключване на задържането на прозореца най-отгоре
    .description = Превключване дали текущият прозорец да остава над всички останали прозорци.

command-toggle-secure-input = Превключване на защитеното въвеждане
    .description = Превключване на режима за защитено въвеждане.

command-toggle-mouse-reporting = Превключване на предаването на събития от мишката
    .description = Превключване дали събитията от мишката да се предават на приложенията в терминала.

command-toggle-background-opacity = Превключване на прозрачността на фона
    .description = Превключване между прозрачен и непрозрачен фон за прозорец, стартиран с прозрачен фон.

command-check-for-updates = Проверка за обновления
    .description = Проверка за обновления на приложението.

command-undo = Отмяна
    .description = Отмяна на последното действие.

command-redo = Повтаряне
    .description = Повтаряне на последното отменено действие.

command-quit = Изход
    .description = Излизане от приложението.

command-text-ghost =
    .description = Добавете малко { -app-name } в терминала си.
