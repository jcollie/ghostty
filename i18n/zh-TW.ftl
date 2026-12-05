### Traditional Chinese (Taiwan) translation for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Peter Dave Hello <hsu@peterdavehello.org>, 2025.
### Yi-Jyun Pan <me@pan93.com>, 2025.
### Alang Hsu <alang.hsu@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } 開發者

global-keybind-unavailable = 無法使用全域按鍵綁定
    .revoked = 系統已撤銷此按鍵綁定。
    .denied = 系統已拒絕此按鍵綁定。

export-io-events-dialog = 匯出終端機 IO 事件
    .accept = 匯出
    .cancel = 取消

config-editor-window-title = 正在編輯設定檔 { $path }

clipboard-confirm-dialog = 授權存取剪貼簿
    .deny = 拒絕
    .allow = 允許
    .write-body = 有應用程式正嘗試寫入剪貼簿，目前的剪貼簿內容顯示如下。
    .read-body = 有應用程式正嘗試讀取剪貼簿，目前的剪貼簿內容顯示如下。
    .unsafe-paste-heading = 警告：可能有潛在安全風險的貼上操作
    .unsafe-paste-body = 將這段文字貼到終端機具有潛在風險，因為它看起來像是可能會被執行的命令。
    .remember = 記住此窗格的選擇
    .remember-hint = 重新載入設定以再次顯示此提示

close-confirm-dialog =
    { $target ->
        [app] 要結束 { -app-name } 嗎？
        [tab] 是否要關閉分頁？
        [window] 是否要關閉視窗？
       *[surface] 是否要關閉窗格？
    }
    .body =
        { $target ->
            [app] 所有終端機工作階段都將被終止。
            [tab] 此分頁中的所有終端機工作階段都將被終止。
            [window] 此視窗中的所有終端機工作階段都將被終止。
           *[surface] 此窗格中目前執行的處理程序將被終止。
        }
    .cancel = 取消
    .close = 關閉

command-palette =
    .placeholder = 執行命令…
    .focus = 切換焦點: { $title }
    .untitled = 未命名

command-finished-notification =
    .finished = 命令執行完成
    .succeeded = 命令執行成功
    .failed = 命令執行失敗

child-exited-banner =
    .succeeded = 命令執行成功
    .failed = 命令執行失敗
    .close = 關閉

config-errors-dialog = 設定錯誤
    .body = 發現有設定錯誤。請檢視以下錯誤，並重新載入設定或忽略這些錯誤。
    .ignore = 忽略
    .reload = 重新載入設定

debug-warning = ⚠️ 您正在執行 { -app-name } 的除錯版本！程式運作效能將會受到影響。

inspector-window = { -app-name }：終端機檢查工具

search-overlay =
    .placeholder = 尋找…
    .previous = 上一筆符合
    .next = 下一筆符合
    .close = 關閉

surface-error-page = 噢不。
    .description = 無法取得用於算繪的 OpenGL 上下文。

surface-read-only = 唯讀
    .tooltip = 本終端機目前處於唯讀模式。您仍可查看、選取及捲動內容，但不會傳送任何輸入事件至執行中的應用程式。

surface-context-menu =
    .copy = 複製
    .paste = 貼上
    .notify-on-next-command-finish = 下個命令完成時通知
    .clear = 清除
    .reset = 重設
    .split = 分割
    .change-title = 變更標題…
    .split-up = 向上分割
    .split-down = 向下分割
    .split-left = 向左分割
    .split-right = 向右分割
    .close-split = 關閉窗格
    .tab = 分頁
    .change-tab-title = 變更分頁標題…
    .new-tab = 開新分頁
    .close-tab = 關閉分頁
    .window = 視窗
    .change-window-title = 變更視窗標題…
    .new-window = 開新視窗
    .close-window = 關閉視窗
    .config = 設定
    .open-config = 使用作業系統編輯器開啟設定
    .open-config-new-window = 在新視窗中開啟設定
    .reload-config = 重新載入設定

tab-color-dialog = 分頁顏色
    .cancel = 取消
    .none = 無
    .blue = 藍色
    .teal = 青藍色
    .green = 綠色
    .yellow = 黃色
    .orange = 橘色
    .red = 紅色
    .pink = 粉紅色
    .purple = 紫色
    .slate = 藍灰色

title-dialog =
    { $target ->
        [tab] 變更分頁標題
        [window] 變更視窗標題
       *[surface] 變更終端機標題
    }
    .body = 留空即可還原為預設標題。
    .cancel = 取消
    .ok = 確定

window-header =
    .new-tab = 開新分頁
    .new-split = 新增窗格
    .view-open-tabs = 檢視已開啟的分頁
    .main-menu = 主選單

window-toast =
    .config-reloaded = 已重新載入設定
    .copied = 已複製到剪貼簿
    .cleared = 已清除剪貼簿

window-split-menu =
    .split-up = 向上分割
    .split-down = 向下分割
    .split-left = 向左分割
    .split-right = 向右分割

window-main-menu =
    .copy = 複製
    .paste = 貼上
    .change-window-title = 變更視窗標題…
    .new-window = 開新視窗
    .close-window = 關閉視窗
    .change-tab-title = 變更分頁標題…
    .new-tab = 開新分頁
    .close-tab = 關閉分頁
    .split = 分割
    .change-title = 變更標題…
    .split-up = 向上分割
    .split-down = 向下分割
    .split-left = 向左分割
    .split-right = 向右分割
    .clear = 清除
    .reset = 重設
    .command-palette = 命令面板
    .terminal-inspector = 終端機檢查工具
    .config = 設定
    .open-config = 使用作業系統編輯器開啟設定
    .open-config-new-window = 在新視窗中開啟設定
    .reload-config = 重新載入設定
    .about = 關於 { -app-name }
    .quit = 結束

window-tab-menu =
    .change-tab-title = 變更分頁標題…
    .change-tab-color = 變更分頁顏色…

command-reset = 重設終端機
    .description = 將終端機重設為初始狀態。

command-copy-to-clipboard-mixed = 複製到剪貼簿
    .description = 將選取的文字同時以純文字與 HTML 兩種格式複製到剪貼簿。

command-copy-to-clipboard-plain = 將選取範圍以純文字複製到剪貼簿
    .description = 將選取的文字以純文字複製到剪貼簿。

command-copy-to-clipboard-vt = 將選取範圍以 ANSI 跳脫序列複製到剪貼簿
    .description = 將選取的文字以 ANSI 跳脫序列複製到剪貼簿。

command-copy-to-clipboard-html = 將選取範圍以 HTML 複製到剪貼簿
    .description = 將選取的文字以 HTML 複製到剪貼簿。

command-copy-url-to-clipboard = 將 URL 複製到剪貼簿
    .description = 將游標下的 URL 複製到剪貼簿。

command-copy-title-to-clipboard = 將終端機標題複製到剪貼簿
    .description = 將終端機標題複製到剪貼簿。若未設定終端機標題，此操作將不會有任何作用。

command-paste-from-clipboard = 從剪貼簿貼上
    .description = 貼上主剪貼簿的內容。

command-paste-from-selection = 從選取範圍貼上
    .description = 貼上選取剪貼簿的內容。

command-start-search = 開始搜尋
    .description = 若目前沒有進行中的搜尋，則開始搜尋。

command-search-selection = 搜尋選取範圍
    .description = 以目前選取的文字開始搜尋。

command-end-search = 結束搜尋
    .description = 結束目前的搜尋（若有）並隱藏所有 GUI 元件。

command-navigate-search-next = 下一個搜尋結果
    .description = 前往下一個搜尋結果（若有）。

command-navigate-search-previous = 上一個搜尋結果
    .description = 前往上一個搜尋結果（若有）。

command-increase-font-size = 放大字型
    .description = 將字型大小放大 1 pt。

command-decrease-font-size = 縮小字型
    .description = 將字型大小縮小 1 pt。

command-reset-font-size = 重設字型大小
    .description = 將字型大小重設為預設值。

command-clear-screen = 清除螢幕
    .description = 清除螢幕與捲動緩衝區。

command-select-all = 全選
    .description = 選取螢幕上的所有文字。

command-scroll-to-top = 捲動到頂端
    .description = 捲動到螢幕頂端。

command-scroll-to-bottom = 捲動到底端
    .description = 捲動到螢幕底端。

command-scroll-to-selection = 捲動到選取範圍
    .description = 捲動到選取的文字。

command-scroll-page-up = 向上捲動一頁
    .description = 將螢幕向上捲動一頁。

command-scroll-page-down = 向下捲動一頁
    .description = 將螢幕向下捲動一頁。

command-write-screen-file-copy = 將螢幕內容複製到暫存檔並複製路徑
    .description = 將螢幕內容複製到暫存檔，並將路徑複製到剪貼簿。

command-write-screen-file-paste = 將螢幕內容複製到暫存檔並貼上路徑
    .description = 將螢幕內容複製到暫存檔，並貼上該檔案的路徑。

command-write-screen-file-open = 將螢幕內容複製到暫存檔並開啟
    .description = 將螢幕內容複製到暫存檔並開啟。

command-write-screen-file-copy-html = 將螢幕內容以 HTML 複製到暫存檔並複製路徑
    .description = 將螢幕內容以 HTML 複製到暫存檔，並將路徑複製到剪貼簿。

command-write-screen-file-paste-html = 將螢幕內容以 HTML 複製到暫存檔並貼上路徑
    .description = 將螢幕內容以 HTML 複製到暫存檔，並貼上該檔案的路徑。

command-write-screen-file-open-html = 將螢幕內容以 HTML 複製到暫存檔並開啟
    .description = 將螢幕內容以 HTML 複製到暫存檔並開啟。

command-write-screen-file-copy-vt = 將螢幕內容以 ANSI 跳脫序列複製到暫存檔並複製路徑
    .description = 將螢幕內容以 ANSI 跳脫序列複製到暫存檔，並將路徑複製到剪貼簿。

command-write-screen-file-paste-vt = 將螢幕內容以 ANSI 跳脫序列複製到暫存檔並貼上路徑
    .description = 將螢幕內容以 ANSI 跳脫序列複製到暫存檔，並貼上該檔案的路徑。

command-write-screen-file-open-vt = 將螢幕內容以 ANSI 跳脫序列複製到暫存檔並開啟
    .description = 將螢幕內容以 ANSI 跳脫序列複製到暫存檔並開啟。

command-write-selection-file-copy = 將選取範圍複製到暫存檔並複製路徑
    .description = 將選取範圍的內容複製到暫存檔，並將路徑複製到剪貼簿。

command-write-selection-file-paste = 將選取範圍複製到暫存檔並貼上路徑
    .description = 將選取範圍的內容複製到暫存檔，並貼上該檔案的路徑。

command-write-selection-file-open = 將選取範圍複製到暫存檔並開啟
    .description = 將選取範圍的內容複製到暫存檔並開啟。

command-write-selection-file-copy-html = 將選取範圍以 HTML 複製到暫存檔並複製路徑
    .description = 將選取範圍的內容以 HTML 複製到暫存檔，並將路徑複製到剪貼簿。

command-write-selection-file-paste-html = 將選取範圍以 HTML 複製到暫存檔並貼上路徑
    .description = 將選取範圍的內容以 HTML 複製到暫存檔，並貼上該檔案的路徑。

command-write-selection-file-open-html = 將選取範圍以 HTML 複製到暫存檔並開啟
    .description = 將選取範圍的內容以 HTML 複製到暫存檔並開啟。

command-write-selection-file-copy-vt = 將選取範圍以 ANSI 跳脫序列複製到暫存檔並複製路徑
    .description = 將選取範圍的內容以 ANSI 跳脫序列複製到暫存檔，並將路徑複製到剪貼簿。

command-write-selection-file-paste-vt = 將選取範圍以 ANSI 跳脫序列複製到暫存檔並貼上路徑
    .description = 將選取範圍的內容以 ANSI 跳脫序列複製到暫存檔，並貼上該檔案的路徑。

command-write-selection-file-open-vt = 將選取範圍以 ANSI 跳脫序列複製到暫存檔並開啟
    .description = 將選取範圍的內容以 ANSI 跳脫序列複製到暫存檔並開啟。

command-new-window = 開新視窗
    .description = 開啟新視窗。

command-new-tab = 開新分頁
    .description = 開啟新分頁。

command-move-tab-left = 向左移動分頁
    .description = 將目前的分頁向左移動。

command-move-tab-right = 向右移動分頁
    .description = 將目前的分頁向右移動。

command-move-tab-to-new-window = 將分頁移至新視窗
    .description = 將目前的分頁移至新視窗。

command-toggle-tab-overview = 切換分頁總覽
    .description = 切換分頁總覽。

command-prompt-surface-title = 變更終端機標題…
    .description = 提示輸入目前終端機的新標題。

command-prompt-tab-title = 變更分頁標題…
    .description = 提示輸入目前分頁的新標題。

command-prompt-window-title = 變更視窗標題…

command-new-split-left = 向左分割
    .description = 向左分割終端機。

command-new-split-right = 向右分割
    .description = 向右分割終端機。

command-new-split-up = 向上分割
    .description = 向上分割終端機。

command-new-split-down = 向下分割
    .description = 向下分割終端機。

command-goto-split-previous = 聚焦窗格：上一個
    .description = 聚焦上一個窗格（若有）。

command-goto-split-next = 聚焦窗格：下一個
    .description = 聚焦下一個窗格（若有）。

command-goto-split-left = 聚焦窗格：左
    .description = 聚焦左側的窗格（若存在）。

command-goto-split-right = 聚焦窗格：右
    .description = 聚焦右側的窗格（若存在）。

command-goto-split-up = 聚焦窗格：上
    .description = 聚焦上方的窗格（若存在）。

command-goto-split-down = 聚焦窗格：下
    .description = 聚焦下方的窗格（若存在）。

command-goto-window-previous = 聚焦視窗：上一個
    .description = 聚焦上一個視窗（若有）。

command-goto-window-next = 聚焦視窗：下一個
    .description = 聚焦下一個視窗（若有）。

command-toggle-split-zoom = 切換窗格縮放
    .description = 切換目前窗格的縮放狀態。

command-toggle-readonly = 切換唯讀模式
    .description = 切換目前終端機的唯讀模式。

command-equalize-splits = 均分窗格
    .description = 將所有窗格的大小均分。

command-reset-window-size = 重設視窗大小
    .description = 將視窗大小重設為預設值。

command-inspector-toggle = 切換檢查工具
    .description = 切換檢查工具。

command-show-gtk-inspector = 顯示 GTK 檢查工具
    .description = 顯示 GTK 檢查工具。

command-show-on-screen-keyboard = 顯示螢幕鍵盤
    .description = 顯示螢幕鍵盤（若存在）。

command-open-config-os-open = 使用作業系統編輯器開啟設定
    .description = 使用作業系統的預設編輯器開啟設定檔。

command-open-config-new-window = 在新終端機視窗中開啟設定
    .description = 使用 $EDITOR 或 $VISUAL 在新視窗中開啟設定檔。

command-reload-config = 重新載入設定
    .description = 重新載入設定檔。

command-set-window-theme-config = 切換至設定中的外觀
    .description = 使用設定檔中指定的應用程式外觀。

command-set-window-theme-system = 切換到系統外觀
    .description = 在此工作階段使用系統的應用程式外觀。

command-set-window-theme-light = 切換到亮色外觀
    .description = 在此工作階段使用亮色的應用程式外觀。

command-set-window-theme-dark = 切換到暗色外觀
    .description = 在此工作階段使用暗色的應用程式外觀。

command-close-surface = 關閉終端機
    .description = 關閉目前終端機。

command-close-tab-this = 關閉分頁
    .description = 關閉目前分頁。

command-close-tab-other = 關閉其他分頁
    .description = 關閉此視窗中目前分頁以外的所有分頁。

command-close-tab-right = 關閉右側的分頁
    .description = 關閉目前分頁右側的所有分頁。

command-close-window = 關閉視窗
    .description = 關閉目前視窗。

command-close-all-windows = 關閉所有視窗
    .description = 關閉所有視窗。

command-toggle-maximize = 切換最大化
    .description = 切換目前視窗的最大化狀態。

command-toggle-fullscreen = 切換全螢幕
    .description = 切換目前視窗的全螢幕狀態。

command-toggle-window-decorations = 切換視窗裝飾
    .description = 切換視窗裝飾。

command-toggle-window-float-on-top = 切換置頂
    .description = 切換目前視窗的置頂狀態。

command-toggle-secure-input = 切換安全輸入
    .description = 切換安全輸入模式。

command-toggle-mouse-reporting = 切換滑鼠回報
    .description = 切換是否將滑鼠事件回報給終端機應用程式。

command-toggle-background-opacity = 切換背景不透明度
    .description = 切換以透明狀態啟動之視窗的背景不透明度。

command-check-for-updates = 檢查更新
    .description = 檢查應用程式是否有更新。

command-undo = 復原
    .description = 復原上一個動作。

command-redo = 重做
    .description = 重做上一個已復原的動作。

command-quit = 結束
    .description = 結束應用程式。

command-text-ghost =
    .description = 在您的終端機裡放一隻小小的 { -app-name }。
