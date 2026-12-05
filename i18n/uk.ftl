### Ukrainian translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Danylo Zalizchuk <danilmail0110@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Розробники { -app-name }

global-keybind-unavailable = Глобальна привʼязка клавіш недоступна
    .revoked = Дана привʼязка клавіш відкликана системою.
    .denied = Дана привʼязка клавіш відхилена системою.

export-io-events-dialog = Експортувати події введення/виведення терміналу
    .accept = Експортувати
    .cancel = Скасувати

config-editor-window-title = Редагування файлу налаштувань { $path }

clipboard-confirm-dialog = Надати доступ до буфера обміну
    .deny = Заборонити
    .allow = Дозволити
    .write-body = Програма намагається записати дані до буфера обміну. Нижче наведено вміст буфера обміну.
    .read-body = Програма намагається прочитати дані з буфера обміну. Нижче наведено вміст буфера обміну.
    .unsafe-paste-heading = Увага: потенційно небезпечна вставка
    .unsafe-paste-body = Вставка цього тексту в термінал може бути небезпечною, оскільки, схоже, можуть бути виконані деякі команди.
    .remember = Запамʼятати вибір для цієї панелі
    .remember-hint = Перезавантажте налаштування, щоб показати це повідомлення знову

close-confirm-dialog =
    { $target ->
        [app] Вийти з { -app-name }?
        [tab] Закрити вкладку?
        [window] Закрити вікно?
       *[surface] Закрити панель?
    }
    .body =
        { $target ->
            [app] Всі сесії терміналу будуть завершені.
            [tab] Всі сесії терміналу в цій вкладці будуть завершені.
            [window] Всі сесії терміналу в цьому вікні будуть завершені.
           *[surface] Процес, що виконується в цій панелі, буде завершено.
        }
    .cancel = Скасувати
    .close = Закрити

command-palette =
    .placeholder = Виконати команду…

command-finished-notification =
    .finished = Команда завершилась
    .succeeded = Команда завершилась успішно
    .failed = Команда завершилась з помилкою

child-exited-banner =
    .succeeded = Команда завершилась успішно
    .failed = Команда завершилась з помилкою
    .close = Закрити

config-errors-dialog = Помилки налаштування
    .body = Виявлено одну або декілька помилок налаштування. Будь ласка, перегляньте помилки нижче та перезавантажте налаштування або проігноруйте ці помилки.
    .ignore = Ігнорувати
    .reload = Перезавантажити налаштування

debug-warning = ⚠️ Ви використовуєте збірку { -app-name } для налагодження! Швидкодія буде нижчою.

inspector-window = { -app-name }: Інспектор терміналу

search-overlay =
    .placeholder = Знайти…
    .previous = Попередній збіг
    .next = Наступний збіг
    .close = Закрити

surface-error-page = Халепа.
    .description = Не вдалося отримати контекст OpenGL для відображення.

surface-read-only = Лише читання
    .tooltip = Цей термінал працює в режимі «лише читання». Можна переглядати, виділяти та прокручувати вміст, але події введення не передаватимуться до запущеної програми.

surface-context-menu =
    .copy = Скопіювати
    .paste = Вставити
    .notify-on-next-command-finish = Сповістити про завершення наступної команди
    .clear = Очистити
    .reset = Скинути
    .split = Панель
    .change-title = Змінити заголовок…
    .split-up = Нова панель зверху
    .split-down = Нова панель знизу
    .split-left = Нова панель ліворуч
    .split-right = Нова панель праворуч
    .close-split = Закрити панель
    .tab = Вкладка
    .change-tab-title = Змінити заголовок вкладки…
    .new-tab = Нова вкладка
    .close-tab = Закрити вкладку
    .window = Вікно
    .change-window-title = Змінити заголовок вікна…
    .new-window = Нове вікно
    .close-window = Закрити вікно
    .config = Налаштування
    .open-config = Відкрити налаштування в системному редакторі
    .open-config-new-window = Відкрити налаштування в новому вікні
    .reload-config = Перезавантажити налаштування

tab-color-dialog =
    .cancel = Скасувати

title-dialog =
    { $target ->
        [tab] Змінити заголовок вкладки
        [window] Змінити заголовок вікна
       *[surface] Змінити заголовок терміналу
    }
    .body = Залиште порожнім, щоб відновити заголовок за замовчуванням.
    .cancel = Скасувати
    .ok = ОК

window-header =
    .new-tab = Нова вкладка
    .new-split = Нова панель
    .view-open-tabs = Переглянути відкриті вкладки
    .main-menu = Головне меню

window-toast =
    .config-reloaded = Налаштування перезавантажено
    .copied = Скопійовано до буфера обміну
    .cleared = Буфер обміну очищено

window-split-menu =
    .split-up = Нова панель зверху
    .split-down = Нова панель знизу
    .split-left = Нова панель ліворуч
    .split-right = Нова панель праворуч

window-main-menu =
    .copy = Скопіювати
    .paste = Вставити
    .change-window-title = Змінити заголовок вікна…
    .new-window = Нове вікно
    .close-window = Закрити вікно
    .change-tab-title = Змінити заголовок вкладки…
    .new-tab = Нова вкладка
    .close-tab = Закрити вкладку
    .split = Панель
    .change-title = Змінити заголовок…
    .split-up = Нова панель зверху
    .split-down = Нова панель знизу
    .split-left = Нова панель ліворуч
    .split-right = Нова панель праворуч
    .clear = Очистити
    .reset = Скинути
    .command-palette = Палітра команд
    .terminal-inspector = Інспектор терміналу
    .config = Налаштування
    .open-config = Відкрити налаштування в системному редакторі
    .open-config-new-window = Відкрити налаштування в новому вікні
    .reload-config = Перезавантажити налаштування
    .about = Про { -app-name }
    .quit = Вийти

window-tab-menu =
    .change-tab-title = Змінити заголовок вкладки…

command-reset = Скинути термінал
    .description = Скинути стан терміналу.

command-copy-to-clipboard-mixed = Скопіювати до буфера обміну
    .description = Скопіювати виділений текст до буфера обміну в звичайному і форматованому виглядах одночасно.

command-copy-to-clipboard-plain = Скопіювати виділене до буфера обміну як звичайний текст
    .description = Скопіювати виділений текст до буфера обміну як звичайний текст.

command-copy-to-clipboard-vt = Скопіювати виділене до буфера обміну як ANSI-послідовності
    .description = Скопіювати виділений текст до буфера обміну як ANSI-послідовності.

command-copy-to-clipboard-html = Скопіювати виділене до буфера обміну у форматі HTML
    .description = Скопіювати виділений текст до буфера обміну у форматі HTML.

command-copy-url-to-clipboard = Скопіювати URL до буфера обміну
    .description = Скопіювати URL під вказівником до буфера обміну.

command-copy-title-to-clipboard = Скопіювати заголовок терміналу до буфера обміну
    .description = Скопіювати заголовок терміналу до буфера обміну. Якщо заголовку немає, то нічого не відбудеться.

command-paste-from-clipboard = Вставити з буфера обміну
    .description = Вставити вміст головного буфера обміну.

command-paste-from-selection = Вставити виділене
    .description = Вставити вміст буфера виділення.

command-start-search = Шукати
    .description = Почати пошук, якщо активного пошуку ще немає.

command-search-selection = Шукати виділене
    .description = Почати пошук виділеного тексту.

command-end-search = Завершити пошук
    .description = Завершити поточний пошук і сховати елементи інтерфейсу.

command-navigate-search-next = Наступна знахідка
    .description = Перейти до наступної знахідки, якщо така є.

command-navigate-search-previous = Попередня знахідка
    .description = Перейти до попередньої знахідки, якщо така є.

command-increase-font-size = Збільшити розмір шрифту
    .description = Збільшити розмір шрифту на 1 пункт.

command-decrease-font-size = Зменшити розмір шрифту
    .description = Зменшити розмір шрифту на 1 пункт.

command-reset-font-size = Скинути розмір шрифту
    .description = Скинути розмір шрифту до значення за замовчуванням.

command-clear-screen = Очистити екран
    .description = Очистити екран і буфер прокручування.

command-select-all = Вибрати все
    .description = Вибрати весь текст на екрані.

command-scroll-to-top = Прокрутити до початку
    .description = Прокрутити до початку екрана.

command-scroll-to-bottom = Прокрутити до кінця
    .description = Прокрутити до кінця екрана.

command-scroll-to-selection = Прокрутити до виділеного
    .description = Прокрутити до виділеного тексту.

command-scroll-page-up = Прокрутити сторінку догори
    .description = Прокрутити екран на сторінку догори.

command-scroll-page-down = Прокрутити сторінку донизу
    .description = Прокрутити екран на сторінку донизу.

command-write-screen-file-copy = Зберегти екран до файлу і скопіювати шлях
    .description = Зберегти вміст екрана до тимчасового файлу і скопіювати шлях до файлу до буфера обміну.

command-write-screen-file-paste = Зберегти екран до файлу і вставити шлях
    .description = Зберегти вміст екрана до тимчасового файлу і вставити шлях до файлу.

command-write-screen-file-open = Зберегти екран до файлу і відкрити файл
    .description = Зберегти вміст екрана до тимчасового файлу і відкрити файл.

command-write-screen-file-copy-html = Зберегти екран у форматі HTML до файлу і скопіювати шлях
    .description = Зберегти вміст екрана у форматі HTML до тимчасового файлу і скопіювати шлях до файлу до буфера обміну.

command-write-screen-file-paste-html = Зберегти екран у форматі HTML до файлу і вставити шлях
    .description = Зберегти вміст екрана у форматі HTML до тимчасового файлу і вставити шлях до файлу.

command-write-screen-file-open-html = Зберегти екран у форматі HTML до файлу і відкрити файл
    .description = Зберегти вміст екрана у форматі HTML до тимчасового файлу і відкрити файл.

command-write-screen-file-copy-vt = Зберегти екран як ANSI-послідовності до файлу і скопіювати шлях
    .description = Зберегти вміст екрана як ANSI-послідовності до тимчасового файлу і скопіювати шлях до файлу до буфера обміну.

command-write-screen-file-paste-vt = Зберегти екран як ANSI-послідовності до файлу і вставити шлях
    .description = Зберегти вміст екрана як ANSI-послідовності до тимчасового файлу і вставити шлях до файлу.

command-write-screen-file-open-vt = Зберегти екран як ANSI-послідовності до файлу і відкрити файл
    .description = Зберегти вміст екрана як ANSI-послідовності до тимчасового файлу і відкрити файл.

command-write-selection-file-copy = Зберегти виділене до файлу і скопіювати шлях
    .description = Зберегти виділене до тимчасового файлу і скопіювати шлях до файлу до буфера обміну.

command-write-selection-file-paste = Зберегти виділене до файлу і вставити шлях
    .description = Зберегти виділене до тимчасового файлу і вставити шлях до файлу.

command-write-selection-file-open = Зберегти виділене до файлу і відкрити файл
    .description = Зберегти виділене до тимчасового файлу і відкрити файл.

command-write-selection-file-copy-html = Зберегти виділене у форматі HTML до файлу і скопіювати шлях
    .description = Зберегти виділене у форматі HTML до тимчасового файлу і скопіювати шлях до файлу до буфера обміну.

command-write-selection-file-paste-html = Зберегти виділене у форматі HTML до файлу і вставити шлях
    .description = Зберегти виділене у форматі HTML до тимчасового файлу і вставити шлях до файлу.

command-write-selection-file-open-html = Зберегти виділене у форматі HTML до файлу і відкрити файл
    .description = Зберегти виділене у форматі HTML до тимчасового файлу і відкрити файл.

command-write-selection-file-copy-vt = Зберегти виділене як ANSI-послідовності до файлу і скопіювати шлях
    .description = Зберегти виділене як ANSI-послідовності до тимчасового файлу і скопіювати шлях до файлу до буфера обміну.

command-write-selection-file-paste-vt = Зберегти виділене як ANSI-послідовності до файлу і вставити шлях
    .description = Зберегти виділене як ANSI-послідовності до тимчасового файлу і вставити шлях до файлу.

command-write-selection-file-open-vt = Зберегти виділене як ANSI-послідовності до файлу і відкрити файл
    .description = Зберегти виділене як ANSI-послідовності до тимчасового файлу і відкрити файл.

command-new-window = Нове вікно
    .description = Створити нове вікно.

command-new-tab = Нова вкладка
    .description = Створити нову вкладку.

command-move-tab-left = Пересунути вкладку ліворуч
    .description = Пересунути поточну вкладку ліворуч.

command-move-tab-right = Пересунути вкладку праворуч
    .description = Пересунути поточну вкладку праворуч.

command-move-tab-to-new-window = Винести вкладку до нового вікна
    .description = Винести поточну вкладку до нового вікна.

command-toggle-tab-overview = Перемкнути огляд вкладок
    .description = Перемкнути огляд вкладок.

command-prompt-surface-title = Змінити заголовок терміналу…
    .description = Спитати новий заголовок для поточного терміналу.

command-prompt-tab-title = Змінити заголовок вкладки…
    .description = Спитати новий заголовок для поточної вкладки.

command-prompt-window-title = Змінити заголовок вікна…

command-new-split-left = Нова панель ліворуч
    .description = Створити нову панель ліворуч.

command-new-split-right = Нова панель праворуч
    .description = Створити нову панель праворуч.

command-new-split-up = Нова панель зверху
    .description = Створити нову панель зверху.

command-new-split-down = Нова панель знизу
    .description = Створити нову панель знизу.

command-goto-split-previous = Перейти до попередньої панелі
    .description = Перейти до попередньої панелі, якщо така є.

command-goto-split-next = Перейти до наступної панелі
    .description = Перейти до наступної панелі, якщо така є.

command-goto-split-left = Перейти до панелі ліворуч
    .description = Перейти до панелі ліворуч, якщо така є.

command-goto-split-right = Перейти до панелі праворуч
    .description = Перейти до панелі праворуч, якщо така є.

command-goto-split-up = Перейти до панелі зверху
    .description = Перейти до панелі зверху, якщо така є.

command-goto-split-down = Перейти до панелі знизу
    .description = Перейти до панелі знизу, якщо така є.

command-goto-window-previous = Перейти до попереднього вікна
    .description = Перейти до попереднього вікна, якщо таке є.

command-goto-window-next = Перейти до наступного вікна
    .description = Перейти до наступного вікна, якщо таке є.

command-toggle-split-zoom = Перемкнути масштабування панелі
    .description = Перемкнути режим масштабування поточної панелі.

command-toggle-readonly = Перемкнути режим «лише читання»
    .description = Перемкнути режим «лише читання» для поточної панелі.

command-equalize-splits = Вирівняти панелі
    .description = Вирівняти розміри всіх панелей.

command-reset-window-size = Скинути розмір вікна
    .description = Скинути розмір вікна до значення за замовчуванням.

command-inspector-toggle = Перемкнути термінальний інспектор
    .description = Перемкнути термінальний інспектор.

command-show-gtk-inspector = Показати інспектор GTK
    .description = Показати інспектор GTK.

command-show-on-screen-keyboard = Показати екранну клавіатуру
    .description = Показати екранну клавіатуру, якщо така є.

command-open-config-os-open = Відкрити налаштування в системному редакторі
    .description = Відкрити файл налаштувань у системному редакторі за замовчуванням.

command-open-config-new-window = Відкрити налаштування в новому вікні
    .description = Відкрити файл налаштувань в новому вікні за допомогою $EDITOR або $VISUAL.

command-reload-config = Перезавантажити налаштування
    .description = Перезавантажити файл налаштувань.

command-close-surface = Закрити термінал
    .description = Закрити поточний термінал.

command-close-tab-this = Закрити вкладку
    .description = Закрити поточну вкладку.

command-close-tab-other = Закрити інші вкладки
    .description = Закрити всі вкладки в цьому вікні, окрім поточної.

command-close-tab-right = Закрити вкладки праворуч
    .description = Закрити всі вкладки праворуч поточної.

command-close-window = Закрити вікно
    .description = Закрити поточне вікно.

command-close-all-windows = Закрити всі вікна
    .description = Закрити всі вікна.

command-toggle-maximize = Перемкнути розгортання
    .description = Перемкнути розгортання поточного вікна.

command-toggle-fullscreen = Перемкнути повноекранний режим
    .description = Перемкнути повноекранний режим поточного вікна.

command-toggle-window-decorations = Перемкнути оформлення вікон
    .description = Перемкнути оформлення вікон.

command-toggle-window-float-on-top = Перемкнути режим «поверх інших вікон»
    .description = Перемкнути режим «поверх інших вікон» для поточного вікна.

command-toggle-secure-input = Перемкнути безпечне введення
    .description = Перемкнути режим безпечного введення.

command-toggle-mouse-reporting = Перемкнути передавання подій миші
    .description = Перемкнути передавання подій миші до термінальних застосунків.

command-toggle-background-opacity = Перемкнути непрозорість фону
    .description = Перемкнути непрозорість фону вікна, фон якого спочатку був прозорим.

command-check-for-updates = Перевірити наявність оновлень
    .description = Перевірити наявність оновлень застосунку.

command-undo = Скасувати
    .description = Скасувати останню дію.

command-redo = Повторити
    .description = Повторити останню скасовану дію.

command-quit = Вийти
    .description = Вийти із застосунку.

command-text-ghost =
    .description = Вставити маленького { -app-name } у ваш термінал.
