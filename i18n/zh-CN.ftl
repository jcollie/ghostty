### Chinese translations for com.mitchellh.ghostty package
### com.mitchellh.ghostty 软件包的简体中文翻译.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Leah Amelia Chen <hi@pluie.me>, 2025.
### Lukas <134181853+bo2themax@users.noreply.github.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } 开发团队

global-keybind-unavailable = 全局快捷键不可用
    .revoked = 系统撤销了该快捷键。
    .denied = 系统拒绝绑定该快捷键。

export-io-events-dialog = 导出终端输入输出事件
    .accept = 导出
    .cancel = 取消

config-editor-window-title = 正在编辑配置文件 { $path }

clipboard-confirm-dialog = 剪贴板访问授权
    .deny = 拒绝
    .allow = 允许
    .write-body = 一个应用正在试图向剪贴板写入内容。剪贴板目前的内容如下：
    .read-body = 一个应用正在试图从剪贴板读取内容。剪贴板目前的内容如下：
    .unsafe-paste-heading = 警告：粘贴内容可能不安全
    .unsafe-paste-body = 将以下内容粘贴至终端内将可能执行有害命令。
    .remember = 为本分屏记住当前选择
    .remember-hint = 本提示将在重载配置后再次出现

close-confirm-dialog =
    { $target ->
        [app] 退出 { -app-name } 吗？
        [tab] 关闭标签页吗？
        [window] 关闭窗口吗？
       *[surface] 关闭分屏吗？
    }
    .body =
        { $target ->
            [app] 终端内所有运行中的进程将被终止。
            [tab] 标签页内所有运行中的进程将被终止。
            [window] 窗口内所有运行中的进程将被终止。
           *[surface] 分屏内正在运行中的进程将被终止。
        }
    .cancel = 取消
    .close = 关闭

command-palette =
    .placeholder = 选择要执行的命令…
    .focus = 聚焦: { $title }
    .untitled = 无标题

command-finished-notification =
    .finished = 命令已完成
    .succeeded = 命令执行成功
    .failed = 命令执行失败

child-exited-banner =
    .succeeded = 命令执行成功
    .failed = 命令执行失败
    .close = 关闭

config-errors-dialog = 配置错误
    .body = 加载配置时发现了以下错误。请仔细阅读错误信息，并选择忽略或重新加载配置文件。
    .ignore = 忽略
    .reload = 重新加载配置

debug-warning = ⚠️ { -app-name } 正在以调试模式运行！性能将大打折扣。

inspector-window = { -app-name } 终端调试器

search-overlay =
    .placeholder = 查找…
    .previous = 上一个匹配项
    .next = 下一个匹配项
    .close = 关闭

surface-error-page = 糟糕。
    .description = 未能获取可用于渲染的 OpenGL 环境。

surface-read-only = 只读
    .tooltip = 本终端当前处于只读模式。你仍可浏览、选择、并滚动其中内容，但任何用户输入都不会传给运行中的程序。

surface-context-menu =
    .copy = 复制
    .paste = 粘贴
    .notify-on-next-command-finish = 下条命令完成时发出提醒
    .clear = 清除屏幕
    .reset = 重置终端
    .split = 分屏
    .change-title = 更改标题…
    .split-up = 向上分屏
    .split-down = 向下分屏
    .split-left = 向左分屏
    .split-right = 向右分屏
    .close-split = 关闭分屏
    .tab = 标签页
    .change-tab-title = 更改标签页标题…
    .new-tab = 新建标签页
    .close-tab = 关闭标签页
    .window = 窗口
    .change-window-title = 更改窗口标题…
    .new-window = 新建窗口
    .close-window = 关闭窗口
    .config = 配置
    .open-config = 在系统编辑器内打开配置
    .open-config-new-window = 在新窗口内打开配置
    .reload-config = 重新加载配置

tab-color-dialog = 标签页颜色
    .cancel = 取消
    .none = 无色
    .blue = 蓝色
    .teal = 蓝绿色
    .green = 绿色
    .yellow = 黄色
    .orange = 橙色
    .red = 红色
    .pink = 粉色
    .purple = 紫色
    .slate = 岩灰

title-dialog =
    { $target ->
        [tab] 更改标签页标题
        [window] 更改窗口标题
       *[surface] 更改终端标题
    }
    .body = 留空以重置至默认标题。
    .cancel = 取消
    .ok = 确认

window-header =
    .new-tab = 新建标签页
    .new-split = 新建分屏
    .view-open-tabs = 浏览标签页
    .main-menu = 主菜单

window-toast =
    .config-reloaded = 已重新加载配置
    .copied = 已复制至剪贴板
    .cleared = 已清空剪贴板

window-split-menu =
    .split-up = 向上分屏
    .split-down = 向下分屏
    .split-left = 向左分屏
    .split-right = 向右分屏

window-main-menu =
    .copy = 复制
    .paste = 粘贴
    .change-window-title = 更改窗口标题…
    .new-window = 新建窗口
    .close-window = 关闭窗口
    .change-tab-title = 更改标签页标题…
    .new-tab = 新建标签页
    .close-tab = 关闭标签页
    .split = 分屏
    .change-title = 更改标题…
    .split-up = 向上分屏
    .split-down = 向下分屏
    .split-left = 向左分屏
    .split-right = 向右分屏
    .clear = 清除屏幕
    .reset = 重置终端
    .command-palette = 命令面板
    .terminal-inspector = 终端调试器
    .config = 配置
    .open-config = 在系统编辑器内打开配置
    .open-config-new-window = 在新窗口内打开配置
    .reload-config = 重新加载配置
    .about = 关于 { -app-name }
    .quit = 退出

window-tab-menu =
    .change-tab-title = 更改标签页标题…
    .change-tab-color = 更改标签页颜色…

command-reset = 重置终端
    .description = 将终端重置回初始状态。

command-copy-to-clipboard-mixed = 复制到剪贴板
    .description = 同时以纯文本与样式文本两种格式，将选中的文本复制到剪贴板。

command-copy-to-clipboard-plain = 将选区以纯文本格式复制到剪贴板
    .description = 以纯文本格式，将选中的文本复制到剪贴板。

command-copy-to-clipboard-vt = 将选区以 ANSI 序列格式复制到剪贴板
    .description = 以 ANSI 转义序列格式，将选中的文本复制到剪贴板。

command-copy-to-clipboard-html = 将选区以 HTML 格式复制到剪贴板
    .description = 以 HTML 格式，将选中的文本复制到剪贴板。

command-copy-url-to-clipboard = 复制 URL 到剪贴板
    .description = 将光标下的 URL 复制到剪贴板。

command-copy-title-to-clipboard = 复制终端标题到剪贴板
    .description = 将终端标题复制到剪贴板。没有设置终端标题时没有任何效果。

command-paste-from-clipboard = 粘贴剪贴板内容
    .description = 将主剪贴板的内容粘贴进终端。

command-paste-from-selection = 粘贴主选区内容
    .description = 将主选区的内容粘贴进终端。

command-start-search = 开始查找
    .description = 未在进行查找时，可开始新一次查找。

command-search-selection = 在选区内查找
    .description = 在选中的文本当中开始查找。

command-end-search = 结束查找
    .description = 结束当前进行中的查找，并隐藏相关界面。

command-navigate-search-next = 下一个匹配项
    .description = 如果可能，移动到下一个匹配项。

command-navigate-search-previous = 上一个匹配项
    .description = 如果可能，移动到上一个匹配项。

command-increase-font-size = 放大字号
    .description = 将字体大小增大 1pt。

command-decrease-font-size = 缩小字号
    .description = 将字体大小缩小 1pt。

command-reset-font-size = 重置字号
    .description = 将字体大小重置到默认值。

command-clear-screen = 清除屏幕
    .description = 清除屏幕和回滚内容。

command-select-all = 全选
    .description = 选择屏幕上所有文本。

command-scroll-to-top = 滚动到顶部
    .description = 滚动到屏幕顶部。

command-scroll-to-bottom = 滚动到底部
    .description = 滚动到屏幕底部。

command-scroll-to-selection = 滚动到选区
    .description = 滚动到选中的文本。

command-scroll-page-up = 向上滚动一页
    .description = 将屏幕向上滚动一页。

command-scroll-page-down = 向下滚动一页
    .description = 将屏幕向下滚动一页。

command-write-screen-file-copy = 复制屏幕内容到临时文件并复制路径
    .description = 将屏幕内容复制到一个临时文件，并将其路径复制到剪贴板。

command-write-screen-file-paste = 复制屏幕内容到临时文件并粘贴路径
    .description = 将屏幕内容复制到一个临时文件，并将其路径粘贴进终端。

command-write-screen-file-open = 复制屏幕内容到临时文件并打开
    .description = 将屏幕内容复制到一个临时文件，并打开。

command-write-screen-file-copy-html = 以 HTML 格式复制屏幕内容到临时文件并复制路径
    .description = 将屏幕内容以 HTML 格式复制到一个临时文件，并将其路径复制到剪贴板。

command-write-screen-file-paste-html = 以 HTML 格式复制屏幕内容到临时文件并粘贴路径
    .description = 将屏幕内容以 HTML 格式复制到一个临时文件，并将其路径粘贴进终端。

command-write-screen-file-open-html = 以 HTML 格式复制屏幕内容到临时文件并打开
    .description = 将屏幕内容以 HTML 格式复制到一个临时文件，并打开。

command-write-screen-file-copy-vt = 以 ANSI 序列格式复制屏幕内容到临时文件并复制路径
    .description = 将屏幕内容以 ANSI 转义序列格式复制到一个临时文件，并将其路径复制到剪贴板。

command-write-screen-file-paste-vt = 以 ANSI 序列格式复制屏幕内容到临时文件并粘贴路径
    .description = 将屏幕内容以 ANSI 转义序列格式复制到一个临时文件，并将其路径粘贴进终端。

command-write-screen-file-open-vt = 以 ANSI 序列格式复制屏幕内容到临时文件并打开
    .description = 将屏幕内容以 ANSI 转义序列格式复制到一个临时文件，并打开。

command-write-selection-file-copy = 将选区复制到临时文件并复制路径
    .description = 将选中文本复制到临时文件，并将其路径复制到剪贴板。

command-write-selection-file-paste = 复制选区到临时文件并粘贴路径
    .description = 将选中文本复制到临时文件，并将其路径粘贴进终端。

command-write-selection-file-open = 复制选区到临时文件并打开
    .description = 将选中文本复制到临时文件，并打开。

command-write-selection-file-copy-html = 以 HTML 格式复制选区到临时文件并复制路径
    .description = 将选中文本以 HTML 格式复制到临时文件，并将其路径复制到剪贴板。

command-write-selection-file-paste-html = 以 HTML 格式复制选区到临时文件并粘贴路径
    .description = 将选中文本以 HTML 格式复制到临时文件，并将其路径粘贴进终端。

command-write-selection-file-open-html = 以 HTML 格式复制选区到临时文件并打开
    .description = 将选中文本以 HTML 格式复制到临时文件，并打开。

command-write-selection-file-copy-vt = 以 ANSI 序列格式复制选区到临时文件并复制路径
    .description = 将选中文本以 ANSI 转义序列格式复制到临时文件，并将其路径复制到剪贴板。

command-write-selection-file-paste-vt = 以 ANSI 序列格式复制选区到临时文件并粘贴路径
    .description = 将选中文本以 ANSI 转义序列格式复制到临时文件，并将其路径粘贴进终端。

command-write-selection-file-open-vt = 以 ANSI 序列格式复制选区到临时文件并打开
    .description = 将选中文本以 ANSI 转义序列格式复制到临时文件，并打开。

command-new-window = 新建窗口
    .description = 新建一个窗口。

command-new-tab = 新建标签页
    .description = 新建一个标签页。

command-move-tab-left = 标签页左移
    .description = 将当前标签页向左移动。

command-move-tab-right = 标签页右移
    .description = 将当前标签页向右移动。

command-move-tab-to-new-window = 将标签页移至新窗口
    .description = 将当前标签页移动到一个新的窗口。

command-toggle-tab-overview = 切换标签页预览
    .description = 切换标签页预览。

command-prompt-surface-title = 更改终端标题…
    .description = 更改当前终端的标题。

command-prompt-tab-title = 更改标签页标题…
    .description = 更改当前标签页的标题。

command-prompt-window-title = 更改窗口标题…

command-new-split-left = 向左分屏
    .description = 向左创建新分屏。

command-new-split-right = 向右分屏
    .description = 向右创建新分屏。

command-new-split-up = 向上分屏
    .description = 向上创建新分屏。

command-new-split-down = 向下分屏
    .description = 向下创建新分屏。

command-goto-split-previous = 聚焦上一个分屏
    .description = 如果存在，将焦点移动到上一个分屏。

command-goto-split-next = 聚焦下一个分屏
    .description = 如果存在，将焦点移动到下一个分屏。

command-goto-split-left = 聚焦左侧分屏
    .description = 如果存在，将焦点移动到左侧的分屏。

command-goto-split-right = 聚焦右侧分屏
    .description = 如果存在，将焦点移动到右侧的分屏。

command-goto-split-up = 聚焦上方分屏
    .description = 如果存在，将焦点移动到上方的分屏。

command-goto-split-down = 聚焦下方分屏
    .description = 如果存在，将焦点移动到下方的分屏。

command-goto-window-previous = 聚焦上一个窗口
    .description = 如果可能，将焦点移动到上一个窗口。

command-goto-window-next = 聚焦下一个窗口
    .description = 如果可能，将焦点移动到下一个窗口。

command-toggle-split-zoom = 切换分屏放大
    .description = 切换当前分屏的放大状态。

command-toggle-readonly = 切换只读模式
    .description = 切换当前分屏的只读状态。

command-equalize-splits = 均分分屏大小
    .description = 使所有分屏大小相等。

command-reset-window-size = 重置窗口大小
    .description = 将窗口重置到默认大小。

command-inspector-toggle = 切换调试器
    .description = 切换终端调试器。

command-show-gtk-inspector = 显示 GTK 调试器
    .description = 显示 GTK 调试器。

command-show-on-screen-keyboard = 显示屏幕键盘
    .description = 如果可能，显示屏幕键盘。

command-open-config-os-open = 用系统编辑器打开配置
    .description = 用系统默认的编辑器打开配置文件。

command-open-config-new-window = 在新终端窗口打开配置
    .description = 在新终端窗口内用 $EDITOR 或 $VISUAL 程序打开配置文件。

command-reload-config = 重新加载配置
    .description = 重新加载配置文件。

command-set-window-theme-config = 切换至配置界面主题
    .description = 切换至配置中设定的界面主题。

command-set-window-theme-system = 切换至系统界面主题
    .description = 将界面切换至系统主题，直至本次会话结束。

command-set-window-theme-light = 切换至亮色界面主题
    .description = 将界面切换至亮色主题，直至本次会话结束。

command-set-window-theme-dark = 切换至暗色界面主题
    .description = 将界面切换至暗色主题，直至本次会话结束。

command-close-surface = 关闭终端
    .description = 关闭当前终端。

command-close-tab-this = 关闭标签页
    .description = 关闭当前标签页。

command-close-tab-other = 关闭其他标签页
    .description = 关闭当前窗口内除了当前标签页以外的所有标签页。

command-close-tab-right = 关闭右侧标签页
    .description = 关闭当前标签页右侧的所有标签页。

command-close-window = 关闭窗口
    .description = 关闭当前窗口。

command-close-all-windows = 关闭所有窗口
    .description = 关闭所有窗口。

command-toggle-maximize = 切换最大化
    .description = 切换当前窗口的最大化状态。

command-toggle-fullscreen = 切换全屏
    .description = 切换当前窗口的全屏状态。

command-toggle-window-decorations = 切换窗口装饰
    .description = 切换是否显示窗口装饰，如标题栏、边框等。

command-toggle-window-float-on-top = 切换窗口置顶
    .description = 切换当前窗口的置顶状态。

command-toggle-secure-input = 切换安全输入
    .description = 切换安全输入模式。

command-toggle-mouse-reporting = 切换鼠标事件上报
    .description = 切换是否向终端应用上报鼠标事件。

command-toggle-background-opacity = 切换背景透明度
    .description = 切换最初透明的窗口的背景透明度。

command-check-for-updates = 检查更新
    .description = 检查应用是否有版本更新。

command-undo = 撤销
    .description = 撤销上一个操作。

command-redo = 重做
    .description = 重做上一个撤销的操作。

command-quit = 退出
    .description = 退出应用。

command-text-ghost =
    .description = 把一只小 { -app-name } 塞进终端里。
