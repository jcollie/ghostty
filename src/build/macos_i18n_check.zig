//! Checks the macOS app's use of the message catalog, on any platform.
//!
//! The macOS app asks for its text through `Ghostty.i18n("id")` and
//! `Ghostty.i18n("id", ["name": value])` (macos/Sources/Ghostty/Ghostty.I18n.swift),
//! and MainMenu.xib names each translatable item's message in its
//! `identifier`. Nothing compiles either against the catalog: Swift sees
//! only strings, and the app is built only on macOS. So this reads them as
//! text and fails the build for:
//!
//!   - a Swift call naming a message the source catalog does not define,
//!     or naming its identifier with anything but a string literal;
//!   - a Swift call whose argument names are not exactly the message's
//!     variables, including a message with variables called without any;
//!   - a XIB menu item whose identifier is not a plain-text message, or
//!     whose title is not that message's English, which is the Blueprint
//!     check in src/apprt/gtk/ui_i18n.zig for the other platform;
//!   - an Info.plist whose `CFBundleLocalizations` are not the catalogs in
//!     i18n/, which is what tells AppKit to show its own menu items and
//!     panels in the language Ghostty shows the rest in.
//!
//! Run by the build as
//! `macos-i18n-check SOURCE.ftl SOURCES_DIR INFO_PLIST TAG...`, where the
//! tags are every catalog's, the source's included.

const std = @import("std");
const fluent = @import("fluent");
const i18n_ids = @import("i18n_ids.zig");

const Allocator = std.mem.Allocator;
const Pattern = i18n_ids.Pattern;
const Catalog = std.StringHashMapUnmanaged(Pattern);

pub fn main(init: std.process.Init) !void {
    const alloc = init.arena.allocator();
    const io = init.io;

    const args = try init.minimal.args.toSlice(alloc);
    if (args.len < 4) {
        std.log.err("usage: {s} SOURCE.ftl SOURCES_DIR INFO_PLIST TAG...", .{args[0]});
        std.process.exit(1);
    }
    const cwd = std.Io.Dir.cwd();

    const source = try cwd.readFileAlloc(io, args[1], alloc, .unlimited);
    var resource = try fluent.syntax.parse(alloc, source);
    defer resource.deinit();
    // i18n-ids reports junk; a message it skipped is simply missing here.
    const catalog = try index(alloc, try i18n_ids.collect(alloc, resource));

    var problems: std.ArrayList([]const u8) = .empty;

    var sources = try cwd.openDir(io, args[2], .{ .iterate = true });
    defer sources.close(io);
    var walker = try sources.walk(alloc);
    defer walker.deinit();
    while (try walker.next(io)) |entry| {
        if (entry.kind != .file) continue;
        const is_swift = std.mem.endsWith(u8, entry.basename, ".swift");
        const is_xib = std.mem.endsWith(u8, entry.basename, ".xib");
        if (!is_swift and !is_xib) continue;

        const text = try entry.dir.readFileAlloc(io, entry.basename, alloc, .unlimited);
        const path = try std.fs.path.join(alloc, &.{ args[2], entry.path });
        if (is_swift)
            try checkSwift(alloc, &catalog, path, text, &problems)
        else
            try checkXib(alloc, &catalog, path, text, &problems);
    }

    const plist = try cwd.readFileAlloc(io, args[3], alloc, .unlimited);
    try checkPlist(alloc, args[3], plist, args[4..], &problems);

    if (problems.items.len == 0) return;
    for (problems.items) |p| std.log.err("{s}", .{p});
    std.process.exit(1);
}

fn index(alloc: Allocator, patterns: []const Pattern) Allocator.Error!Catalog {
    var catalog: Catalog = .empty;
    for (patterns) |p| try catalog.put(alloc, p.id, p);
    return catalog;
}

fn report(
    alloc: Allocator,
    problems: *std.ArrayList([]const u8),
    comptime fmt: []const u8,
    args: anytype,
) Allocator.Error!void {
    try problems.append(alloc, try std.fmt.allocPrint(alloc, fmt, args));
}

fn lineOf(text: []const u8, offset: usize) usize {
    return std.mem.count(u8, text[0..offset], "\n") + 1;
}

// Swift

/// Check every `i18n(` call in `text`, a Swift file, against `catalog`.
fn checkSwift(
    alloc: Allocator,
    catalog: *const Catalog,
    path: []const u8,
    text: []const u8,
    problems: *std.ArrayList([]const u8),
) Allocator.Error!void {
    var lexer: SwiftLexer = .{ .text = text };
    while (lexer.nextCall()) |call| {
        const line = lineOf(text, call);
        lexer.i = call + "i18n(".len;
        lexer.skipSpace();

        const id = lexer.stringLiteral() orelse {
            try report(alloc, problems, "{s}:{d}: i18n( must name its message with a string literal", .{ path, line });
            continue;
        };
        const pattern = catalog.get(id) orelse {
            try report(alloc, problems, "{s}:{d}: unknown message '{s}'", .{ path, line, id });
            continue;
        };

        lexer.skipSpace();
        var names: std.ArrayList([]const u8) = .empty;
        if (lexer.peek() == ',') {
            lexer.i += 1;
            lexer.skipSpace();
            if (!try lexer.dictionaryKeys(alloc, &names)) {
                try report(alloc, problems, "{s}:{d}: the arguments to '{s}' must be a dictionary literal", .{ path, line, id });
                continue;
            }
        }

        for (pattern.vars) |v| if (!contains(names.items, v))
            try report(alloc, problems, "{s}:{d}: '{s}' needs the argument '{s}'", .{ path, line, id, v });
        for (names.items) |n| if (!contains(pattern.vars, n))
            try report(alloc, problems, "{s}:{d}: '{s}' has no variable '{s}'", .{ path, line, id, n });
    }
}

fn contains(haystack: []const []const u8, needle: []const u8) bool {
    for (haystack) |h| if (std.mem.eql(u8, h, needle)) return true;
    return false;
}

/// Just enough of Swift's lexical structure to find calls outside comments
/// and string literals, and to read the literals those calls are given.
const SwiftLexer = struct {
    text: []const u8,
    i: usize = 0,

    fn peek(self: *const SwiftLexer) u8 {
        return if (self.i < self.text.len) self.text[self.i] else 0;
    }

    fn startsWith(self: *const SwiftLexer, s: []const u8) bool {
        return std.mem.startsWith(u8, self.text[self.i..], s);
    }

    fn skipSpace(self: *SwiftLexer) void {
        while (self.i < self.text.len) {
            if (std.ascii.isWhitespace(self.text[self.i])) {
                self.i += 1;
            } else if (self.startsWith("//") or self.startsWith("/*")) {
                self.skipComment();
            } else break;
        }
    }

    fn skipComment(self: *SwiftLexer) void {
        if (self.startsWith("//")) {
            const end = std.mem.findScalarPos(u8, self.text, self.i, '\n') orelse self.text.len;
            self.i = end;
            return;
        }
        // Block comments nest in Swift.
        self.i += 2;
        var depth: usize = 1;
        while (self.i < self.text.len and depth > 0) {
            if (self.startsWith("/*")) {
                depth += 1;
                self.i += 2;
            } else if (self.startsWith("*/")) {
                depth -= 1;
                self.i += 2;
            } else self.i += 1;
        }
    }

    /// The offset of the next `i18n(` that is a call rather than the
    /// helper's own declaration (`func i18n(`), outside comments and
    /// strings, or null at the end.
    fn nextCall(self: *SwiftLexer) ?usize {
        while (self.i < self.text.len) {
            const c = self.text[self.i];
            if (self.startsWith("//") or self.startsWith("/*")) {
                self.skipComment();
            } else if (c == '"' or (c == '#' and self.rawStringAhead())) {
                _ = self.skipString();
            } else if (self.startsWith("i18n(") and !self.identifierBefore() and !self.declaredHere()) {
                const at = self.i;
                self.i += "i18n(".len;
                return at;
            } else self.i += 1;
        }
        return null;
    }

    /// Whether the character before `i` continues an identifier, so that
    /// `xi18n(` is not taken for a call to `i18n(`.
    fn identifierBefore(self: *const SwiftLexer) bool {
        if (self.i == 0) return false;
        const c = self.text[self.i - 1];
        return std.ascii.isAlphanumeric(c) or c == '_';
    }

    fn declaredHere(self: *const SwiftLexer) bool {
        return std.mem.endsWith(u8, self.text[0..self.i], "func ");
    }

    fn rawStringAhead(self: *const SwiftLexer) bool {
        var j = self.i;
        while (j < self.text.len and self.text[j] == '#') j += 1;
        return j < self.text.len and self.text[j] == '"';
    }

    /// Read a string literal without interpolation at `i`, returning its
    /// contents, or null (leaving `i` alone) if there is none there or it
    /// interpolates.
    fn stringLiteral(self: *SwiftLexer) ?[]const u8 {
        if (self.peek() != '"' or self.startsWith("\"\"\"")) return null;
        const start = self.i;
        const content = self.skipString();
        if (content) |c| return c;
        self.i = start;
        return null;
    }

    /// Skip the string literal at `i`, of any kind. Returns its contents if
    /// it is a plain single-line literal with no escapes or interpolation,
    /// the only kind an identifier is written as.
    fn skipString(self: *SwiftLexer) ?[]const u8 {
        var hashes: usize = 0;
        while (self.peek() == '#') : (self.i += 1) hashes += 1;
        const multiline = self.startsWith("\"\"\"");
        const quote: []const u8 = if (multiline) "\"\"\"" else "\"";
        self.i += quote.len;
        const start = self.i;
        var plain = hashes == 0 and !multiline;

        while (self.i < self.text.len) {
            if (self.startsWith(quote) and self.hashesFollow(quote.len, hashes)) {
                const end = self.i;
                self.i += quote.len + hashes;
                return if (plain) self.text[start..end] else null;
            }
            const c = self.text[self.i];
            if (c == '\\' and self.hashesFollow(1, hashes)) {
                plain = false;
                self.i += 1 + hashes;
                if (self.peek() == '(') {
                    self.i += 1;
                    self.skipInterpolation();
                } else self.i += 1;
            } else if (c == '\n' and !multiline) {
                // An unterminated literal: stop at the line, as Swift would.
                return null;
            } else self.i += 1;
        }
        return null;
    }

    fn hashesFollow(self: *const SwiftLexer, after: usize, hashes: usize) bool {
        const j = self.i + after;
        if (j + hashes > self.text.len) return false;
        for (self.text[j .. j + hashes]) |c| if (c != '#') return false;
        return true;
    }

    /// Skip an interpolation's expression up to and including its `)`.
    fn skipInterpolation(self: *SwiftLexer) void {
        var depth: usize = 1;
        while (self.i < self.text.len) {
            const c = self.text[self.i];
            if (c == '"' or (c == '#' and self.rawStringAhead())) {
                _ = self.skipString();
            } else if (c == '(') {
                depth += 1;
                self.i += 1;
            } else if (c == ')') {
                depth -= 1;
                self.i += 1;
                if (depth == 0) return;
            } else self.i += 1;
        }
    }

    /// Read a dictionary literal's keys at `i`: each string literal directly
    /// followed by `:` at the dictionary's own depth. False if there is no
    /// dictionary literal here.
    fn dictionaryKeys(
        self: *SwiftLexer,
        alloc: Allocator,
        keys: *std.ArrayList([]const u8),
    ) Allocator.Error!bool {
        if (self.peek() != '[') return false;
        self.i += 1;
        var depth: usize = 1;
        while (self.i < self.text.len) {
            const c = self.text[self.i];
            if (self.startsWith("//") or self.startsWith("/*")) {
                self.skipComment();
            } else if (c == '"' or (c == '#' and self.rawStringAhead())) {
                const literal = self.skipString();
                if (depth == 1) {
                    self.skipSpace();
                    if (self.peek() == ':') if (literal) |key| try keys.append(alloc, key);
                }
            } else if (c == '[' or c == '(' or c == '{') {
                depth += 1;
                self.i += 1;
            } else if (c == ']' or c == ')' or c == '}') {
                depth -= 1;
                self.i += 1;
                if (depth == 0) return true;
            } else self.i += 1;
        }
        return false;
    }
};

// XIB

/// Check every `<menuItem>` in `text`, a XIB file, that has an identifier.
fn checkXib(
    alloc: Allocator,
    catalog: *const Catalog,
    path: []const u8,
    text: []const u8,
    problems: *std.ArrayList([]const u8),
) Allocator.Error!void {
    var pos: usize = 0;
    while (std.mem.findPos(u8, text, pos, "<menuItem ")) |start| {
        const end = std.mem.findScalarPos(u8, text, start, '>') orelse break;
        pos = end;
        const tag = text[start..end];
        const line = lineOf(text, start);

        const id = attribute(tag, "identifier") orelse continue;
        const pattern = catalog.get(id) orelse {
            try report(alloc, problems, "{s}:{d}: unknown message '{s}'", .{ path, line, id });
            continue;
        };
        const english = pattern.text orelse {
            try report(alloc, problems, "{s}:{d}: message '{s}' is not plain text", .{ path, line, id });
            continue;
        };
        const raw_title = attribute(tag, "title") orelse "";
        const title = try unescapeXml(alloc, raw_title);
        if (!std.mem.eql(u8, title, english)) try report(
            alloc,
            problems,
            "{s}:{d}: '{s}' is \"{s}\" here but \"{s}\" in i18n/en-US.ftl",
            .{ path, line, id, title, english },
        );
    }
}

/// The raw value of the attribute `name` in the start tag `tag`.
fn attribute(tag: []const u8, name: []const u8) ?[]const u8 {
    var pos: usize = 0;
    while (std.mem.findPos(u8, tag, pos, name)) |at| {
        pos = at + name.len;
        // A whole attribute name, not the end of a longer one.
        if (at == 0 or tag[at - 1] != ' ') continue;
        if (!std.mem.startsWith(u8, tag[pos..], "=\"")) continue;
        const value_start = pos + 2;
        const value_end = std.mem.findScalarPos(u8, tag, value_start, '"') orelse return null;
        return tag[value_start..value_end];
    }
    return null;
}

fn unescapeXml(alloc: Allocator, s: []const u8) Allocator.Error![]const u8 {
    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    while (i < s.len) {
        if (s[i] != '&') {
            try out.append(alloc, s[i]);
            i += 1;
            continue;
        }
        const semi = std.mem.findScalarPos(u8, s, i, ';') orelse {
            try out.appendSlice(alloc, s[i..]);
            break;
        };
        const entity = s[i + 1 .. semi];
        const named = [_]struct { []const u8, []const u8 }{
            .{ "amp", "&" }, .{ "lt", "<" }, .{ "gt", ">" }, .{ "quot", "\"" }, .{ "apos", "'" },
        };
        const replacement: ?[]const u8 = for (named) |n| {
            if (std.mem.eql(u8, entity, n[0])) break n[1];
        } else null;
        if (replacement) |r| {
            try out.appendSlice(alloc, r);
        } else if (entity.len > 1 and entity[0] == '#') {
            const code = if (entity[1] == 'x')
                std.fmt.parseInt(u21, entity[2..], 16)
            else
                std.fmt.parseInt(u21, entity[1..], 10);
            var buf: [4]u8 = undefined;
            const cp = code catch {
                try out.appendSlice(alloc, s[i .. semi + 1]);
                i = semi + 1;
                continue;
            };
            const n = std.unicode.utf8Encode(cp, &buf) catch 0;
            try out.appendSlice(alloc, buf[0..n]);
        } else {
            try out.appendSlice(alloc, s[i .. semi + 1]);
        }
        i = semi + 1;
    }
    return out.items;
}

// Info.plist

/// Check that `text`, an Info.plist, lists exactly `tags` as its
/// `CFBundleLocalizations`.
fn checkPlist(
    alloc: Allocator,
    path: []const u8,
    text: []const u8,
    tags: []const []const u8,
    problems: *std.ArrayList([]const u8),
) Allocator.Error!void {
    const key = "<key>CFBundleLocalizations</key>";
    const at = std.mem.find(u8, text, key) orelse {
        try report(alloc, problems, "{s}: no CFBundleLocalizations; it should list the catalogs in i18n/", .{path});
        return;
    };
    const array_start = std.mem.findPos(u8, text, at, "<array>") orelse return;
    const array_end = std.mem.findPos(u8, text, array_start, "</array>") orelse return;
    const array = text[array_start..array_end];

    var listed: std.ArrayList([]const u8) = .empty;
    var pos: usize = 0;
    while (std.mem.findPos(u8, array, pos, "<string>")) |s| {
        const start = s + "<string>".len;
        const end = std.mem.findPos(u8, array, start, "</string>") orelse break;
        try listed.append(alloc, array[start..end]);
        pos = end;
    }

    for (tags) |t| if (!contains(listed.items, t))
        try report(alloc, problems, "{s}: CFBundleLocalizations lacks '{s}', which i18n/ has", .{ path, t });
    for (listed.items) |l| if (!contains(tags, l))
        try report(alloc, problems, "{s}: CFBundleLocalizations has '{s}', which i18n/ does not", .{ path, l });
}

// Tests

const TestCatalog = struct {
    arena: std.heap.ArenaAllocator,
    catalog: Catalog,

    fn init(source: []const u8) !TestCatalog {
        var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
        errdefer arena.deinit();
        const alloc = arena.allocator();
        var resource = try fluent.syntax.parse(alloc, source);
        defer resource.deinit();
        const catalog = try index(alloc, try i18n_ids.collect(alloc, resource));
        return .{ .arena = arena, .catalog = catalog };
    }

    fn deinit(self: *TestCatalog) void {
        self.arena.deinit();
    }

    fn problems(
        self: *TestCatalog,
        comptime check: enum { swift, xib },
        text: []const u8,
    ) ![]const []const u8 {
        const alloc = self.arena.allocator();
        var out: std.ArrayList([]const u8) = .empty;
        switch (check) {
            .swift => try checkSwift(alloc, &self.catalog, "t.swift", text, &out),
            .xib => try checkXib(alloc, &self.catalog, "t.xib", text, &out),
        }
        return out.items;
    }
};

const test_source =
    \\-app-name = Ghostty
    \\menu-app =
    \\    .about = About { -app-name }
    \\    .quit = Quit
    \\quit-confirm = { $count ->
    \\        [one] Quit with { $count } window?
    \\       *[other] Quit with { $count } windows?
    \\    }
    \\    .for-app = Quit { $app }?
    \\
;

test "Swift: identifiers and arguments that match the catalog" {
    var t: TestCatalog = try .init(test_source);
    defer t.deinit();
    const found = try t.problems(.swift,
        \\let a = Ghostty.i18n("menu-app.quit")
        \\let b = Ghostty.i18n("quit-confirm", ["count": .number(Double(n))])
        \\let c = Ghostty.i18n(
        \\    "quit-confirm.for-app",
        \\    [
        \\        // The application's name.
        \\        "app": .string(name.uppercased(with: "x")),
        \\    ])
        \\// Ghostty.i18n("not-a-call") in a comment
        \\let d = "Ghostty.i18n(\"not-a-call\") in a string"
        \\let e = "\(Ghostty.i18n("menu-app.about")) in an interpolation"
        \\static func i18n(_ id: StaticString) -> String { lookup(id.description) }
    );
    try std.testing.expectEqual(@as(usize, 0), found.len);
}

test "Swift: what the check reports" {
    var t: TestCatalog = try .init(test_source);
    defer t.deinit();
    const found = try t.problems(.swift,
        \\let a = Ghostty.i18n("menu-app.qiut")
        \\let b = Ghostty.i18n("quit-confirm")
        \\let c = Ghostty.i18n("quit-confirm", ["cuont": .number(1)])
        \\let d = Ghostty.i18n(id)
        \\let e = Ghostty.i18n("menu-app.quit", ["count": .number(1)])
    );
    const expected = [_][]const u8{
        "t.swift:1: unknown message 'menu-app.qiut'",
        "t.swift:2: 'quit-confirm' needs the argument 'count'",
        "t.swift:3: 'quit-confirm' needs the argument 'count'",
        "t.swift:3: 'quit-confirm' has no variable 'cuont'",
        "t.swift:4: i18n( must name its message with a string literal",
        "t.swift:5: 'menu-app.quit' has no variable 'count'",
    };
    try std.testing.expectEqual(expected.len, found.len);
    for (expected, found) |e, f| try std.testing.expectEqualStrings(e, f);
}

test "XIB: titles against the catalog's English" {
    var t: TestCatalog = try .init(test_source);
    defer t.deinit();
    const found = try t.problems(.xib,
        \\<menuItem title="About Ghostty" identifier="menu-app.about" id="a"/>
        \\<menuItem title="Quit &amp; Leave" identifier="menu-app.quit" id="b">
        \\<menuItem title="Services" id="c"/>
        \\<menuItem title="X" identifier="nope" id="d"/>
        \\<menuItem title="Quit" identifier="quit-confirm" id="e"/>
    );
    const expected = [_][]const u8{
        "t.xib:2: 'menu-app.quit' is \"Quit & Leave\" here but \"Quit\" in i18n/en-US.ftl",
        "t.xib:4: unknown message 'nope'",
        "t.xib:5: message 'quit-confirm' is not plain text",
    };
    try std.testing.expectEqual(expected.len, found.len);
    for (expected, found) |e, f| try std.testing.expectEqualStrings(e, f);
}

test "Info.plist: CFBundleLocalizations against the catalogs" {
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    const alloc = arena.allocator();

    const plist =
        \\<dict>
        \\    <key>CFBundleLocalizations</key>
        \\    <array>
        \\        <string>de</string>
        \\        <string>en-US</string>
        \\        <string>xx</string>
        \\    </array>
        \\</dict>
    ;
    var found: std.ArrayList([]const u8) = .empty;
    try checkPlist(alloc, "p", plist, &.{ "de", "en-US", "fr" }, &found);
    const expected = [_][]const u8{
        "p: CFBundleLocalizations lacks 'fr', which i18n/ has",
        "p: CFBundleLocalizations has 'xx', which i18n/ does not",
    };
    try std.testing.expectEqual(expected.len, found.items.len);
    for (expected, found.items) |e, f| try std.testing.expectEqualStrings(e, f);

    found.clearRetainingCapacity();
    try checkPlist(alloc, "p", "<dict/>", &.{"de"}, &found);
    try std.testing.expectEqual(@as(usize, 1), found.items.len);
}

test unescapeXml {
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    try std.testing.expectEqualStrings(
        "a & b < \"c\" …",
        try unescapeXml(arena.allocator(), "a &amp; b &lt; &quot;c&quot; &#x2026;"),
    );
}
