# Localizing Ghostty: The Contributors' Guide

Ghostty's user interface text lives in [Fluent](https://projectfluent.org/)
catalogs in this directory, and is looked up through `src/os/i18n.zig` with
[zig-fluent](https://git.jcollie.dev/jeff/zig-fluent). See
[README_TRANSLATORS.md](README_TRANSLATORS.md) for the terms used here and for
how translations are written.

The core would ideally remain agnostic to localization, as not all consumers of
libghostty are interested in it. App runtimes are responsible for any
localization they add; today that is the GTK app and the macOS app.

## Adding a string

Add a message to `i18n/en-US.ftl`, the source catalog, and ask for it by
identifier. The build turns the source catalog into the `i18n.Id` enum, so a
misspelled or missing identifier is a compile error.

Name messages after the UI element they belong to, and put the parts of one
element — a dialog's body and buttons, a menu's items — in attributes of one
message. Give each place a string appears its own message, even when the
English is the same, so that a translation can word them differently. The one
exception is the macOS app's OK and Cancel buttons, `macos-button`, which only
acknowledge or dismiss a dialog and are worded the same everywhere. Leave a
comment above the message when where it appears, or what a variable holds, is
not obvious from the identifier.

### From Zig

```zig
const i18n = @import("../../../os/main.zig").i18n;

// A message with no arguments: formatted once at startup, borrowed, valid
// for the life of the process, and NUL-terminated for GTK.
const label = gtk.Label.new(i18n.t(.@"window-main-menu.copy"));

// A message with arguments: the caller owns the result.
const title = try i18n.fmt(alloc, .@"config-editor-window-title", &.{
    .{ .name = "path", .value = .{ .string = path } },
});
defer alloc.free(title);
```

Never assemble a sentence from several messages, or glue a message to a value
with `print`: write the whole sentence as one message with a variable, so the
translator controls the word order. Where the wording depends on a value — what
is closing, how many things there are — pass the value and let the message
select on it, rather than choosing between messages in code.

`i18n.sourceText(id)` gives a message's English at compile time, for data that
has to be built at compile time, such as the command palette's default
commands.

### From Blueprint

Write `C_("message-id", "English")`. blueprint-compiler records the identifier
as the element's translation context, and `ui_i18n.setTemplateFromResource`,
which every widget class uses in place of
`gtk.Widget.Class.setTemplateFromResource`, puts the message in the user's
language in place of the English when the class is initialized. The English
must match the source catalog's.

### From Swift

```swift
// A message with no arguments.
alert.messageText = Ghostty.i18n("macos-new-tab-error")

// A message with arguments: a string, or a number for a message to select
// a plural on.
alert.informativeText = Ghostty.i18n(
    "macos-review-windows-dialog.quitting",
    ["count": .number(Double(count))]
)
```

`Ghostty.i18n` is a wrapper around `ghostty_translate` and
`ghostty_translate_args` in `ghostty.h`. The identifier must be a string
literal, so that the build can check it: Swift has no enum of identifiers to
make a misspelling a compile error.

Use `Text(Ghostty.i18n(...))` in SwiftUI. A string literal given to `Text`,
`Button` and the like is a `LocalizedStringKey`, which SwiftUI looks up in a
strings table Ghostty does not have, and parses as Markdown. A message that is
meant to be Markdown says so in its comment and is converted with
`AttributedString(markdown:)` where it is shown.

### From a XIB

Give the menu item an `identifier` that is the message's identifier, and leave
its English `title` in place. `Ghostty.translate(menu:)`, called on the main
menu at launch, replaces the title of every item whose identifier is a
message. The English must match the source catalog's.

## How it is built

Every `.ftl` file in this directory is embedded in Ghostty; there is nothing to
install and nothing to compile. `-Di18n=false` embeds the source catalog alone.

At startup, `i18n.load` takes the languages the user asked for — from
`LANGUAGE`, `LC_ALL`, `LC_MESSAGES` and `LANG`, in the order gettext reads them,
and from the operating system when those say nothing — and matches them
against the embedded translations to make the locale chain.

## Checks

`zig build test`, and `zig build test-i18n` on its own, run zig-fluent's
`fluent check` over the source catalog and `fluent compare` over each
translation against it, with `--strict`. A test in `src/apprt/gtk/ui_i18n.zig`
checks that every Blueprint string's English matches the source catalog's.
`src/build/macos_i18n_check.zig` does the same for the macOS app: every
`Ghostty.i18n` call in `macos/Sources` names a message that exists, with
exactly the arguments that message uses; every `MainMenu.xib` item with a
message identifier has that message's English as its title; and
`CFBundleLocalizations` in `Ghostty-Info.plist` lists every translation, so
that AppKit's own menu items and panels follow the same language.
`zig build i18n-status` tabulates how complete each translation is.

## The Nautilus extension

`dist/linux/ghostty_nautilus.py` runs inside Nautilus, which has no Fluent, so
its one string is translated with gettext, from `dist/linux/po/<locale>.po`,
under the `com.mitchellh.ghostty.nautilus` domain. The build compiles these with
`msgfmt`, which is the only gettext tool it needs.
