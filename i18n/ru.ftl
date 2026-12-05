### Russian translations for com.mitchellh.ghostty package
### Русские переводы для пакета com.mitchellh.ghostty.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### blackzeshi <sergey_zhuzhgov@mail.ru>, 2025.
### Ivan Bastrakov <bastaynav@proton.me>, 2025.
### derVedro и зайчатки разума <dervedro@googlemail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Разработчики { -app-name }

global-keybind-unavailable = Глобальное сочетание клавиш недоступно
    .revoked = Сочетание клавиш было отозвано системой.
    .denied = Сочетание клавиш было отклонено системой.

export-io-events-dialog = Экспортировать события ввода-вывода терминала
    .accept = Экспортировать
    .cancel = Отмена

config-editor-window-title = Редактирование файла конфигурации { $path }

clipboard-confirm-dialog = Разрешить доступ к буферу обмена
    .deny = Отклонить
    .allow = Разрешить
    .write-body = Приложение пытается записать данные в буфер обмена. Текущее содержимое буфера обмена показано ниже.
    .read-body = Приложение пытается прочитать данные из буфера обмена. Его содержимое показано ниже.
    .unsafe-paste-heading = Внимание! Потенциально небезопасная вставка
    .unsafe-paste-body = Вставка этого текста в терминал может быть опасна: есть риск автоматического выполнения команд.
    .remember = Запомнить выбор для этой области
    .remember-hint = Перезагрузите конфигурацию, чтобы снова увидеть это сообщение

close-confirm-dialog =
    { $target ->
        [app] Выйти из { -app-name }?
        [tab] Закрыть вкладку?
        [window] Закрыть окно?
       *[surface] Закрыть область?
    }
    .body =
        { $target ->
            [app] Все сессии терминала будут завершены.
            [tab] Все сессии терминала в этой вкладке будут завершены.
            [window] Все сессии терминала в этом окне будут завершены.
           *[surface] Процесс, работающий в этой области, будет завершён.
        }
    .cancel = Отмена
    .close = Закрыть

command-palette =
    .placeholder = Выполнить команду…

command-finished-notification =
    .finished = Команда завершилась
    .succeeded = Команда выполнена успешно
    .failed = Команда завершилась с ошибкой

child-exited-banner =
    .succeeded = Команда выполнена успешно
    .failed = Команда завершилась с ошибкой
    .close = Закрыть

config-errors-dialog = Ошибки конфигурации
    .body = В конфигурации обнаружены перечисленные ниже ошибки. При необходимости исправьте их, а затем перезагрузите конфигурацию.
    .ignore = Игнорировать
    .reload = Перезагрузить конфигурацию

debug-warning = ⚠️ Вы запустили отладочную сборку { -app-name }! Это может влиять на производительность.

inspector-window = { -app-name }: Инспектор терминала

search-overlay =
    .placeholder = Найти…
    .previous = Предыдущий результат
    .next = Следующий результат
    .close = Закрыть

surface-error-page = Ой!
    .description = Не удалось получить доступ к контексту OpenGL для отрисовки.

surface-read-only = Режим только для чтения
    .tooltip = Терминал работает в режиме только для чтения: его содержимое можно прокручивать и выделять, но запущенное приложение не будет получать события ввода.

surface-context-menu =
    .copy = Скопировать
    .paste = Вставить
    .notify-on-next-command-finish = Сообщить о завершении команды
    .clear = Очистить
    .reset = Сбросить
    .split = Область
    .change-title = Переименовать область…
    .split-up = Разделить вверх
    .split-down = Разделить вниз
    .split-left = Разделить влево
    .split-right = Разделить вправо
    .close-split = Закрыть область
    .tab = Вкладка
    .change-tab-title = Переименовать вкладку…
    .new-tab = Новая вкладка
    .close-tab = Закрыть вкладку
    .window = Окно
    .change-window-title = Переименовать окно…
    .new-window = Новое окно
    .close-window = Закрыть окно
    .config = Конфигурация
    .open-config = Открыть конфигурацию в системном редакторе
    .open-config-new-window = Открыть конфигурацию в новом окне
    .reload-config = Перезагрузить конфигурацию

tab-color-dialog =
    .cancel = Отмена

title-dialog =
    { $target ->
        [tab] Переименовать вкладку
        [window] Переименовать окно
       *[surface] Переименовать терминал
    }
    .body = Оставьте поле пустым, чтобы вернуть заголовок по умолчанию.
    .cancel = Отмена
    .ok = ОК

window-header =
    .new-tab = Новая вкладка
    .new-split = Новая область
    .view-open-tabs = Просмотреть открытые вкладки
    .main-menu = Главное меню

window-toast =
    .config-reloaded = Конфигурация перезагружена
    .copied = Скопировано в буфер обмена
    .cleared = Буфер обмена очищен

window-split-menu =
    .split-up = Разделить вверх
    .split-down = Разделить вниз
    .split-left = Разделить влево
    .split-right = Разделить вправо

window-main-menu =
    .copy = Скопировать
    .paste = Вставить
    .change-window-title = Переименовать окно…
    .new-window = Новое окно
    .close-window = Закрыть окно
    .change-tab-title = Переименовать вкладку…
    .new-tab = Новая вкладка
    .close-tab = Закрыть вкладку
    .split = Область
    .change-title = Переименовать область…
    .split-up = Разделить вверх
    .split-down = Разделить вниз
    .split-left = Разделить влево
    .split-right = Разделить вправо
    .clear = Очистить
    .reset = Сбросить
    .command-palette = Палитра команд
    .terminal-inspector = Инспектор терминала
    .config = Конфигурация
    .open-config = Открыть конфигурацию в системном редакторе
    .open-config-new-window = Открыть конфигурацию в новом окне
    .reload-config = Перезагрузить конфигурацию
    .about = О { -app-name }
    .quit = Выход

window-tab-menu =
    .change-tab-title = Переименовать вкладку…

command-reset = Сбросить терминал
    .description = Вернуть терминал в исходное состояние.

command-copy-to-clipboard-mixed = Скопировать в буфер обмена
    .description = Скопировать выделенный текст в буфер обмена в обычном и в форматированном виде.

command-copy-to-clipboard-plain = Скопировать выделение как обычный текст в буфер обмена
    .description = Скопировать выделенный текст как обычный текст в буфер обмена.

command-copy-to-clipboard-vt = Скопировать выделение как ANSI в буфер обмена
    .description = Скопировать выделенный текст как управляющие последовательности ANSI в буфер обмена.

command-copy-to-clipboard-html = Скопировать выделение как HTML в буфер обмена
    .description = Скопировать выделенный текст как HTML в буфер обмена.

command-copy-url-to-clipboard = Скопировать URL в буфер обмена
    .description = Скопировать URL под курсором в буфер обмена.

command-copy-title-to-clipboard = Скопировать заголовок терминала в буфер обмена
    .description = Скопировать заголовок терминала в буфер обмена. Если заголовок не задан, ничего не произойдёт.

command-paste-from-clipboard = Вставить из буфера обмена
    .description = Вставить содержимое основного буфера обмена.

command-paste-from-selection = Вставить выделенное
    .description = Вставить содержимое буфера выделения.

command-start-search = Начать поиск
    .description = Начать поиск, если он ещё не активен.

command-search-selection = Искать выделенное
    .description = Начать поиск выделенного текста.

command-end-search = Завершить поиск
    .description = Завершить текущий поиск и скрыть элементы интерфейса.

command-navigate-search-next = Следующий результат поиска
    .description = Перейти к следующему результату поиска.

command-navigate-search-previous = Предыдущий результат поиска
    .description = Перейти к предыдущему результату поиска.

command-increase-font-size = Увеличить размер шрифта
    .description = Увеличить размер шрифта на 1 пункт.

command-decrease-font-size = Уменьшить размер шрифта
    .description = Уменьшить размер шрифта на 1 пункт.

command-reset-font-size = Сбросить размер шрифта
    .description = Вернуть размер шрифта по умолчанию.

command-clear-screen = Очистить экран
    .description = Очистить экран и историю вывода.

command-select-all = Выделить всё
    .description = Выделить весь текст вывода.

command-scroll-to-top = Прокрутить в начало
    .description = Прокрутить в начало вывода.

command-scroll-to-bottom = Прокрутить в конец
    .description = Прокрутить в конец вывода.

command-scroll-to-selection = Прокрутить к выделению
    .description = Прокрутить к выделенному тексту.

command-scroll-page-up = Прокрутить на страницу вверх
    .description = Прокрутить на одну страницу вверх.

command-scroll-page-down = Прокрутить на страницу вниз
    .description = Прокрутить на одну страницу вниз.

command-write-screen-file-copy = Скопировать вывод во временный файл и скопировать путь
    .description = Скопировать весь вывод во временный файл и скопировать путь к нему в буфер обмена.

command-write-screen-file-paste = Скопировать вывод во временный файл и вставить путь
    .description = Скопировать весь вывод во временный файл и вставить путь к файлу.

command-write-screen-file-open = Скопировать вывод во временный файл и открыть
    .description = Скопировать весь вывод во временный файл и открыть его.

command-write-screen-file-copy-html = Скопировать вывод как HTML во временный файл и скопировать путь
    .description = Скопировать весь вывод как HTML во временный файл и скопировать путь к нему в буфер обмена.

command-write-screen-file-paste-html = Скопировать вывод как HTML во временный файл и вставить путь
    .description = Скопировать весь вывод как HTML во временный файл и вставить путь к файлу.

command-write-screen-file-open-html = Скопировать вывод как HTML во временный файл и открыть
    .description = Скопировать весь вывод как HTML во временный файл и открыть его.

command-write-screen-file-copy-vt = Скопировать вывод как ANSI во временный файл и скопировать путь
    .description = Скопировать весь вывод как управляющие последовательности ANSI во временный файл и скопировать путь к нему в буфер обмена.

command-write-screen-file-paste-vt = Скопировать вывод как ANSI во временный файл и вставить путь
    .description = Скопировать весь вывод как управляющие последовательности ANSI во временный файл и вставить путь к файлу.

command-write-screen-file-open-vt = Скопировать вывод как ANSI во временный файл и открыть
    .description = Скопировать весь вывод как управляющие последовательности ANSI во временный файл и открыть его.

command-write-selection-file-copy = Скопировать выделение во временный файл и скопировать путь
    .description = Скопировать выделение во временный файл и скопировать путь к нему в буфер обмена.

command-write-selection-file-paste = Скопировать выделение во временный файл и вставить путь
    .description = Скопировать выделение во временный файл и вставить путь к файлу.

command-write-selection-file-open = Скопировать выделение во временный файл и открыть
    .description = Скопировать выделение во временный файл и открыть его.

command-write-selection-file-copy-html = Скопировать выделение как HTML во временный файл и скопировать путь
    .description = Скопировать выделение как HTML во временный файл и скопировать путь к нему в буфер обмена.

command-write-selection-file-paste-html = Скопировать выделение как HTML во временный файл и вставить путь
    .description = Скопировать выделение как HTML во временный файл и вставить путь к файлу.

command-write-selection-file-open-html = Скопировать выделение как HTML во временный файл и открыть
    .description = Скопировать выделение как HTML во временный файл и открыть его.

command-write-selection-file-copy-vt = Скопировать выделение как ANSI во временный файл и скопировать путь
    .description = Скопировать выделение как управляющие последовательности ANSI во временный файл и скопировать путь к нему в буфер обмена.

command-write-selection-file-paste-vt = Скопировать выделение как ANSI во временный файл и вставить путь
    .description = Скопировать выделение как управляющие последовательности ANSI во временный файл и вставить путь к файлу.

command-write-selection-file-open-vt = Скопировать выделение как ANSI во временный файл и открыть
    .description = Скопировать выделение как управляющие последовательности ANSI во временный файл и открыть его.

command-new-window = Новое окно
    .description = Открыть новое окно.

command-new-tab = Новая вкладка
    .description = Открыть новую вкладку.

command-move-tab-left = Переместить вкладку влево
    .description = Переместить текущую вкладку влево.

command-move-tab-right = Переместить вкладку вправо
    .description = Переместить текущую вкладку вправо.

command-move-tab-to-new-window = Переместить вкладку в новое окно
    .description = Переместить текущую вкладку в новое окно.

command-toggle-tab-overview = Переключить обзор вкладок
    .description = Показать или скрыть обзор вкладок.

command-prompt-surface-title = Переименовать терминал…
    .description = Изменить заголовок текущего терминала.

command-prompt-tab-title = Переименовать вкладку…
    .description = Изменить заголовок текущей вкладки.

command-prompt-window-title = Переименовать окно…

command-new-split-left = Разделить влево
    .description = Разделить терминал влево.

command-new-split-right = Разделить вправо
    .description = Разделить терминал вправо.

command-new-split-up = Разделить вверх
    .description = Разделить терминал вверх.

command-new-split-down = Разделить вниз
    .description = Разделить терминал вниз.

command-goto-split-previous = Перейти к предыдущей области
    .description = Перейти к предыдущей области.

command-goto-split-next = Перейти к следующей области
    .description = Перейти к следующей области.

command-goto-split-left = Перейти к области слева
    .description = Перейти к области слева.

command-goto-split-right = Перейти к области справа
    .description = Перейти к области справа.

command-goto-split-up = Перейти к области сверху
    .description = Перейти к области сверху.

command-goto-split-down = Перейти к области снизу
    .description = Перейти к области снизу.

command-goto-window-previous = Перейти к предыдущему окну
    .description = Перейти к предыдущему окну.

command-goto-window-next = Перейти к следующему окну
    .description = Перейти к следующему окну.

command-toggle-split-zoom = Переключить полнооконный режим области
    .description = Развернуть область на всё окно или вернуть её прежний размер.

command-toggle-readonly = Переключить режим только для чтения
    .description = Включить или отключить режим только для чтения для текущей области.

command-equalize-splits = Выровнять области
    .description = Выровнять размеры всех областей по сетке.

command-reset-window-size = Сбросить размер окна
    .description = Вернуть размер окна по умолчанию.

command-inspector-toggle = Переключить инспектор
    .description = Показать или скрыть инспектор.

command-show-gtk-inspector = Показать инспектор GTK
    .description = Показать инспектор GTK.

command-show-on-screen-keyboard = Показать экранную клавиатуру
    .description = Показать экранную клавиатуру, если она доступна.

command-open-config-os-open = Открыть конфигурацию в системном редакторе
    .description = Открыть файл конфигурации в редакторе по умолчанию.

command-open-config-new-window = Открыть конфигурацию в новом окне терминала
    .description = Открыть файл конфигурации в новом окне с помощью $EDITOR или $VISUAL.

command-reload-config = Перезагрузить конфигурацию
    .description = Перезагрузить файл конфигурации.

command-close-surface = Закрыть терминал
    .description = Закрыть текущий терминал.

command-close-tab-this = Закрыть вкладку
    .description = Закрыть текущую вкладку.

command-close-tab-other = Закрыть другие вкладки
    .description = Закрыть все остальные вкладки в этом окне.

command-close-tab-right = Закрыть вкладки справа
    .description = Закрыть все вкладки справа от текущей.

command-close-window = Закрыть окно
    .description = Закрыть текущее окно.

command-close-all-windows = Закрыть все окна
    .description = Закрыть все окна.

command-toggle-maximize = Переключить развёрнутый режим окна
    .description = Развернуть текущее окно или вернуть прежний размер.

command-toggle-fullscreen = Переключить полноэкранный режим
    .description = Показать текущее окно во весь экран или вернуть прежний размер.

command-toggle-window-decorations = Переключить оформление окна
    .description = Показать или скрыть оформление окна.

command-toggle-window-float-on-top = Переключить режим поверх всех окон
    .description = Закрепить окно поверх остальных или снять закрепление.

command-toggle-secure-input = Переключить защищённый ввод
    .description = Включить или отключить режим защищённого ввода.

command-toggle-mouse-reporting = Переключить передачу событий мыши
    .description = Разрешить или запретить передачу событий мыши терминальным приложениям.

command-toggle-background-opacity = Переключить прозрачность фона
    .description = Изменить прозрачность у изначально прозрачного окна.

command-check-for-updates = Проверить обновления
    .description = Проверить наличие обновлений приложения.

command-undo = Отменить
    .description = Отменить последнее действие.

command-redo = Повторить
    .description = Повторить последнее отменённое действие.

command-quit = Выход
    .description = Выйти из приложения.

command-text-ghost =
    .description = Вставить в терминал маленького { -app-name }.
