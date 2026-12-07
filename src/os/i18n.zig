//! Ghostty's translations, as Fluent catalogs. See i18n/README_CONTRIBUTORS.md.
//!
//! Messages are asked for by `Id`, which is generated from the source catalog
//! `i18n/en-US.ftl`, so asking for one that does not exist is a compile error.
//! Every catalog is embedded; `load` picks the user's locales out of them, best
//! first, with the source catalog last so that a message a translation lacks
//! falls back to English.
//!
//! Every message that takes no arguments is formatted once, by `load`, so that
//! `t` can hand out a borrowed, stable, NUL-terminated string -- what GTK wants
//! -- without an allocator or a lock. Messages with arguments go through `fmt`.

const std = @import("std");
const assert = std.debug.assert;

const fluent = @import("fluent");
const catalog = @import("i18n_catalog");
const Allocator = std.mem.Allocator;

const log = std.log.scoped(.i18n);

/// A message, or one attribute of a message (`message.attribute`), in the
/// source catalog.
pub const Id = catalog.Id;

/// An argument to a message, such as `$path`.
pub const Args = fluent.Args;

/// The value of an argument.
pub const Value = fluent.Value;

/// The most locales a user can ask for. GNU's `LANGUAGE` is a list, and past
/// this nobody is served any better.
const max_preferred = 8;

const State = struct {
    /// Owns the bundles' backing memory and every string in `strings`.
    arena: std.heap.ArenaAllocator,

    /// The locales to try, best first. The source catalog is always last.
    bundles: []fluent.Bundle,

    /// Every message that takes no arguments, formatted. Indexed by `Id`;
    /// null for a message that takes arguments.
    strings: [ids_len]?[:0]const u8,

    /// The `.ftl` source of each of `bundles`, in the same order.
    sources: []const []const u8,
};

const ids_len = @typeInfo(Id).@"enum".field_names.len;

var state: ?State = null;

/// The catalog `reload` replaced, kept until `unload`.
var retired: ?State = null;

/// The English of `id`, at compile time. A compile error if the message is
/// not plain text in the source catalog.
pub fn sourceText(comptime id: Id) [:0]const u8 {
    return comptime catalog.source_text[@backingInt(id)] orelse
        @compileError("message '" ++ @tagName(id) ++ "' is not plain text in i18n/en-US.ftl");
}

/// The English of `id`, or null if the message is not plain text in the
/// source catalog.
pub fn english(id: Id) ?[:0]const u8 {
    return catalog.source_text[@backingInt(id)];
}

/// The variables `id` refers to in the source catalog.
pub fn variables(id: Id) []const []const u8 {
    return catalog.variables[@backingInt(id)];
}

/// Choose the user's locales from the environment and format every message
/// that takes no arguments.
///
/// Called once by the global state initialization, before any other thread
/// exists. Until it has run, `t` returns the source catalog's English and
/// `fmt` the message's identifier. A translation that fails to parse is
/// logged and the rest of it is used: a missing message falls back to
/// English, which is what the fallback is for.
pub fn load(gpa: Allocator, environ: *const std.process.Environ.Map) Allocator.Error!void {
    assert(state == null);

    var arena: std.heap.ArenaAllocator = .init(gpa);
    errdefer arena.deinit();
    const alloc = arena.allocator();

    var preferred_buf: [max_preferred]fluent.Locale = undefined;
    const preferred = fluent.system.preferredLocales(&preferred_buf, environ);

    // Every embedded catalog, the source last.
    const all = catalog.translations ++ [_]catalog.Translation{catalog.source};
    var available: [all.len]fluent.Locale = undefined;
    for (all, &available) |translation, *locale| {
        locale.* = fluent.Locale.parse(translation.tag) catch unreachable;
    }

    var order_buf: [all.len]usize = undefined;
    const order = fluent.negotiate(
        preferred,
        &available,
        .{ .default = all.len - 1 },
        &order_buf,
    );

    var bundles: std.ArrayList(fluent.Bundle) = .empty;
    errdefer for (bundles.items) |*b| b.deinit();
    const chain_sources = try alloc.alloc([]const u8, order.len);
    for (order, chain_sources) |i, *source| {
        try bundles.append(alloc, try loadBundle(gpa, all[i]));
        source.* = all[i].text;
    }

    var strings: [ids_len]?[:0]const u8 = undefined;
    for (&strings, 0..) |*string, i| {
        const id: Id = @fromBackingInt(@intCast(i));
        string.* = if (variables(id).len == 0)
            try format(alloc, bundles.items, id, &.{})
        else
            null;
    }

    for (bundles.items) |*b| log.debug("locale chain: {f}", .{b.locale});

    // Last, because the arena is copied in: nothing may allocate from the
    // local one after this.
    state = .{
        .arena = arena,
        .bundles = bundles.items,
        .strings = strings,
        .sources = chain_sources,
    };
}

/// Choose the user's locales again, after the environment has changed --
/// when the configuration's `language` overrides `LANG`, say.
///
/// Strings `t` returned before stay valid until `unload`: the previous
/// catalog is kept rather than freed, because something may still be
/// showing one. Called at most once, during application startup.
pub fn reload(gpa: Allocator, environ: *const std.process.Environ.Map) Allocator.Error!void {
    assert(retired == null);
    const previous = state;
    state = null;
    errdefer state = previous;
    try load(gpa, environ);
    retired = previous;
}

/// Release what `load` made. Only for leak checking at exit.
pub fn unload() void {
    inline for (.{ &state, &retired }) |slot| {
        if (slot.*) |*s| {
            for (s.bundles) |*b| b.deinit();
            s.arena.deinit();
            slot.* = null;
        }
    }
}

/// The `.ftl` source of every catalog in the user's locale chain, best first,
/// the source catalog last: everything any message could be drawn from. For
/// working out which characters the user will be shown -- the inspector
/// loads fonts for the ones its own font lacks. Valid until `unload`.
pub fn sources() []const []const u8 {
    const s = &(state orelse return &.{catalog.source.text});
    return s.sources;
}

/// A message that takes no arguments, in the user's language. Borrowed, and
/// valid until `unload`.
///
/// Asking for a message that takes arguments is a bug -- use `fmt` -- and
/// returns its identifier.
pub fn t(id: Id) [:0]const u8 {
    const s = &(state orelse
        return english(id) orelse @tagName(id));
    if (s.strings[@backingInt(id)]) |string| return string;
    assert(false);
    return @tagName(id);
}

/// A message formatted with `args`, in the user's language. The caller owns
/// the result.
pub fn fmt(alloc: Allocator, id: Id, args: Args) Allocator.Error![:0]u8 {
    const s = &(state orelse return alloc.dupeSentinel(u8, @tagName(id), 0));
    return format(alloc, s.bundles, id, args);
}

/// A message formatted with `args`, in the user's language, written into
/// `buf` rather than allocated: for something that formats the same messages
/// every frame, like the inspector.
///
/// Borrowed from `buf`, and NUL-terminated within it. A message that does not
/// fit, or that needs more scratch memory than formatting one line of text
/// ever should, is the message's identifier instead, as with `fmt` before
/// `load`.
pub fn bufPrint(buf: []u8, id: Id, args: Args) [:0]const u8 {
    assert(buf.len > 0);
    const name = @tagName(id);
    const fallback = struct {
        fn copy(b: []u8, n: []const u8) [:0]const u8 {
            const len = @min(n.len, b.len - 1);
            @memcpy(b[0..len], n[0..len]);
            b[len] = 0;
            return b[0..len :0];
        }
    }.copy;

    const s = &(state orelse return fallback(buf, name));
    const pattern = findPattern(s.bundles, id) orelse return fallback(buf, name);

    var scratch_buf: [4096]u8 = undefined;
    var scratch: std.heap.FixedBufferAllocator = .init(&scratch_buf);
    var w: std.Io.Writer = .fixed(buf[0 .. buf.len - 1]);
    pattern.bundle.writePattern(scratch.allocator(), pattern.pattern, args, null, &w) catch
        return fallback(buf, name);
    const len = w.end;
    buf[len] = 0;
    return buf[0..len :0];
}

/// A message's pattern and the bundle that has it.
const Found = struct {
    bundle: *const fluent.Bundle,
    pattern: fluent.syntax.ast.Pattern,
};

/// The pattern for `id` in the first bundle in `bundles` that has it.
fn findPattern(bundles: []const fluent.Bundle, id: Id) ?Found {
    const name = @tagName(id);
    const dot = std.mem.findScalar(u8, name, '.');
    const message = if (dot) |i| name[0..i] else name;
    const attribute = if (dot) |i| name[i + 1 ..] else null;

    for (bundles) |*bundle| {
        const entry = bundle.getMessage(message) orelse continue;
        const pattern = (if (attribute) |a| entry.attribute(a) else entry.value) orelse continue;
        return .{ .bundle = bundle, .pattern = pattern };
    }
    return null;
}

/// Format `id` with the first bundle in `bundles` that has it.
fn format(
    alloc: Allocator,
    bundles: []const fluent.Bundle,
    id: Id,
    args: Args,
) Allocator.Error![:0]u8 {
    // The source catalog defines every `Id`, so only a source catalog that
    // failed to load finds nothing.
    const found = findPattern(bundles, id) orelse
        return alloc.dupeSentinel(u8, @tagName(id), 0);

    var out: std.Io.Writer.Allocating = .init(alloc);
    errdefer out.deinit();
    // An allocating writer fails only when `alloc` does.
    found.bundle.writePattern(alloc, found.pattern, args, null, &out.writer) catch
        return error.OutOfMemory;
    return out.toOwnedSliceSentinel(0);
}

fn loadBundle(gpa: Allocator, translation: catalog.Translation) Allocator.Error!fluent.Bundle {
    const locale = fluent.Locale.parse(translation.tag) catch unreachable;
    var bundle: fluent.Bundle = try .init(gpa, locale);
    errdefer bundle.deinit();

    var errors: fluent.Errors = .empty;
    defer errors.deinit(gpa);
    try bundle.addResource(translation.text, .{}, &errors);
    for (errors.items) |err| log.warn("{s}.ftl: {f}", .{ translation.tag, err });
    return bundle;
}

test "t before load is the source catalog's English" {
    const testing = std.testing;
    try testing.expectEqualStrings("Copy", t(.@"window-main-menu.copy"));
    try testing.expectEqualStrings("About Ghostty", t(.@"window-main-menu.about"));
}

test "sourceText" {
    const testing = std.testing;
    try testing.expectEqualStrings("Ghostty", comptime sourceText(.@"command-text-ghost"));
}

test "load, t and fmt in English" {
    const testing = std.testing;
    var environ: std.process.Environ.Map = .init(testing.allocator);
    defer environ.deinit();
    try environ.put("LANG", "en_US.UTF-8");

    try load(testing.allocator, &environ);
    defer unload();

    try testing.expectEqualStrings("Copy", t(.@"window-main-menu.copy"));
    // A term is a placeable like any other, and so isolated.
    try testing.expectEqualStrings(
        "About \u{2068}Ghostty\u{2069}",
        t(.@"window-main-menu.about"),
    );

    const title = try fmt(testing.allocator, .@"close-confirm-dialog", &.{
        .{ .name = "target", .value = .{ .string = "tab" } },
    });
    defer testing.allocator.free(title);
    try testing.expectEqualStrings("Close Tab?", title);

    var buf: [64]u8 = undefined;
    try testing.expectEqualStrings("Close Tab?", bufPrint(&buf, .@"close-confirm-dialog", &.{
        .{ .name = "target", .value = .{ .string = "tab" } },
    }));

    // Too long for the buffer: the identifier, cut to fit, rather than a
    // sentence cut off part way.
    var small: [8]u8 = undefined;
    try testing.expectEqualStrings("close-c", bufPrint(&small, .@"close-confirm-dialog", &.{
        .{ .name = "target", .value = .{ .string = "tab" } },
    }));
}

test "load picks the user's language and falls back to English" {
    const testing = std.testing;
    if (catalog.translations.len == 0) return error.SkipZigTest;

    var environ: std.process.Environ.Map = .init(testing.allocator);
    defer environ.deinit();
    try environ.put("LANG", "de_DE.UTF-8");

    try load(testing.allocator, &environ);
    defer unload();

    const bundles = state.?.bundles;
    try testing.expectEqualStrings("de", bundles[0].locale.tag());
    try testing.expectEqualStrings("en-US", bundles[bundles.len - 1].locale.tag());

    // The translation's own -app-name, isolated like any placeable.
    try testing.expectEqualStrings(
        "Über \u{2068}Ghostty\u{2069}",
        t(.@"window-main-menu.about"),
    );
}
