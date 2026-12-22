import Foundation

extension String {
    /// The string without Unicode's directional isolation marks.
    ///
    /// Fluent wraps every value placed into a message in FIRST STRONG
    /// ISOLATE (U+2068) and POP DIRECTIONAL ISOLATE (U+2069), so that a
    /// value in one script cannot reorder the text of a message in another.
    /// They are invisible, and a test comparing a formatted message to its
    /// English wants them out of the way.
    var withoutIsolates: String {
        filter { $0 != "\u{2068}" && $0 != "\u{2069}" }
    }
}
