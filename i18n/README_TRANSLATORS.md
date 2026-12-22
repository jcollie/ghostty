# Localizing Ghostty: The Translators' Guide

First of all, thanks for helping us localize Ghostty!

Ghostty's translations are written in [Fluent](https://projectfluent.org/), a
localization format designed so that the grammar of a sentence belongs to the
translator. You need nothing but a text editor to work on them. If the syntax
is new to you, the [Fluent Syntax Guide](https://projectfluent.org/fluent/guide/)
covers all of it in a few pages; most of Ghostty's messages use only the first
of them.

## Terms

- **Message**: one piece of text in the interface, named by a **message
  identifier** such as `title-dialog`. A message may have **attributes**,
  written `.cancel` beneath it, for the other parts of the same element: a
  dialog's heading is the message's value, and its body and buttons are its
  attributes.
- **Source catalog**: `i18n/en-US.ftl`, the English that every translation is
  a translation of. Ghostty's code asks for messages by identifier, and the
  build fails if it asks for one the source catalog does not define.
- **Translation**: any other `.ftl` file in `i18n/`.
- **Locale chain**: the translations Ghostty tries, in order, for each message.
  It starts with the languages you have asked for, best first, and always ends
  with the source catalog, so a message a translation does not have yet is
  shown in English rather than not at all.

## Locale names

Translation files are named by their [BCP 47 language
tag](https://www.w3.org/International/articles/language-tags/): a language
code (`de`, `es`, `fr`), and then, where a language has regional or script
variations worth telling apart, a region (`es-AR`, Spanish as spoken in
Argentina) or a script (`sr-Latn`, Serbian written in the Latin alphabet).
Use the shortest tag that is right: `de.ftl` serves German speakers in Germany,
Austria and Switzerland alike, and a user whose system asks for `de-AT` is given
it.

## Editing translation files

> [!NOTE]
>
> If the translation file for your language does not yet exist, see
> ["Creating new translation files"](#creating-new-translation-files).

A translation file holds messages like these:

```ftl
# The dialog for configuration errors
config-errors-dialog = Konfigurationsfehler
    .ignore = Ignorieren
    .reload = Konfiguration neu laden
```

The identifier on the left is how Ghostty asks for the message, and must be
copied exactly from the source catalog. Everything to the right of `=` is
yours. Keep the indentation of attributes as it is.

Lines beginning with `#` are comments. The ones in the source catalog explain
where a message appears and what its variables are; read them. You may leave
comments of your own for other translators of your language. A comment goes on
the line _above_ a message, never between its attributes: an indented line
there is part of the text.

### Variables

Some messages contain a variable, written `{ $name }`, which Ghostty fills in:

```ftl
command-palette =
    .focus = Focus: { $title }
```

Put the variable wherever your language needs it, or leave it out if your
language has no use for it — but do not translate or rename it.

### Selectors

A few messages choose between wordings, depending on a variable:

```ftl
title-dialog =
    { $target ->
        [tab] Change Tab Title
        [window] Change Window Title
       *[surface] Change Terminal Title
    }
```

Translate each wording. The keys in brackets are values Ghostty passes and must
stay as they are; the one marked `*` is used when none of the others match, and
there must be exactly one. You may add a selector where English has none, if
your language needs it — on a number, for instance, Fluent picks the right
plural form for your language from its keys `zero`, `one`, `two`, `few`, `many`
and `other`.

### Terms

A _term_ is a name that starts with `-` and is used inside other messages,
never shown on its own. Every catalog defines `-app-name`, Ghostty's name, at
the top of the file, and writes `{ -app-name }` wherever the name appears,
rather than the name itself:

```ftl
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } Geliştiricileri
```

Leave the definition as it is unless your language writes the name differently,
and then change it there, once. An ending or a particle your language attaches
to the name goes right beside the reference, as in `{ -app-name }’nin`. Where
the name itself has to change with grammatical case, a term can carry a
variant for each case; the [Fluent Syntax
Guide](https://projectfluent.org/fluent/guide/terms.html) shows how.

A translation that uses `{ -app-name }` must define it: terms are not shared
between catalogs, and `zig build test-i18n` reports one that is missing.

### The inspector

The messages whose identifiers start with `inspector-` belong to the terminal
inspector, a developer tool, like a web browser's, for looking at a
terminal's state. Translate them last, if at all. Its readers compare what it
shows with specifications and with Ghostty's source code, so the names from
those are not in the catalog and stay in English: escape sequences (`OSC 8`,
`DECSET`), modes, key and event names, and Ghostty's own types (`PageList`).
Keep any such name that appears inside a message as it is.

The inspector draws its own text, with a font of its own, and finds a system
font for any character that font lacks; a translation into any script is
shown, provided the system has a font for it.

### The macOS app

The messages whose identifiers start with `macos-` belong to the macOS app
alone; everything else in the catalog is the GTK app's, the inspector's, or
shared by both. The macOS menu bar's items are messages of their own,
`macos-menu-*`, because they follow Apple's wording and grouping rather than
GNOME's.

Three parts of the macOS app are read by the system outside Ghostty, and are
not in the catalog yet, so they stay in English for now: the actions Ghostty
offers to Shortcuts, the prompts macOS shows when Ghostty asks for a
permission, and the AppleScript dictionary.

### What you may leave out

Anything. A message missing from a translation is shown in English, and the
rest of the translation is unaffected. That is also what happens to a message
that does not parse: Fluent skips it, and only it.

## Creating new translation files

Copy `i18n/en-US.ftl` to `i18n/X.ftl`, where `X` is your [locale
name](#locale-names), replace the header comment with your language's name, and
translate. Delete anything you do not want to translate yet.

There is no list of languages to update: every `.ftl` file in `i18n/` is built
into Ghostty.

Before opening a pull request with the new translation file, add it to
`CODEOWNERS`, as described in ["Localization teams"](#localization-teams).

## Checking translations

`zig build test-i18n` checks every translation the way Ghostty will read it,
with zig-fluent's `fluent` tool, and names the line of anything wrong: text that
does not parse, a variable Ghostty never passes, a message or attribute the
source catalog no longer has, or a comment indented into a message where it
becomes text. Untranslated messages are not errors. `zig build i18n-status`
prints how complete each translation is.

## Viewing translations

Run `zig build run`. Ghostty uses your system language by default; if your
translations are for a different language, use
`zig build run -- --language=X` (where `X` is your locale name, written with an
underscore, as in `pt_BR`). You can also set the `LANGUAGE` environment
variable to it.

On macOS, Ghostty follows the order of languages in System Settings, under
General → Language & Region. To try one language without changing that, start
the app with `open -a Ghostty --args -AppleLanguages '(X)'`, with `X` written
with a hyphen, as in `pt-BR`.

On some desktop environments, such as KDE Plasma, Ghostty uses server-side
decorations by default. This hides many strings from the UI, which is
undesirable when viewing your translations. You can force Ghostty to use
client-side decorations with `zig build run -- --window-decoration=client`.

Some English strings appear in several places — the header bar's menu
repeats much of the right-click menu, for example — and each place is its own
message, so that a translation can word them differently.

## Localization teams

Every locale has a _localization team_ consisting of the locale's _maintainers_.
These maintainers are responsible for upkeep of their locale's translations.
Anyone can contribute strings for any language's translations, and may also
volunteer to join that locale's team; a locale maintainer is only distinguished
from other speakers of the language in that:

1. Locale maintainers _declare commitment_ to updating their translations.
2. Locale maintainers are _occasionally pinged_, via GitHub's mentions, when
   there are untranslated strings.
3. Locale maintainers are _informed of updates_ to the translations they
   maintain via GitHub's review requests.

That's all there is to it, really. If you wish, you may leave your localization
teams at any point in the future.

Each localization team must have at least two maintainers, who can review each
other's translations. Likewise, if you open a pull request for a new language,
it won't be merged until at least two people volunteer. You—the creator of the
PR—likely intend to continue helping out with them, so please make it clear
up-front if that is not your intent.

There is no requirement that locale maintainers must not know each other. If you
are adding translations for languages that have few speakers, you might wish to
ask a friend of yours who also speaks that language whether they'd be willing to
help with Ghostty translations.

### `CODEOWNERS`

Localization teams are represented as teams in the Ghostty GitHub organization.
GitHub reads a `CODEOWNERS` file, which maps files to teams, to identify
relevant maintainers. When **introducing support for a language**, you should
add the `.ftl` file to `CODEOWNERS`.

To do this, find the `# Localization` section near the bottom of the file, and
add a line like so:

```diff
 # Localization
 /i18n/README_TRANSLATORS.md @ghostty-org/manager
 /i18n/en-US.ftl @ghostty-org/manager
 /i18n/zh-CN.ftl @ghostty-org/zh_CN
+/i18n/X.ftl @ghostty-org/yy_ZZ
```

`X.ftl` here is the name of the translation file you created. Unlike the
translation file's name, localization team names **always include a language and
country code**; `yy` here is the _language code_, and `ZZ` is the _country
code_.

When adding a new entry, try to keep the list in **alphabetical order** if
possible.

### The Nautilus extension

Ghostty's extension for the GNOME Files app (Nautilus) has one string of its
own, "Open in Ghostty". The extension runs inside Nautilus, which has no
Fluent, so that string is translated with gettext in
`dist/linux/po/<locale>.po`, named the gettext way (`pt_BR`, `sr@latin`). If
your language has no file there yet, copy another, change the header and the
`msgstr`, and add it to `CODEOWNERS` beside your `.ftl` file.

## Style guide

These are general style guidelines for translations. Naturally, the specific
recommended standards differ based on the specific language/locale, but these
should serve as a baseline for the tone and voice of any translation.

- **Prefer an instructive, yet professional tone.**

  In languages that exhibit distinctions based on formality,
  prefer the formality that is expected of instructive material on the internet.
  The user should be considered an equal peer of the program and the translator,
  not an esteemed customer.

- **Use simple to understand language and avoid jargon.**

  Explain concepts that may be familiar in an English-speaking context,
  but are uncommon in your language.

- **Do not overly literally translate foreign concepts to your language.**

  Care should be taken so that your translations make sense to a reader without
  any background knowledge of the English source text. To _localize_ is to
  transfer a concept between languages, not to translate each word at face value.

- **Be consistent with stylistic and tonal choices.**

  Consult the translations made by previous translators, and try to emulate them.
  Do not overwrite someone else's hard work without substantial justification.

- **Make Ghostty fit in with surrounding applications.**

  Follow existing translations for terms and concepts if possible, even when
  they are suboptimal. Follow the writing styles prescribed by the human
  interface guidelines of each platform Ghostty is available for, including the
  [GNOME Human Interface Guidelines](https://developer.gnome.org/hig/guidelines/writing-style.html)
  on Linux, and [Apple's Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/writing)
  on macOS.

## Common issues

Some mistakes are frequently made during translation. The most common ones are
listed below.

### Unicode ellipses

English source strings use the ellipses character, `…`, instead of three full
stops, `...`. If your language uses ellipses, use the ellipses character instead
of three full stops in your translations. You can copy this character from the
English source string itself.

### Title case

Title case is a feature of English writing where most words start with a capital
letter: This Clause Is Written In Title Case. It is commonly found in titles,
hence its name; however, English is one of the only languages that uses title
case. If your language does not use title case, **do not use title case for the
sake of copying the English source**. Please use the casing conventions of your
language instead.

### Braces

`{` and `}` start and end a placeable in Fluent. To write one literally, write
it as a string: `{"{"}`.
