### English (United States)
###
### Ghostty's source catalog. Every other file in this directory is a
### translation of this one, and anything a translation leaves out falls back
### to the text here. The code asks for messages by identifier, and the build
### fails if it asks for one this file does not define.
###
### Each UI element is one message: a dialog's heading is its value, and its
### body and buttons are its attributes. A string that appears in two places
### is two messages, so that a translation can word them differently.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

## The about dialog

about-dialog =
    .developer-name = { -app-name } Developers

## Global keybinds, registered through the desktop portal

global-keybind-unavailable = Global keybind unavailable
    .revoked = The keybind was revoked by the system.
    .denied = The keybind was denied by the system.

## The file chooser for exporting terminal IO events, used by the inspector

export-io-events-dialog = Export Terminal IO Events
    .accept = Export
    .cancel = Cancel

## The window that edits the configuration file, when it is opened in a
## terminal editor. $path is the file being edited.

config-editor-window-title = Editing configuration file { $path }

## The dialog asking whether a program may use the clipboard

clipboard-confirm-dialog = Authorize Clipboard Access
    .deny = Deny
    .allow = Allow
    .write-body = An application is attempting to write to the clipboard. The current clipboard contents are shown below.
    .read-body = An application is attempting to read from the clipboard. The current clipboard contents are shown below.
    .unsafe-paste-heading = Warning: Potentially Unsafe Paste
    .unsafe-paste-body = Pasting this text into the terminal may be dangerous as it looks like some commands may be executed.
    .remember = Remember choice for this split
    .remember-hint = Reload configuration to show this prompt again
    .remember-session = Remember choice for this terminal session
    .remember-session-hint = Future requests with the same token will be allowed
    .no-preview = No preview available

## The dialog shown when closing something with running processes in it.
## $target is what is closing: app, tab, window or surface (a split).

close-confirm-dialog =
    { $target ->
        [app] Quit { -app-name }?
        [tab] Close Tab?
        [window] Close Window?
       *[surface] Close Split?
    }
    .body =
        { $target ->
            [app] All terminal sessions will be terminated.
            [tab] All terminal sessions in this tab will be terminated.
            [window] All terminal sessions in this window will be terminated.
           *[surface] The currently running process in this split will be terminated.
        }
    .cancel = Cancel
    .close = Close

## The command palette

# .focus is a palette entry that switches to another terminal, and $title is
# that terminal's title. .untitled is the title shown for a terminal that has
# none.
command-palette =
    .placeholder = Execute a command…
    .focus = Focus: { $title }
    .untitled = Untitled

## Notifications when a command finishes. $duration is how long it ran, as
## Ghostty writes durations ("1m 3s"), and $code is its exit status.

command-finished-notification =
    .finished = Command Finished
    .succeeded = Command Succeeded
    .failed = Command Failed
    .body = Command took { $duration }.
    .body-with-code = Command took { $duration } and exited with code { $code }.

## The banner shown in a split whose command has exited

child-exited-banner =
    .succeeded = Command Succeeded
    .failed = Command Failed
    .close = Close

## The dialog for configuration errors

config-errors-dialog = Configuration Errors
    .body = One or more configuration errors were found. Please review the errors below, and either reload your configuration or ignore these errors.
    .ignore = Ignore
    .reload = Reload Configuration

## The warning shown in a debug build

debug-warning = ⚠️ You're running a debug build of { -app-name }! Performance will be degraded.

## The terminal inspector

inspector-window = { -app-name }: Terminal Inspector

## Searching the scrollback

search-overlay =
    .placeholder = Find…
    .previous = Previous Match
    .next = Next Match
    .close = Close

## A terminal

surface-error-page = Oh, no.
    .description = Unable to acquire an OpenGL context for rendering.

surface-read-only = Read-only
    .tooltip = This terminal is in read-only mode. You can still view, select, and scroll through the content, but no input events will be sent to the running application.

# The menu shown by right-clicking in a terminal.
surface-context-menu =
    .copy = Copy
    .paste = Paste
    .notify-on-next-command-finish = Notify on Next Command Finish
    .clear = Clear
    .reset = Reset
    .split = Split
    .change-title = Change Title…
    .split-up = Split Up
    .split-down = Split Down
    .split-left = Split Left
    .split-right = Split Right
    .close-split = Close Split
    .tab = Tab
    .change-tab-title = Change Tab Title…
    .new-tab = New Tab
    .close-tab = Close Tab
    .window = Window
    .change-window-title = Change Window Title…
    .new-window = New Window
    .close-window = Close Window
    .config = Config
    .open-config = Open Configuration in OS Editor
    .open-config-new-window = Open Configuration in New Window
    .reload-config = Reload Configuration

## The tab color dialog

tab-color-dialog = Tab Color
    .cancel = Cancel
    .none = None
    .blue = Blue
    .teal = Teal
    .green = Green
    .yellow = Yellow
    .orange = Orange
    .red = Red
    .pink = Pink
    .purple = Purple
    .slate = Slate

## The dialog for changing a title. $target is what is being retitled:
## surface (a terminal), tab or window.

title-dialog =
    { $target ->
        [tab] Change Tab Title
        [window] Change Window Title
       *[surface] Change Terminal Title
    }
    .body = Leave blank to restore the default title.
    .cancel = Cancel
    .ok = OK

## A window

# The header bar's buttons.
window-header =
    .new-tab = New Tab
    .new-split = New Split
    .view-open-tabs = View Open Tabs
    .main-menu = Main Menu

# Brief messages shown at the bottom of a window.
window-toast =
    .config-reloaded = Reloaded the configuration
    .copied = Copied to clipboard
    .cleared = Cleared clipboard

# The menu on the new tab button's dropdown.
window-split-menu =
    .split-up = Split Up
    .split-down = Split Down
    .split-left = Split Left
    .split-right = Split Right

window-main-menu =
    .copy = Copy
    .paste = Paste
    .change-window-title = Change Window Title…
    .new-window = New Window
    .close-window = Close Window
    .change-tab-title = Change Tab Title…
    .new-tab = New Tab
    .close-tab = Close Tab
    .split = Split
    .change-title = Change Title…
    .split-up = Split Up
    .split-down = Split Down
    .split-left = Split Left
    .split-right = Split Right
    .clear = Clear
    .reset = Reset
    .command-palette = Command Palette
    .terminal-inspector = Terminal Inspector
    .config = Config
    .open-config = Open Configuration in OS Editor
    .open-config-new-window = Open Configuration in New Window
    .reload-config = Reload Configuration
    .about = About { -app-name }
    .quit = Quit

# The menu shown by right-clicking a tab.
window-tab-menu =
    .change-tab-title = Change Tab Title…
    .change-tab-color = Change Tab Color…

## The command palette's commands. Each is one message: its value is the
## title shown in the palette, and .description the line beneath it.

command-reset = Reset Terminal
    .description = Reset the terminal to a clean state.

command-copy-to-clipboard-mixed = Copy to Clipboard
    .description = Copy the selected text to the clipboard in both plain and styled formats.

command-copy-to-clipboard-plain = Copy Selection as Plain Text to Clipboard
    .description = Copy the selected text as plain text to the clipboard.

command-copy-to-clipboard-vt = Copy Selection as ANSI Sequences to Clipboard
    .description = Copy the selected text as ANSI escape sequences to the clipboard.

command-copy-to-clipboard-html = Copy Selection as HTML to Clipboard
    .description = Copy the selected text as HTML to the clipboard.

command-copy-url-to-clipboard = Copy URL to Clipboard
    .description = Copy the URL under the cursor to the clipboard.

command-copy-title-to-clipboard = Copy Terminal Title to Clipboard
    .description = Copy the terminal title to the clipboard. If the terminal title is not set this has no effect.

command-paste-from-clipboard = Paste from Clipboard
    .description = Paste the contents of the main clipboard.

command-paste-from-selection = Paste from Selection
    .description = Paste the contents of the selection clipboard.

command-start-search = Start Search
    .description = Start a search if one isn't already active.

command-search-selection = Search Selection
    .description = Start a search for the current text selection.

command-end-search = End Search
    .description = End the current search if any and hide any GUI elements.

command-navigate-search-next = Next Search Result
    .description = Navigate to the next search result, if any.

command-navigate-search-previous = Previous Search Result
    .description = Navigate to the previous search result, if any.

command-increase-font-size = Increase Font Size
    .description = Increase the font size by 1 point.

command-decrease-font-size = Decrease Font Size
    .description = Decrease the font size by 1 point.

command-reset-font-size = Reset Font Size
    .description = Reset the font size to the default.

command-clear-screen = Clear Screen
    .description = Clear the screen and scrollback.

command-select-all = Select All
    .description = Select all text on the screen.

command-scroll-to-top = Scroll to Top
    .description = Scroll to the top of the screen.

command-scroll-to-bottom = Scroll to Bottom
    .description = Scroll to the bottom of the screen.

command-scroll-to-selection = Scroll to Selection
    .description = Scroll to the selected text.

command-scroll-page-up = Scroll Page Up
    .description = Scroll the screen up by a page.

command-scroll-page-down = Scroll Page Down
    .description = Scroll the screen down by a page.

command-write-screen-file-copy = Copy Screen to Temporary File and Copy Path
    .description = Copy the screen contents to a temporary file and copy the path to the clipboard.

command-write-screen-file-paste = Copy Screen to Temporary File and Paste Path
    .description = Copy the screen contents to a temporary file and paste the path to the file.

command-write-screen-file-open = Copy Screen to Temporary File and Open
    .description = Copy the screen contents to a temporary file and open it.

command-write-screen-file-copy-html = Copy Screen as HTML to Temporary File and Copy Path
    .description = Copy the screen contents as HTML to a temporary file and copy the path to the clipboard.

command-write-screen-file-paste-html = Copy Screen as HTML to Temporary File and Paste Path
    .description = Copy the screen contents as HTML to a temporary file and paste the path to the file.

command-write-screen-file-open-html = Copy Screen as HTML to Temporary File and Open
    .description = Copy the screen contents as HTML to a temporary file and open it.

command-write-screen-file-copy-vt = Copy Screen as ANSI Sequences to Temporary File and Copy Path
    .description = Copy the screen contents as ANSI escape sequences to a temporary file and copy the path to the clipboard.

command-write-screen-file-paste-vt = Copy Screen as ANSI Sequences to Temporary File and Paste Path
    .description = Copy the screen contents as ANSI escape sequences to a temporary file and paste the path to the file.

command-write-screen-file-open-vt = Copy Screen as ANSI Sequences to Temporary File and Open
    .description = Copy the screen contents as ANSI escape sequences to a temporary file and open it.

command-write-selection-file-copy = Copy Selection to Temporary File and Copy Path
    .description = Copy the selection contents to a temporary file and copy the path to the clipboard.

command-write-selection-file-paste = Copy Selection to Temporary File and Paste Path
    .description = Copy the selection contents to a temporary file and paste the path to the file.

command-write-selection-file-open = Copy Selection to Temporary File and Open
    .description = Copy the selection contents to a temporary file and open it.

command-write-selection-file-copy-html = Copy Selection as HTML to Temporary File and Copy Path
    .description = Copy the selection contents as HTML to a temporary file and copy the path to the clipboard.

command-write-selection-file-paste-html = Copy Selection as HTML to Temporary File and Paste Path
    .description = Copy the selection contents as HTML to a temporary file and paste the path to the file.

command-write-selection-file-open-html = Copy Selection as HTML to Temporary File and Open
    .description = Copy the selection contents as HTML to a temporary file and open it.

command-write-selection-file-copy-vt = Copy Selection as ANSI Sequences to Temporary File and Copy Path
    .description = Copy the selection contents as ANSI escape sequences to a temporary file and copy the path to the clipboard.

command-write-selection-file-paste-vt = Copy Selection as ANSI Sequences to Temporary File and Paste Path
    .description = Copy the selection contents as ANSI escape sequences to a temporary file and paste the path to the file.

command-write-selection-file-open-vt = Copy Selection as ANSI Sequences to Temporary File and Open
    .description = Copy the selection contents as ANSI escape sequences to a temporary file and open it.

command-new-window = New Window
    .description = Open a new window.

command-new-tab = New Tab
    .description = Open a new tab.

command-move-tab-left = Move Tab Left
    .description = Move the current tab to the left.

command-move-tab-right = Move Tab Right
    .description = Move the current tab to the right.

command-move-tab-to-new-window = Move Tab to New Window
    .description = Move the current tab to a new window.

command-toggle-tab-overview = Toggle Tab Overview
    .description = Toggle the tab overview.

command-prompt-surface-title = Change Terminal Title…
    .description = Prompt for a new title for the current terminal.

command-prompt-tab-title = Change Tab Title…
    .description = Prompt for a new title for the current tab.

command-prompt-window-title = Change Window Title…
    .description = Prompt for a new title for the current window.

command-new-split-left = Split Left
    .description = Split the terminal to the left.

command-new-split-right = Split Right
    .description = Split the terminal to the right.

command-new-split-up = Split Up
    .description = Split the terminal up.

command-new-split-down = Split Down
    .description = Split the terminal down.

command-goto-split-previous = Focus Split: Previous
    .description = Focus the previous split, if any.

command-goto-split-next = Focus Split: Next
    .description = Focus the next split, if any.

command-goto-split-left = Focus Split: Left
    .description = Focus the split to the left, if it exists.

command-goto-split-right = Focus Split: Right
    .description = Focus the split to the right, if it exists.

command-goto-split-up = Focus Split: Up
    .description = Focus the split above, if it exists.

command-goto-split-down = Focus Split: Down
    .description = Focus the split below, if it exists.

command-goto-window-previous = Focus Window: Previous
    .description = Focus the previous window, if any.

command-goto-window-next = Focus Window: Next
    .description = Focus the next window, if any.

command-toggle-split-zoom = Toggle Split Zoom
    .description = Toggle the zoom state of the current split.

command-toggle-readonly = Toggle Read-Only Mode
    .description = Toggle read-only mode for the current surface.

command-equalize-splits = Equalize Splits
    .description = Equalize the size of all splits.

command-reset-window-size = Reset Window Size
    .description = Reset the window size to the default.

command-inspector-toggle = Toggle Inspector
    .description = Toggle the inspector.

command-show-gtk-inspector = Show the GTK Inspector
    .description = Show the GTK inspector.

command-show-on-screen-keyboard = Show On-Screen Keyboard
    .description = Show the on-screen keyboard if present.

command-open-config-os-open = Open Config Using OS editor
    .description = Open the config file with the OS's default editor.

command-open-config-new-window = Open Config in New Terminal Window
    .description = Open the config file in a new window using $EDITOR or $VISUAL.

command-reload-config = Reload Config
    .description = Reload the config file.

command-set-window-theme-config = Switch to Configured Appearance
    .description = Use the application appearance from the configuration.

command-set-window-theme-system = Switch to System Appearance
    .description = Use the system application appearance for this session.

command-set-window-theme-light = Switch to Light Appearance
    .description = Use a light application appearance for this session.

command-set-window-theme-dark = Switch to Dark Appearance
    .description = Use a dark application appearance for this session.

command-close-surface = Close Terminal
    .description = Close the current terminal.

command-close-tab-this = Close Tab
    .description = Close the current tab.

command-close-tab-other = Close Other Tabs
    .description = Close all tabs in this window except the current one.

command-close-tab-right = Close Tabs to the Right
    .description = Close all tabs to the right of the current one.

command-close-window = Close Window
    .description = Close the current window.

command-close-all-windows = Close All Windows
    .description = Close all windows.

command-toggle-maximize = Toggle Maximize
    .description = Toggle the maximized state of the current window.

command-toggle-fullscreen = Toggle Fullscreen
    .description = Toggle the fullscreen state of the current window.

command-toggle-window-decorations = Toggle Window Decorations
    .description = Toggle the window decorations.

command-toggle-window-float-on-top = Toggle Float on Top
    .description = Toggle the float on top state of the current window.

command-toggle-secure-input = Toggle Secure Input
    .description = Toggle secure input mode.

command-toggle-mouse-reporting = Toggle Mouse Reporting
    .description = Toggle whether mouse events are reported to terminal applications.

command-toggle-background-opacity = Toggle Background Opacity
    .description = Toggle the background opacity of a window that started transparent.

command-check-for-updates = Check for Updates
    .description = Check for updates to the application.

command-undo = Undo
    .description = Undo the last action.

command-redo = Redo
    .description = Redo the last undone action.

command-quit = Quit
    .description = Quit the application.

command-text-ghost = { -app-name }
    .description = Put a little { -app-name } in your terminal.
