const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const build_config = @import("../build_config.zig");

const fluent = @import("fluent");
const catalog = @import("i18n_catalog");
const Allocator = std.mem.Allocator;

const log = std.log.scoped(.i18n);

pub const InitError = error{
    InvalidResourcesDir,
    OutOfMemory,
};

/// Initialize i18n support for the application. This should be
/// called automatically by the global state initialization
/// in global.zig.
///
/// This calls `bindtextdomain` for gettext with the proper directory
/// of translations. This does NOT call `textdomain` as we don't
/// want to set the domain for the entire application since this is also
/// used by libghostty.
pub fn init(resources_dir: []const u8) InitError!void {
    if (comptime !build_config.i18n) return;

    switch (builtin.target.os.tag) {
        // i18n is unsupported on Windows
        .windows => return,

        else => {
            // Our resources dir is always nested below the share dir that
            // is standard for translations.
            const share_dir = std.fs.path.dirname(resources_dir) orelse
                return error.InvalidResourcesDir;

            // Build our locale path
            var buf: [std.Io.Dir.max_path_bytes]u8 = undefined;
            const path = std.mem.printSentinel(&buf, "{s}/locale", .{share_dir}, 0) catch
                return error.OutOfMemory;

            // Bind our bundle ID to the given locale path
            log.debug("binding domain={s} path={s}", .{ build_config.bundle_id, path });
            _ = bindtextdomain(build_config.bundle_id, path.ptr) orelse
                return error.OutOfMemory;
        },
    }
}

/// Set the global gettext domain to our bundle ID, allowing unqualified
/// `gettext` (`_`) calls to look up translations for our application.
///
/// This should only be called for apprts that are fully owning the
/// Ghostty application. This should not be called for libghostty users.
pub fn initGlobalDomain() error{OutOfMemory}!void {
    if (comptime !build_config.i18n) return;
    _ = textdomain(build_config.bundle_id) orelse return error.OutOfMemory;
}

/// Translate a message for the Ghostty domain.
///
/// If this is called at comptime, the direct msgid is returned without
/// translation. This still allows the string to be marked for translation
/// while remaining usable in comptime contexts.
pub fn _(msgid: [*:0]const u8) [*:0]const u8 {
    if (comptime !build_config.i18n) return msgid;
    if (@inComptime()) return msgid;
    return dgettext(build_config.bundle_id, msgid);
}

/// Mark a string for translation without translating it immediately.
pub fn N_(msgid: [:0]const u8) [:0]const u8 {
    return msgid;
}

/// Canonicalize a locale name from a platform-specific value to
/// a POSIX-compliant value. This is a thin layer over the unexported
/// gnulib-lib function in gettext that does this already.
///
/// The gnulib-lib function modifies the buffer in place but has
/// zero bounds checking, so we do a bit extra to ensure we don't
/// overflow the buffer. This is likely slightly more expensive but
/// this isn't a hot path so it should be fine.
///
/// The buffer must be at least 16 bytes long. This ensures we can
/// fit the longest possible hardcoded locale name. Additionally,
/// it should be at least as long as locale in case the locale
/// is unchanged.
///
/// Here is the logic for macOS, but other platforms also have
/// their own canonicalization logic:
///
/// https://github.com/coreutils/gnulib/blob/5b92dd0a45c8d27f13a21076b57095ea5e220870/lib/localename.c#L1171
pub fn canonicalizeLocale(
    buf: []u8,
    locale: []const u8,
) error{NoSpaceLeft}![:0]const u8 {
    if (comptime !build_config.i18n) {
        if (buf.len < locale.len + 1) return error.NoSpaceLeft;
        @memcpy(buf[0..locale.len], locale);
        buf[locale.len] = 0;
        return buf[0..locale.len :0];
    }

    // Fix zh locales for macOS
    if (fixZhLocale(locale)) |fixed| {
        if (buf.len < fixed.len + 1) return error.NoSpaceLeft;
        @memcpy(buf[0..fixed.len], fixed);
        buf[fixed.len] = 0;
        return buf[0..fixed.len :0];
    }

    // Buffer must be 16 or at least as long as the locale and null term
    if (buf.len < @max(16, locale.len + 1)) return error.NoSpaceLeft;

    // Copy our locale into the buffer since it modifies in place.
    // This must be null-terminated.
    @memcpy(buf[0..locale.len], locale);
    buf[locale.len] = 0;

    _libintl_locale_name_canonicalize(buf[0..locale.len :0]);

    // Convert the null-terminated result buffer into a slice. We
    // need to search for the null terminator and slice it back.
    // We have to use `buf` since `slice` len will exclude the
    // null.
    const slice = std.mem.sliceTo(buf, 0);
    return buf[0..slice.len :0];
}

/// Handles some zh locales canonicalization because internal libintl
/// canonicalization function doesn't handle correctly in these cases.
fn fixZhLocale(locale: []const u8) ?[:0]const u8 {
    var it = std.mem.splitScalar(u8, locale, '-');
    const name = it.next() orelse return null;
    if (!std.mem.eql(u8, name, "zh")) return null;

    const script = it.next() orelse return null;
    const region = it.next() orelse return null;

    if (std.mem.eql(u8, script, "Hans")) {
        if (std.mem.eql(u8, region, "SG")) return "zh_SG";
        return "zh_CN";
    }

    if (std.mem.eql(u8, script, "Hant")) {
        if (std.mem.eql(u8, region, "MO")) return "zh_MO";
        if (std.mem.eql(u8, region, "HK")) return "zh_HK";
        return "zh_TW";
    }

    return null;
}

// Manually include function definitions for the gettext functions
// as libintl.h isn't always easily available (e.g. in musl)
extern fn bindtextdomain(domainname: [*:0]const u8, dirname: [*:0]const u8) ?[*:0]const u8;
extern fn textdomain(domainname: [*:0]const u8) ?[*:0]const u8;
extern fn dgettext(domainname: [*:0]const u8, msgid: [*:0]const u8) [*:0]const u8;

// This is only available if we're building libintl from source
// since its otherwise not exported. We only need it on macOS
// currently but probably will on Windows as well.
extern fn _libintl_locale_name_canonicalize(name: [*:0]u8) void;

test "canonicalizeLocale darwin" {
    if (!builtin.target.os.tag.isDarwin()) return error.SkipZigTest;

    const testing = std.testing;
    var buf: [256]u8 = undefined;
    try testing.expectEqualStrings("en_US", try canonicalizeLocale(&buf, "en_US"));
    try testing.expectEqualStrings("zh_CN", try canonicalizeLocale(&buf, "zh-Hans"));
    try testing.expectEqualStrings("zh_TW", try canonicalizeLocale(&buf, "zh-Hant"));

    try testing.expectEqualStrings("zh_CN", try canonicalizeLocale(&buf, "zh-Hans-CN"));
    try testing.expectEqualStrings("zh_SG", try canonicalizeLocale(&buf, "zh-Hans-SG"));
    try testing.expectEqualStrings("zh_TW", try canonicalizeLocale(&buf, "zh-Hant-TW"));
    try testing.expectEqualStrings("zh_HK", try canonicalizeLocale(&buf, "zh-Hant-HK"));
    try testing.expectEqualStrings("zh_MO", try canonicalizeLocale(&buf, "zh-Hant-MO"));

    // This is just an edge case I want to make sure we're aware of:
    // canonicalizeLocale does not handle encodings and will turn them into
    // underscores. We should parse them out before calling this function.
    try testing.expectEqualStrings("en_US.UTF_8", try canonicalizeLocale(&buf, "en_US.UTF-8"));
}

test "_ returns msgid at comptime" {
    const testing = std.testing;

    const msgid = comptime @"_"("Ghostty");
    try testing.expectEqualStrings("Ghostty", std.mem.span(msgid));
}

// Fluent
//
// Messages are asked for by `Id`, which is generated from the source catalog
// `i18n/en-US.ftl`, so asking for one that does not exist is a compile error.
// Every catalog is embedded; `load` picks the user's locales out of them, best
// first, with the source catalog last so that a message a translation lacks
// falls back to English.
//
// Every message that takes no arguments is formatted once, by `load`, so that
// `t` can hand out a borrowed, stable, NUL-terminated string -- what GTK wants
// -- without an allocator or a lock. Messages with arguments go through `fmt`.

/// A message, or one attribute of a message (`message.attribute`), in the
/// source catalog.
pub const Id = catalog.Id;

/// An argument to a message, such as `$path`.
pub const Args = fluent.Args;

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
};

const ids_len = @typeInfo(Id).@"enum".field_names.len;

var state: ?State = null;

/// The English of `id`, at compile time. A compile error if the message is
/// not plain text in the source catalog.
pub fn sourceText(comptime id: Id) [:0]const u8 {
    return comptime catalog.source_text[@backingInt(id)] orelse
        @compileError("message '" ++ @tagName(id) ++ "' is not plain text in i18n/en-US.ftl");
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
    for (order) |i| try bundles.append(alloc, try loadBundle(gpa, all[i]));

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
    };
}

/// Release what `load` made. Only for leak checking at exit.
pub fn unload() void {
    const s = &(state orelse return);
    for (s.bundles) |*b| b.deinit();
    s.arena.deinit();
    state = null;
}

/// A message that takes no arguments, in the user's language. Borrowed, and
/// valid until `unload`.
///
/// Asking for a message that takes arguments is a bug -- use `fmt` -- and
/// returns its identifier.
pub fn t(id: Id) [:0]const u8 {
    const s = &(state orelse
        return catalog.source_text[@backingInt(id)] orelse @tagName(id));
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

/// Format `id` with the first bundle in `bundles` that has it.
fn format(
    alloc: Allocator,
    bundles: []const fluent.Bundle,
    id: Id,
    args: Args,
) Allocator.Error![:0]u8 {
    const name = @tagName(id);
    const dot = std.mem.findScalar(u8, name, '.');
    const message = if (dot) |i| name[0..i] else name;
    const attribute = if (dot) |i| name[i + 1 ..] else null;

    for (bundles) |*bundle| {
        const entry = bundle.getMessage(message) orelse continue;
        const pattern = if (attribute) |a| entry.attribute(a) else entry.value;
        var out: std.Io.Writer.Allocating = .init(alloc);
        errdefer out.deinit();
        try bundle.writePattern(alloc, pattern orelse continue, args, null, &out.writer);
        return out.toOwnedSliceSentinel(0);
    }

    // The source catalog defines every `Id`, so only a source catalog that
    // failed to load gets here.
    return alloc.dupeSentinel(u8, name, 0);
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
