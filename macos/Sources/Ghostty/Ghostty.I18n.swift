import AppKit
import GhosttyKit

// Ghostty's interface text comes from its Fluent catalog, i18n/en-US.ftl and
// its translations, the same catalog the GTK app reads. Swift asks for a
// message by its identifier, never by its English.
//
// Every call names its identifier as a string literal -- `Ghostty.i18n("id")`
// -- because the build checks those literals against the catalog on every
// platform: an identifier the catalog lacks, or arguments that do not match
// the message's variables, fail `zig build test` (src/build/macos_i18n_check.zig).

extension Ghostty {
    /// A value given to a message's variable.
    enum I18nArg {
        /// Used as is.
        case string(String)
        /// Formatted for the user's language, and selects a plural form.
        case number(Double)
    }

    /// The message `id` from Ghostty's catalog, in the user's language.
    /// For a message without variables; see `i18n(_:_:)` for the rest.
    static func i18n(_ id: StaticString) -> String {
        lookup(id.description)
    }

    /// The message `id` from Ghostty's catalog, in the user's language,
    /// with each of its variables given a value: `["count": .number(2)]`.
    /// Each value is wrapped in Unicode isolation marks, which keep
    /// right-to-left text in an argument from rearranging the sentence.
    static func i18n(_ id: StaticString, _ args: KeyValuePairs<String, I18nArg>) -> String {
        // The C strings have to outlive the call, so they are copied and
        // freed afterwards rather than borrowed one closure at a time.
        var owned: [UnsafeMutablePointer<CChar>] = []
        defer { owned.forEach { free($0) } }
        func copy(_ s: String) -> UnsafePointer<CChar>? {
            guard let p = strdup(s) else { return nil }
            owned.append(p)
            return UnsafePointer(p)
        }

        let cArgs: [ghostty_i18n_arg_s] = args.map { name, value in
            switch value {
            case .string(let s):
                return ghostty_i18n_arg_s(
                    name: copy(name),
                    tag: GHOSTTY_I18N_ARG_STRING,
                    string: copy(s),
                    number: 0)
            case .number(let n):
                return ghostty_i18n_arg_s(
                    name: copy(name),
                    tag: GHOSTTY_I18N_ARG_NUMBER,
                    string: nil,
                    number: n)
            }
        }

        return id.description.withCString { cId in
            cArgs.withUnsafeBufferPointer { buf in
                AllocatedString(ghostty_translate_args(cId, buf.baseAddress, buf.count)).string
            }
        }
    }

    /// Set the title of every item in `menu`, and in its submenus, whose
    /// identifier is a message identifier, from the catalog. MainMenu.xib
    /// gives each translatable item one, with its English as the title.
    ///
    /// Items with other identifiers -- the reverse-DNS ones code gives the
    /// items it inserts (NSMenu+Extension.swift) -- are left alone: the
    /// catalog hands an unknown identifier back unchanged.
    @MainActor
    static func translate(menu: NSMenu) {
        for item in menu.items {
            if let id = item.identifier?.rawValue {
                let title = lookup(id)
                if title != id {
                    item.title = title
                    // A menu bar item shows its submenu's title.
                    item.submenu?.title = title
                }
            }
            if let submenu = item.submenu {
                translate(menu: submenu)
            }
        }
    }

    /// `ghostty_translate`, which hands back the identifier itself for one
    /// the catalog lacks.
    private static func lookup(_ id: String) -> String {
        id.withCString { String(cString: ghostty_translate($0)) }
    }
}
