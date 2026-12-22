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

# What the desktop's keyboard settings call a global keybind, for an action
# the command palette has no command for. One that has a command is called by
# that command's title.
global-keybind-action =
    .toggle-quick-terminal = Toggle Quick Terminal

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
    .no-matches = No matches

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
##
## The inspector is a developer tool, like a web browser's, for looking at a
## terminal's state. Its readers compare what it shows with specifications
## and with Ghostty's source code, so names from those stay in English and
## are not in this file: escape sequences (OSC 8, DECSET), modes, key and
## event names, and Ghostty's own types (PageList). It is the part of
## Ghostty translated last, if at all.

inspector-window = { -app-name }: Terminal Inspector

# The button on a section's header that moves it into a window of its own.
inspector-detach-button =
    .tooltip = Detach into separate window

## The inspector: the Surface panel

# The inspector's windows, docked together as tabs.
inspector-surface-windows =
    .terminal = Terminal
    .surface = Surface
    .keyboard = Keyboard
    .terminal-io = Terminal IO
    .renderer = Renderer

inspector-surface-help = Help
    .text = This window displays information about the surface (window). A surface is the graphical area that displays the terminal content. It includes dimensions, font sizing, and mouse state information specific to this window instance.

inspector-surface-dimensions = Dimensions
    .screen-size = Screen Size
    .grid-size = Grid Size
    .cell-size = Cell Size
    .window-padding = Window Padding

# The size of the terminal's grid: $columns is its width in columns, and
# $rows its height in rows. "c" abbreviates columns and "r" rows.
inspector-surface-grid-size = { $columns }c x { $rows }r

# The space between the terminal's grid and the edges of its window:
# $top, $bottom, $left and $right are each a number of pixels. T, B, L and R
# abbreviate top, bottom, left and right.
inspector-surface-window-padding = T={ $top } B={ $bottom } L={ $left } R={ $right } px

inspector-surface-font = Font
    .size-points = Size (Points)
    .size-pixels = Size (Pixels)

# Where the mouse is and which of its buttons are held. "Grid" is a position
# in rows and columns of cells, "Point" one in pixels. .no-buttons is shown
# as the click state when no button is pressed.
inspector-surface-mouse = Mouse
    .hover-grid = Hover Grid
    .hover-point = Hover Point
    .click-state = Click State
    .click-grid = Click Grid
    .click-point = Click Point
    .no-buttons = none

## The inspector: the Terminal panel

# The table of the terminal's screens. The rows are named by the screen's
# name in the code (primary, alternate), which stays in English.
inspector-terminal-screens =
    .tooltip = A terminal can have multiple screens, only one of which is active at a time. Each screen has its own grid, contents, and other state. This section allows you to inspect the different screens managed by the terminal.
    .screen = Screen
    .status = Status
    .active = active
    .initialized = initialized
    .not-initialized = (not initialized)
# The button that opens a window showing one screen.
inspector-terminal-screens-view = View
# The title of the window showing one screen. $screen is the screen's name
# in the code (primary, alternate), which stays in English.
inspector-terminal-screen-window = Screen: { $screen }

inspector-terminal-misc = Misc
    .window = Terminal Misc
    .working-directory = Working Directory
    .working-directory-tooltip = The current working directory reported by the shell.
    .working-directory-none = (none)
    .focused = Focused
    .focused-tooltip = Whether the terminal itself is currently focused.
    .previous-char = Previous Char
    .previous-char-tooltip = The previously printed character, used only for the REP sequence.
    .previous-char-none = (none)

# .scroll-region-top, -bottom, -left and -right label the scrolling region's
# four edges.
inspector-terminal-layout = Layout
    .window = Terminal Layout
    .grid = Grid
    .grid-tooltip = The size of the terminal grid in columns and rows.
    .pixels = Pixels
    .pixels-tooltip = The size of the terminal grid in pixels.
    .scroll-region = Scroll Region
    .scroll-region-tooltip = The scrolling region boundaries (top, bottom, left, right).
    .scroll-region-top = T:
    .scroll-region-bottom = B:
    .scroll-region-left = L:
    .scroll-region-right = R:
# The size of the grid. $cols is its width in columns and $rows its height
# in rows; "c" and "r" abbreviate columns and rows.
inspector-terminal-layout-grid-size = { $cols }c x { $rows }r
# The size of the grid in pixels. $width and $height are in pixels; "w" and
# "h" abbreviate width and height.
inspector-terminal-layout-pixel-size = { $width }w x { $height }h

inspector-terminal-mouse = Mouse
    .window = Terminal Mouse
    .event-mode = Event Mode
    .event-mode-tooltip = The mouse event reporting mode set by the application.
    .format = Format
    .format-tooltip = The mouse event encoding format.
    .shape = Shape
    .shape-tooltip = The current mouse cursor shape set by the application.
    .shift-capture = Shift Capture
    .shift-capture-tooltip = XTSHIFTESCAPE state for capturing shift in mouse protocol.
    .shift-capture-unset = (unset)

inspector-terminal-color = Color
    .window = Terminal Color
    .description = Color state for the terminal. Note these colors only apply to the palette and unstyled colors. Many modern terminal applications use direct RGB colors which are not reflected here.
    .background = Background
    .background-tooltip = Unstyled cell background color.
    .foreground = Foreground
    .foreground-tooltip = Unstyled cell foreground color.
    .cursor = Cursor
    .cursor-tooltip = Cursor coloring set by escape sequences.
    .palette = Palette
    .palette-tooltip = The 256-color palette.
# The button that opens the window showing the 256-color palette.
inspector-terminal-color-palette-view = View
inspector-terminal-palette-window = 256-Color Palette

# A color that a program can change. Shown beside the "override:" and
# "default:" labels, which are the names of the fields in the code.
inspector-terminal-dynamic-color =
    .override-tooltip = Overridden color set by escape sequences.
    .default-tooltip = Default color from configuration.
    .unset = (unset)

# The table of terminal modes. The modes' names stay in English.
inspector-terminal-modes = Modes
    .window = Terminal Modes
    .number = Number
    .name = Name

## The inspector: the Screen panel

# The names of two of the windows the Screen panel docks together. The third
# is PageList, the name of Ghostty's type, and stays in English.
inspector-screen-window-info = Info
inspector-screen-window-cell = Cell

# Shown above the panel when it shows a screen, primary or alternate, that is
# not the one the terminal is currently drawing.
inspector-screen-inactive-warning = ⚠ Viewing inactive screen

# .hyperlink-none stands in place of a hyperlink when the cursor has none.
inspector-screen-cursor = Cursor
    .position = Position (x, y)
    .position-tooltip = The current cursor position in the terminal grid (0-indexed).
    .hyperlink = Hyperlink
    .hyperlink-tooltip = The active OSC 8 hyperlink for newly printed characters.
    .hyperlink-none = (none)
    .pending-wrap = Pending Wrap
    .pending-wrap-tooltip = The 'last column flag' (LCF). If set, the next character will force a soft-wrap to the next line.
    .protected = Protected
    .protected-tooltip = If enabled, new characters will have the protected attribute set, preventing erasure by certain sequences.

# The keyboard protocol's own names, kitty and legacy, and the names of the
# kitty keyboard flags stay in English.
inspector-screen-keyboard = Keyboard
    .mode = Mode
    .xterm-modify-keys = Xterm modify keys

# .click-handling-none stands in place of the click handling when a prompt
# asked for none.
inspector-screen-semantic-prompt = Semantic Prompt
    .seen = Seen
    .seen-tooltip = Whether any semantic prompt markers (OSC 133) have been seen in this screen.
    .click-handling = Click Handling
    .click-handling-tooltip = How click events are handled in prompts. Set via 'cl' or 'click_events' options in OSC 133.
    .click-handling-none = (none)

# $bytes is a size in bytes, and $kib the same size in kibibytes.
inspector-screen-kitty-graphics = Kitty Graphics
    .disabled = (Kitty graphics are disabled)
    .memory-usage = Memory Usage
    .memory-usage-value = { $bytes ->
        [one] { $bytes } byte
       *[other] { $bytes } bytes
    } ({ $kib } KiB)
    .memory-limit = Memory Limit
    .memory-limit-value = { $bytes ->
        [one] { $bytes } byte
       *[other] { $bytes } bytes
    } ({ $kib } KiB)
    .image-count = Image Count
    .placement-count = Placement Count
    .image-loading = Image Loading

# $bytes is a size in bytes, and $kib the same size in kibibytes.
inspector-screen-other-state = Other Screen State
    .memory-usage = Memory Usage
    .memory-usage-value = { $bytes ->
        [one] { $bytes } byte
       *[other] { $bytes } bytes
    } ({ $kib } KiB)
    .memory-limit = Memory Limit
    .memory-limit-value = { $bytes ->
        [one] { $bytes } byte
       *[other] { $bytes } bytes
    } ({ $kib } KiB)
    .viewport-location = Viewport Location

## The inspector: the Page panel

# The header of one page of a PageList. $index is the page's position in the
# list, counting from 0. Beside it: .size, the page's size, $cols columns by
# $rows rows; .row-range, the rows of the whole list the page holds, $start to
# $end inclusive; and marks for the page's state, .active to .dirty.
inspector-page-tree-node = Page { $index }
    .size = { $cols }c x { $rows }r
    .row-range = rows { $start }..{ $end }
    .active = active
    .viewport = viewport
    .compressed = compressed
    .dirty = dirty

# A section and the table under it, about the memory the page manages.
# $kib is a size in kibibytes.
inspector-page-managed-memory = Managed Memory
    .memory-size = Memory Size
    .memory-size-tooltip = Memory allocated for this page. Note the backing memory may be a larger allocation from which this page uses a portion.
    .memory-size-value = { $kib } KiB
    .resource = Resource
    .used = Used
    .capacity = Capacity
    .columns = Columns
    .columns-tooltip = Number of columns in the terminal grid.
    .rows = Rows
    .rows-tooltip = Number of rows in this page.
    .styles = Styles
    .styles-tooltip = Unique text styles (colors, attributes) currently in use.
    .graphemes = Graphemes
    .graphemes-tooltip = Extended grapheme clusters for multi-codepoint characters.
    .strings = Strings (bytes)
    .strings-tooltip = String storage for hyperlink URIs and other text data.
    .hyperlink-map = Hyperlink Map
    .hyperlink-map-tooltip = Maps cell positions to hyperlink IDs.
    .hyperlink-ids = Hyperlink IDs
    .hyperlink-ids-tooltip = Unique hyperlink definitions (URI + optional ID).

# A section listing the text styles the page holds, and its table's columns.
# .refs is how many cells use the style.
inspector-page-styles = Styles
    .none = (no styles in use)
    .id = ID
    .refs = Refs
    .style = Style

# Opens a style's details in the styles table.
inspector-page-style-details = Details

# A section listing the hyperlinks the page holds, and its table's columns.
# .refs is how many cells use the hyperlink; .explicit-id is the id= parameter
# of an OSC 8 hyperlink, when it was given one.
inspector-page-hyperlinks = Hyperlinks
    .none = (no hyperlinks in use)
    .id = ID
    .refs = Refs
    .explicit-id = Explicit ID
    .uri = URI

# A section with a table of the page's rows, and its columns. Most columns are
# flags of a row: whether it is dirty, soft-wrapped, a continuation of a
# wrapped row, has styled cells, graphemes or hyperlinks, and holds a kitty
# graphics placeholder. .text counts the cells with text in them;
# .continuation is short for continuation, a row continuing a soft-wrapped
# one; .flag-set is shown in a flag column when the flag is set.
inspector-page-rows = Rows
    .row = Row
    .text = Text
    .dirty = Dirty
    .wrap = Wrap
    .continuation = Cont
    .styled = Styled
    .grapheme = Grapheme
    .link = Link
    .prompt = Prompt
    .kitty = Kitty
    .flag-set = yes

## The inspector: the PageList panel

# The text at the top of the panel. PageList is the name of a type in
# Ghostty's source code.
inspector-pagelist-intro = PageList manages the backing pages that hold scrollback and the active terminal grid. Each page is a contiguous memory buffer with its own rows, cells, style set, grapheme map, and hyperlink storage.

inspector-pagelist-overview = Overview
    .active-grid = Active Grid
    .active-grid-tooltip = Active viewport size in columns x rows.
    .pages = Pages
    .pages-tooltip = Total number of pages in the linked list.
    .total-rows = Total Rows
    .total-rows-tooltip = Total rows represented by scrollback + active area.
    .scrollback-limit = Scrollback Limit
    .scrollback-limit-tooltip =
        Maximum uncompressed logical page memory before the oldest
        history is evicted. Minimum page allocation sizes can make
        current usage temporarily exceed this value.
    .viewport = Viewport
    .viewport-tooltip = Current viewport anchoring mode.
# The size of the terminal grid, in the Active Grid row: "c" is short for
# columns and "r" for rows.
# $cols is the number of columns; $rows is the number of rows.
inspector-pagelist-overview-active-grid-size = { $cols }c x { $rows }r

inspector-pagelist-compression = Page Compression
    .platform-support = Platform Support
    .platform-support-tooltip = Whether this target can discard physical page memory while retaining its virtual address range. The scrollback-compression setting may still disable automatic compression on a supported platform.
    .supported = supported
    .unsupported = unsupported
    .page-states = Page States
    .page-states-tooltip = Compressed pages retain an encoded allocation while their raw mapping is decommitted. Resident pages still have physical raw backing. Active, visible, and recently changed pages are expected to be resident.
    .uncompressed-size = Uncompressed Size
    .uncompressed-size-tooltip = Total size of all raw page mappings. This is the approximate page backing memory required if no pages were compressed and is also the virtual address space retained across compression.
    .compressed-storage = Compressed Storage
    .compressed-storage-tooltip = Encoded allocation size compared with the original raw size of only the compressed pages. The percentage is the compression ratio, so smaller is better. Raw physical pages have been discarded.
    .compressed-storage-none = none
    .estimated-resident = Estimated Resident
    .estimated-resident-tooltip = Physical page backing estimated to remain after compression: resident raw allocations, including unused pool tails, plus encoded storage. Node and allocator metadata and unrelated terminal memory are excluded.
    .estimated-savings = Estimated Savings
    .estimated-savings-tooltip = Physical page backing avoided across the complete PageList. This is decommitted raw memory minus replacement encoded storage and is not a measurement of total process RSS.
# The value of the Page States row.
# $compressed is the number of compressed pages; $resident is the number of
# resident pages.
inspector-pagelist-compression-page-states = { $compressed } compressed, { $resident } resident
# The value of the Compressed Storage row.
# $encoded and $raw are sizes, already written with their units, such as
# "1.50 MiB"; $ratio is a percentage with one decimal place.
inspector-pagelist-compression-storage = { $encoded } encoded / { $raw } raw ({ $ratio }%)
# The value of the Estimated Savings row.
# $savings is a size, already written with its unit, such as "1.50 MiB";
# $percent is a percentage with one decimal place.
inspector-pagelist-compression-savings = { $savings } ({ $percent }% of raw page memory)

# Sizes of memory in the PageList panel. MiB and KiB are binary units
# (1024 × 1024 and 1024 bytes), and B is the symbol for bytes.
# $mib is a number of mebibytes, with two decimal places.
inspector-pagelist-size-mib = { $mib } MiB
# $kib is a number of kibibytes, with one decimal place.
inspector-pagelist-size-kib = { $kib } KiB
# $bytes is a number of bytes.
inspector-pagelist-size-bytes = { $bytes } B

inspector-pagelist-scrollbar-regions = Scrollbar & Regions

inspector-pagelist-scrollbar = Scrollbar
    .total = Total
    .total-tooltip = Total number of scrollable rows including scrollback and active area.
    .offset = Offset
    .offset-tooltip = Current scroll position as row offset from the top of scrollback.
    .length = Length
    .length-tooltip = Number of rows visible in the viewport.

# A table of the regions of the screen. The regions are named by their names
# in Ghostty's source code (active, viewport, screen, history), which stay in
# English; the tooltips refer to them by those names, in quotes. (n/a) is
# shown in place of a corner that is not in the region, and (empty) in place
# of the bottom-right corner of a region with no rows.
inspector-pagelist-regions = Regions
    .region = Region
    .top-left = Top-Left
    .bottom-right = Bottom-Right
    .active-tooltip = The active area where a running program can jump the cursor and make changes. This is the 'editable' part of the screen. Bottom-right includes the full height of the screen, including rows that may not be written yet.
    .viewport-tooltip = The visible viewport. If the user has scrolled, top-left changes. Bottom-right is the last written row from the top-left.
    .screen-tooltip = Top-left is the furthest back in scrollback history. Bottom-right is the last written row. Unlike 'active', this only contains written rows.
    .history-tooltip = Same top-left as 'screen' but bottom-right is the line just before the top of 'active'. Contains only the scrollback history.
    .top-left-none = (n/a)
    .bottom-right-none = (n/a)
    .bottom-right-empty = (empty)

# A table of the positions in the terminal that Ghostty keeps track of
# ("pins"). In the Context column, .screen-out-of-range is shown for a pin
# that is not on the screen; the rest of that column reads "screen (3, 14)",
# where "screen" is the name of the region and stays in English. The Dirty
# column says whether the pin's row has changed since it was last drawn, or
# that its page is compressed and cannot tell. In the State column, a
# "garbage" pin is one whose position is no longer valid.
inspector-pagelist-tracked-pins = Tracked Pins
    .index = Index
    .pin = Pin
    .context = Context
    .dirty = Dirty
    .state = State
    .screen-out-of-range = screen (out of range)
    .is-dirty = dirty
    .is-clean = clean
    .is-compressed = compressed
    .active-top = active top
    .viewport-top = viewport top
    .garbage = garbage
    .viewport-pin = viewport pin
    .tracked = tracked

inspector-pagelist-pages = Pages
    .tooltip = Pages are shown most-recent first. Each page holds a grid of rows/cells plus metadata tables for styles, graphemes, strings, and hyperlinks.
    .copy-failed = (unable to copy compressed page)

# The text at the top of the cell inspector, where the user picks a cell by
# its coordinates.
inspector-pagelist-cell-chooser-intro = Inspect a cell by choosing a coordinate space and entering the X/Y position. The inspector resolves the point into the page list and displays the cell contents.
inspector-pagelist-cell-chooser = Cell Inspector
    .tooltip = Choose the coordinate space and X/Y position (0-indexed).
    .no-rows = (region has no rows)
    .out-of-range = (cell out of range)
    .copy-failed = (unable to copy compressed page)
    .style = Style
    .hyperlink = Hyperlink
    .grapheme = Grapheme
# The coordinates that can be entered; x and y are the two axes.
# $x is the largest column; $y is the largest row.
inspector-pagelist-cell-chooser-range = Range: x 0..{ $x }, y 0..{ $y }

inspector-pagelist-cell-hyperlink =
    .status = Status
    .missing = (missing link data)
    .id = ID
    .id-empty = (empty)
    .uri = URI
    .uri-empty = (empty)
    .ref-count = Ref Count

inspector-pagelist-cell-grapheme =
    .status = Status
    .missing = (missing grapheme data)
    .extra-codepoints = Extra Codepoints
    .none = (none)

# A table of the properties of one cell. .grapheme-missing is shown in the
# list of a cell's extra codepoints when they cannot be found. In
# .width-tooltip, narrow, wide and spacer are the names of the values shown in
# that row, which stay in English.
inspector-pagelist-cell-info =
    .grid-position = Grid Position
    .grid-position-tooltip = The cell's X/Y coordinates in the selected region.
    .page-location = Page Location
    .page-location-tooltip = Row and column indices within the backing page.
    .content = Content
    .content-tooltip = Content tag describing how the cell data is stored.
    .codepoint = Codepoint
    .codepoint-tooltip = Primary Unicode codepoint for the cell.
    .codepoint-empty = (empty)
    .grapheme = Grapheme
    .grapheme-tooltip = Extra codepoints that combine with the primary codepoint to form the grapheme cluster.
    .grapheme-missing = (missing)
    .width = Width Property
    .width-tooltip = Character width property (narrow, wide, spacer, etc.).
    .row-flags = Row Flags
    .row-flags-tooltip = Flags set on the row containing this cell.
    .row-flags-none = (none)
    .style-id = Style ID
    .style-id-tooltip = Internal style reference ID for this cell.
    .style = Style
    .style-tooltip = Resolved style for the cell (colors, attributes, etc.).
    .style-default = (default)
    .style-see-below = (see below)
    .hyperlink = Hyperlink
    .hyperlink-tooltip = OSC 8 hyperlink ID associated with this cell.

## The inspector: the Keyboard panel

inspector-key-no-events = No recorded key events. Press a key with the terminal focused to record it.
# The button that forgets every recorded key event.
inspector-key-clear = Clear
# The column headers of the table of recorded key events. The UTF-8 column
# keeps its English name, and the cells hold key and binding action names
# from the code.
inspector-key-events =
    .action = Action
    .key = Key
    .mods = Mods
    .pty-encoding = PTY Encoding
    .binding = Binding
# The mark beside a key that was pressed while composing a character.
inspector-key-composing =
    .tooltip = Composing (dead key)

## The inspector: the Terminal IO panel

# The buttons above the list of escape sequences read from the terminal.
inspector-termio-controls =
    .pause = Pause
    .resume = Resume
    .filter = Filter
    .clear = Clear
    .copy = Copy
    .export = Export to file
inspector-termio-waiting = Waiting for events…
# The columns of the list of events. "Seq" is short for sequence number.
inspector-termio-events =
    .seq = Seq
    .kind = Kind
    .description = Description
# The same columns, in a second (currently unused) event table.
inspector-termio-event-table =
    .seq = Seq
    .kind = Kind
    .description = Description
# The details shown under a selected event.
inspector-termio-event-details =
    .scroll-region = Scroll Region
# The window for choosing which events are recorded. In .text-help, keep
# the lines short, since the window is as wide as its longest line; the
# quoted examples are what the user types and stay as they are.
inspector-termio-filter = Filter
    .future-only = Changed filter settings will only affect future events.
    .text-help =
        Filter by string. Empty displays all, "abc" finds lines
        containing "abc", "abc,xyz" finds lines containing "abc"
        or "xyz", "-abc" excludes lines containing "abc".
    .close = Close

## The inspector: the Renderer panel

inspector-renderer-overlays = Overlays
    .hyperlinks = Hyperlinks
    .semantic-prompts = Semantic Prompts
inspector-renderer-overlay-hyperlinks = Overlay Hyperlinks
    .tooltip = When enabled, highlights OSC 8 hyperlinks.
inspector-renderer-overlay-semantic-prompts = Overlay Semantic Prompts
    .tooltip = When enabled, highlights OSC 133 semantic prompts.
    .colors = Colors:
    .prompt = Prompt
    .input = Input

## The inspector: the Style panel

# A table of the colors and flags of a text style, used by several panels.
# The flags' names (bold, italic, faint, blink, inverse, invisible,
# strikethrough) are Ghostty's own and are shown in English; each
# .<flag>-tooltip explains one.
inspector-style =
    .foreground = Foreground
    .foreground-tooltip = The foreground (text) color
    .background = Background
    .background-tooltip = The background (cell) color
    .underline = Underline
    .underline-tooltip = The underline color, if underlines are enabled.
    .bold-tooltip = Text will be rendered with bold weight.
    .italic-tooltip = Text will be rendered in italic style.
    .faint-tooltip = Text will be rendered with reduced intensity.
    .blink-tooltip = Text will blink.
    .inverse-tooltip = Foreground and background colors are swapped.
    .invisible-tooltip = Text will be invisible (hidden).
    .strikethrough-tooltip = Text will have a line through it.
    .unset-note = (Any styles not shown are not currently set)

# A color in a style. .default is shown when the style leaves the color as
# the terminal's default.
inspector-style-color =
    .default = default

# A color from the terminal's 256-color palette; $index is its index.
inspector-style-color-palette = Palette { $index }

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

## The macOS app
##
## Everything from here to the command palette's commands is shown only by
## the macOS app. Where it shows the same element as the GTK app, with the
## same English -- the clipboard dialog's title, the command palette, the
## notification when a command finishes -- it uses the messages above.

## The menu bar (macOS). Each menu is one message: its value is the menu's
## title, and each attribute is one of its items.

macos-menu-app = { -app-name }
    .about = About { -app-name }
    .check-for-updates = Check for Updates...
    .preferences = Preferences…
    .reload-config = Reload Configuration
    .secure-input = Secure Keyboard Entry
    .set-default-terminal = Make { -app-name } the Default Terminal
    .services = Services
    .hide = Hide { -app-name }
    .hide-others = Hide Others
    .show-all = Show All
    .quit = Quit { -app-name }

macos-menu-file = File
    .new-window = New Window
    .new-tab = New Tab
    .split-right = Split Right
    .split-left = Split Left
    .split-down = Split Down
    .split-up = Split Up
    .close = Close
    .close-tab = Close Tab
    .close-window = Close Window
    .close-all-windows = Close All Windows

# $action is what undoing or redoing would do: one of macos-undo-action's
# attributes, so "Undo Close Tab".
macos-menu-edit = Edit
    .undo = Undo
    .undo-action = Undo { $action }
    .redo = Redo
    .redo-action = Redo { $action }
    .copy = Copy
    .paste = Paste
    .paste-selection = Paste Selection
    .select-all = Select All
    .find = Find

# The Find submenu of the Edit menu.
macos-menu-find =
    .find = Find...
    .find-next = Find Next
    .find-previous = Find Previous
    .hide-find-bar = Hide Find Bar
    .use-selection = Use Selection for Find
    .jump-to-selection = Jump to Selection

macos-menu-view = View
    .reset-font-size = Reset Font Size
    .increase-font-size = Increase Font Size
    .decrease-font-size = Decrease Font Size
    .command-palette = Command Palette
    .change-tab-title = Change Tab Title...
    .change-terminal-title = Change Terminal Title...
    .read-only = Terminal Read-only
    .quick-terminal = Quick Terminal
    .inspector = Terminal Inspector

macos-menu-window = Window
    .minimize = Minimize
    .zoom = Zoom
    .toggle-full-screen = Toggle Full Screen
    .toggle-visibility = Show/Hide All Terminals
    .zoom-split = Zoom Split
    .previous-split = Select Previous Split
    .next-split = Select Next Split
    .select-split = Select Split
    .resize-split = Resize Split
    .default-size = Return To Default Size
    .float-on-top = Float on Top
    .use-as-default = Use as Default
    .bring-all-to-front = Bring All to Front

# The Select Split submenu of the Window menu.
macos-menu-select-split =
    .above = Select Split Above
    .below = Select Split Below
    .left = Select Split Left
    .right = Select Split Right

# The Resize Split submenu of the Window menu.
macos-menu-resize-split =
    .equalize = Equalize Splits
    .divider-up = Move Divider Up
    .divider-down = Move Divider Down
    .divider-left = Move Divider Left
    .divider-right = Move Divider Right

macos-menu-help = Help
    .help = { -app-name } Help

# What Undo and Redo in the Edit menu name (macos-menu-edit.undo-action).
macos-undo-action =
    .new-window = New Window
    .new-tab = New Tab
    .new-split = New Split
    .close-terminal = Close Terminal
    .close-tab = Close Tab
    .close-other-tabs = Close Other Tabs
    .close-tabs-right = Close Tabs to the Right
    .close-window = Close Window
    .close-all-windows = Close All Windows
    .move-split = Move Split

## The other menus (macOS)

# The menu shown by right-clicking Ghostty's icon in the Dock.
macos-dock-menu =
    .new-window = New Window
    .new-tab = New Tab

# The menu shown by right-clicking a terminal.
macos-context-menu =
    .copy = Copy
    .paste = Paste
    .split-right = Split Right
    .split-left = Split Left
    .split-down = Split Down
    .split-up = Split Up
    .close-split = Close Split
    .reset = Reset Terminal
    .inspector = Toggle Terminal Inspector
    .read-only = Terminal Read-only
    .change-tab-title = Change Tab Title...
    .change-terminal-title = Change Terminal Title...

# What Ghostty adds to the menu shown by right-clicking a tab: two items, and
# a palette of colors headed .color, each color's name shown as a tooltip.
macos-tab-menu =
    .close-tabs-right = Close Tabs to the Right
    .rename = Rename Tab...
    .color = Tab Color
    .none = None
    .blue = Blue
    .purple = Purple
    .pink = Pink
    .red = Red
    .orange = Orange
    .yellow = Yellow
    .green = Green
    .teal = Teal
    .graphite = Graphite

## Buttons (macOS)

# OK and Cancel, shared by every dialog that has them. They acknowledge or
# dismiss a dialog without acting on anything, so their wording does not
# depend on the dialog, and AppKit's own panels word them once too. A button
# that does something -- Close, Allow, Paste -- belongs to its dialog.
macos-button =
    .ok = OK
    .cancel = Cancel

## Asking before closing something with a running process in it (macOS).
## Each heading is followed by its body.

macos-close-confirm-dialog =
    .terminal = Close Terminal?
    .terminal-body = The terminal still has a running process. If you close the terminal the process will be killed.
    .tab = Close Tab?
    .tab-body = The terminal still has a running process. If you close the tab the process will be killed.
    .other-tabs = Close Other Tabs?
    .other-tabs-body = At least one other tab still has a running process. If you close the tab the process will be killed.
    .tabs-right = Close Tabs on the Right?
    .tabs-right-body = At least one tab to the right still has a running process. If you close the tab the process will be killed.
    .window = Close Window?
    .window-body = All terminal sessions in this window will be terminated.
    .all-windows = Close All Windows?
    .all-windows-body = All terminal sessions will be terminated.
    .quit = Quit { -app-name }?
    .quit-body = The terminal still has a running process. If you quit, the process will be killed.
    .close = Close
    .close-all-windows = Close All Windows
    .terminate = Terminate

# Asked instead when several windows have running processes. $count is how
# many, and is always more than one.
macos-review-windows-dialog =
    .quitting = You have { $count } windows with running processes. Do you want to review these windows before quitting?
    .closing = You have { $count } windows with running processes. Do you want to review these windows before closing?
    .body = If you don't review your windows, any running processes will be terminated
    .review = Review Windows...
    .terminate = Terminate Processes
    .close = Close

## Other dialogs (macOS)

macos-title-dialog =
    .tab = Change Tab Title
    .terminal = Change Terminal Title
    .body = Leave blank to restore the default.

# Opening a file with Ghostty, by dropping it on the Dock icon or from
# the Finder, runs it. $path is the file.
macos-execute-file-dialog = Allow { -app-name } to execute "{ $path }"?
    .allow = Allow
    .refused = Cannot Execute File
    .refused-body = This file's path contains hidden control characters, which could make { -app-name } run a different command than the one shown.

# $error is the system's own description of what went wrong.
macos-default-terminal-error = Failed to Set Default Terminal
    .body = { -app-name } could not be set as the default terminal application.
    .error = Error: { $error }

macos-new-tab-error = Cannot Create New Tab
    .fullscreen = New tabs are unsupported while in non-native fullscreen. Exit fullscreen and try again.
    .quick-terminal = Tabs aren't supported in the Quick Terminal.

macos-tabs-disabled-error = Tabs are disabled
    .body = Enable window decorations to use tabs

# Shortcuts asking to control Ghostty. The .remember attributes label a
# checkbox; $count is how many of the unit named.
macos-permission-dialog =
    .shortcuts = Allow Shortcuts to interact with { -app-name }?
    .allow = Allow
    .deny = Don't Allow
    .remember-seconds =
        { $count ->
            [one] Remember my decision for { $count } second
           *[other] Remember my decision for { $count } seconds
        }
    .remember-minutes =
        { $count ->
            [one] Remember my decision for { $count } minute
           *[other] Remember my decision for { $count } minutes
        }
    .remember-hours =
        { $count ->
            [one] Remember my decision for { $count } hour
           *[other] Remember my decision for { $count } hours
        }
    .remember-one-day = Remember my decision for one day
    .remember-days =
        { $count ->
            [one] Remember my decision for { $count } day
           *[other] Remember my decision for { $count } days
        }

# Opening a link found in the terminal's output. $app is the application
# that will open it.
macos-open-link-dialog = Open Link from Terminal Output?
    .body = This link will open in “{ $app }”. Only continue if you recognize and trust the destination.
    .body-default-app = This link will open in the default application. Only continue if you recognize and trust the destination.
    .open = Open Link

# A link from the terminal's output that is refused. The body is one of the
# reasons.
macos-blocked-link-dialog = { -app-name } Blocked This Link
    .malformed = The target is not an absolute URL with a scheme.
    .unsafe-characters = The target contains invisible or line-breaking characters.
    .invalid-web-url = The web target does not contain a valid host.
    .inaccessible-file = The local target does not exist or is not a regular file or directory.
    .unsafe-file = Opening this local target could execute code.
    .copy = Copy Link

# The parts of the clipboard dialog whose wording differs from the GTK
# app's. $mime is a data type, such as image/png, and $bytes its size: a
# line shown for each kind of data that is not text.
macos-clipboard-confirm-dialog =
    .paste-body = Pasting this text to the terminal may be dangerous as it looks like some commands may be executed.
    .read-body =
        An application is attempting to read from the clipboard.
        The current clipboard contents are shown below.
    .write-body =
        An application is attempting to write to the clipboard.
        The content to write is shown below.
    .deny = Deny
    .paste = Paste
    .allow = Allow
    .remember = Remember this choice for the session
    .other-data =
        { $bytes ->
            [one] { $mime } ({ $bytes } byte)
           *[other] { $mime } ({ $bytes } bytes)
        }

# $count is how many errors there are. The rest of the dialog uses
# config-errors-dialog.
macos-config-errors-dialog =
    { $count ->
        [one] { $count } error was found while loading the configuration. Please review the errors below and reload your configuration or ignore the erroneous lines.
       *[other] { $count } errors were found while loading the configuration. Please review the errors below and reload your configuration or ignore the erroneous lines.
    }

macos-settings = Coming Soon. 🚧
    .body = You can't configure settings in the GUI yet. To modify settings, edit the file at $HOME/.config/ghostty/config.ghostty and restart { -app-name }.

# The about window. "GitHub" is a name and is not translated.
macos-about =
    .tagline =
        Fast, native, feature-rich terminal
        emulator pushing modern features.
    .version = Version
    .tip-release = Tip Release
    .build = Build
    .commit = Commit
    .docs = Docs
    .copy-icon-config = Copy Icon Config
    .icon = { -app-name } Application Icon
    .icon-hint = Click to cycle through icon variants

macos-services-error = Could not load any text from the clipboard.

## Updates (macOS)

# The update indicator in the title bar, and its entries in the command
# palette. $version is the new version, and $percent a whole number from
# 0 to 100.
macos-update-status =
    .permission = Enable Automatic Updates?
    .checking = Checking for Updates…
    .available = Update Available
    .available-version = Update Available: { $version }
    .downloading = Downloading…
    .downloading-percent = Downloading: { $percent }%
    .preparing-percent = Preparing: { $percent }%
    .restart = Restart to Complete Update
    .installing = Installing…
    .not-found = No Updates Available
    .permission-description = Configure automatic update preferences
    .checking-description = Please wait while we check for available updates
    .available-description = Download and install the latest version
    .downloading-description = Downloading the update package
    .preparing-description = Extracting and preparing the update
    .ready-description = The update is ready. Version: { $version }
    .installing-description = Installing update and preparing to restart
    .not-found-description = You are running the latest version
    .error-description = An error occurred during the update process
    .install = Update { -app-name } and Restart
    .cancel = Cancel or Skip Update
    .cancel-description = Dismiss the current update process
    .commit-notes = View GitHub Commit
    .tip-notes = Changes Since This Tip Release
    .release-notes = View Release Notes

# The popover shown by clicking the update indicator.
macos-update-popover =
    .permission = Enable automatic updates?
    .permission-body = { -app-name } can automatically check for updates in the background.
    .not-now = Not Now
    .allow = Allow
    .checking = Checking for updates…
    .available = Update Available
    .version = Version:
    .size = Size:
    .released = Released:
    .skip = Skip
    .later = Later
    .install = Install and Relaunch
    .downloading = Downloading Update
    .preparing = Preparing Update
    .not-found = No Updates Found
    .not-found-body = You're already running the latest version.
    .failed = Update Failed
    .retry = Retry

# Checking for updates again while one waits for a restart to be installed.
macos-update-restart-dialog = Restart Required
    .body = The update is ready. Please restart the application to complete the installation.
    .version = Version:
    .released = Released:
    .restart-now = Restart Now
    .restart-later = Restart Later

## A terminal and its window (macOS)

# What a terminal shows in place of its contents when it could not start.
macos-surface-error = Oh, no. 😭
    .renderer = The renderer has failed. This is usually due to exhausting available GPU memory. Please free up available resources.
    .init = The terminal failed to initialize. Please check the logs for more information. This is usually a bug.

# Shown in a terminal whose command has exited, as Markdown: the duration
# is in bold code. $duration is how long it ran.
macos-child-exited =
    .exited = Process exited. Press any key to close the terminal.
    .exited-after = Process exited after **`{ $duration }`**. Press any key to close the terminal.

# Shown in a window while Ghostty is starting.
macos-loading = Loading

macos-search-overlay =
    .placeholder = Search

# A badge on a read-only terminal, and the popover that explains it.
macos-read-only =
    .badge = Read-only
    .label = Read-only terminal
    .heading = Read-Only Mode
    .body = This terminal is in read-only mode. You can still view, select, and scroll through the content, but no input events will be sent to the running application.
    .disable = Disable

# A badge shown while a key table or key sequence is active, and the popover
# that explains it.
macos-key-state =
    .key-table = Key Table
    .key-table-body = A key table is a named set of keybindings, activated by some other key. Keys are interpreted using this table until it is deactivated.
    .key-sequence = Key Sequence
    .key-sequence-body = A key sequence is a series of key presses that trigger an action. A pending key sequence is currently active.

# The popover shown by clicking the Secure Input indicator. It names the
# menu item that turns Secure Input on, as Markdown code.
macos-secure-input =
    Secure Input is active. Secure Input is a macOS security feature that
    prevents applications from reading keyboard events. This is enabled
    automatically whenever { -app-name } detects a password prompt in the terminal,
    or at all times if `{ macos-menu-app } > { macos-menu-app.secure-input }` is active.

macos-debug-warning = You're running a debug build of { -app-name }! Performance will be degraded.
    .details =
        Debug builds of { -app-name } are very slow and you may experience
        performance problems. Debug builds are only recommended during
        development.
    .label = Debug build warning
    .value = Debug builds of { -app-name } are very slow and you may experience performance problems. Debug builds are only recommended during development.

# The button on a notification from a terminal that brings that terminal
# forward.
macos-notification =
    .show = Show

# What a window shows when something has gone badly wrong.
macos-error-view = Oh, no. 😭
    .body =
        Something went fatally wrong.
        Check the logs and restart { -app-name }.

macos-window =
    .reset-zoom = Reset Zoom
    .reset-split-zoom = Reset Split Zoom

# Read aloud by VoiceOver: a terminal, the splits between terminals, and the
# dividers between splits.
macos-accessibility =
    .terminal = Terminal content area
    .pane = Terminal pane
    .horizontal-split = Horizontal split view
    .vertical-split = Vertical split view
    .left-pane = Left pane
    .right-pane = Right pane
    .top-pane = Top pane
    .bottom-pane = Bottom pane
    .horizontal-divider = Horizontal split divider
    .vertical-divider = Vertical split divider
    .horizontal-divider-hint = Drag to resize the left and right panes
    .vertical-divider-hint = Drag to resize the top and bottom panes

# Read aloud by VoiceOver for the progress bar a program can show in a
# terminal. $percent is a whole number from 0 to 100.
macos-progress-bar =
    .label = Terminal progress
    .label-error = Terminal progress - Error
    .label-paused = Terminal progress - Paused
    .label-indeterminate = Terminal progress - In progress
    .percent = { $percent } percent complete
    .failed = Operation failed
    .paused = Operation paused at completion
    .in-progress = Operation in progress
    .indeterminate = Indeterminate progress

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
