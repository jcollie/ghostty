//! Translates the GtkBuilder XML compiled from our Blueprint files.
//!
//! GtkBuilder translates a `translatable="yes"` element through gettext and
//! nothing else, so the strings are put in place before GtkBuilder sees the
//! XML. A Blueprint string is written `C_("message-id", "English")`, which
//! blueprint-compiler turns into
//!
//!     <property name="label" translatable="yes" context="message-id">English</property>
//!
//! and the same `translatable` and `context` attributes on a menu
//! `<attribute>` or an `AdwAlertDialog` `<response>`. Each such element's
//! text is replaced with the message `context` names, in the user's
//! language, and both attributes are removed so that gettext leaves it
//! alone. The English stays in the `.blp` file so it can be read there; the
//! tests check it against the source catalog.
//!
//! This reads blueprint-compiler's output and nothing else: well-formed,
//! attributes double-quoted, and a translatable element holding only text.

const std = @import("std");
const Allocator = std.mem.Allocator;
const glib = @import("glib");
const gio = @import("gio");
const gtk = @import("gtk");
const i18n = @import("../../os/main.zig").i18n;

const log = std.log.scoped(.gtk_ui_i18n);

/// Set a widget class's template from a compiled Blueprint resource, with
/// its strings translated. Use in place of
/// `gtk.Widget.Class.setTemplateFromResource`.
pub fn setTemplateFromResource(class: *gtk.Widget.Class, path: [:0]const u8) void {
    const resource = gio.resourcesLookupData(path, .{}, null) orelse
        std.debug.panic("template resource {s} not found", .{path});
    defer resource.unref();

    var len: usize = 0;
    const data = resource.getData(&len) orelse
        std.debug.panic("template resource {s} is empty", .{path});

    const alloc = std.heap.c_allocator;
    const xml = translate(alloc, data[0..len]) catch |err| {
        log.warn("unable to translate {s}, using it untranslated: {t}", .{ path, err });
        class.setTemplate(resource);
        return;
    };
    defer alloc.free(xml);

    const bytes = glib.Bytes.new(xml.ptr, xml.len);
    defer bytes.unref();
    class.setTemplate(bytes);
}

/// `xml` with every element carrying a message identifier translated. The
/// caller owns the result.
pub fn translate(alloc: Allocator, xml: []const u8) Allocator.Error![]u8 {
    var out: std.Io.Writer.Allocating = try .initCapacity(alloc, xml.len);
    errdefer out.deinit();
    const w = &out.writer;

    const marker = " translatable=\"yes\"";
    var pos: usize = 0;
    var search: usize = 0;
    while (std.mem.findPos(u8, xml, search, marker)) |at| {
        search = at + marker.len;

        const tag_start = std.mem.findScalarLast(u8, xml[0..at], '<') orelse continue;
        const tag_end = std.mem.findScalarPos(u8, xml, at, '>') orelse continue;
        // An empty element has nothing to translate.
        if (xml[tag_end - 1] == '/') continue;
        const tag = xml[tag_start .. tag_end + 1];

        const name_end = std.mem.findAny(u8, tag, " >") orelse continue;
        const name = tag[1..name_end];

        const context = attribute(tag, "context") orelse {
            log.warn("translatable <{s}> has no message identifier", .{name});
            continue;
        };
        const id = std.meta.stringToEnum(i18n.Id, context) orelse {
            log.warn("unknown message '{s}'", .{context});
            continue;
        };
        if (i18n.variables(id).len != 0) {
            log.warn("message '{s}' takes arguments", .{context});
            continue;
        }

        const close = closing(xml, tag_end + 1, name) orelse continue;

        // Everything up to this tag unchanged, the tag without our two
        // attributes, and the translation in place of its text.
        w.writeAll(xml[pos..tag_start]) catch return error.OutOfMemory;
        writeTag(w, tag) catch return error.OutOfMemory;
        writeEscaped(w, i18n.t(id)) catch return error.OutOfMemory;
        pos = close;
        search = close;
    }
    w.writeAll(xml[pos..]) catch return error.OutOfMemory;
    return out.toOwnedSlice();
}

/// The value of `name` in a start tag, unescaped values not being needed for
/// identifiers.
fn attribute(tag: []const u8, comptime name: []const u8) ?[]const u8 {
    const key = " " ++ name ++ "=\"";
    const start = (std.mem.find(u8, tag, key) orelse return null) + key.len;
    const end = std.mem.findScalarPos(u8, tag, start, '"') orelse return null;
    return tag[start..end];
}

/// The offset of `</name>` at or after `from`.
fn closing(xml: []const u8, from: usize, name: []const u8) ?usize {
    var pos = from;
    while (std.mem.findPos(u8, xml, pos, "</")) |at| {
        const rest = xml[at + 2 ..];
        if (std.mem.startsWith(u8, rest, name) and
            rest.len > name.len and rest[name.len] == '>') return at;
        pos = at + 2;
    }
    return null;
}

/// `tag` without its `translatable` and `context` attributes.
fn writeTag(w: *std.Io.Writer, tag: []const u8) std.Io.Writer.Error!void {
    var rest = tag;
    while (rest.len > 0) {
        const space = std.mem.findScalar(u8, rest, ' ') orelse {
            try w.writeAll(rest);
            return;
        };
        try w.writeAll(rest[0..space]);
        rest = rest[space..];
        inline for (.{ " translatable=\"", " context=\"" }) |key| {
            if (std.mem.startsWith(u8, rest, key)) {
                const end = std.mem.findScalarPos(u8, rest, key.len, '"').?;
                rest = rest[end + 1 ..];
                break;
            }
        } else {
            try w.writeByte(' ');
            rest = rest[1..];
        }
    }
}

fn writeEscaped(w: *std.Io.Writer, text: []const u8) std.Io.Writer.Error!void {
    for (text) |c| switch (c) {
        '&' => try w.writeAll("&amp;"),
        '<' => try w.writeAll("&lt;"),
        '>' => try w.writeAll("&gt;"),
        else => try w.writeByte(c),
    };
}

test translate {
    const testing = std.testing;
    const xml =
        \\<interface>
        \\  <object class="AdwAlertDialog" id="d">
        \\    <property name="heading" translatable="yes" context="tab-color-dialog">Tab Colour</property>
        \\    <responses>
        \\      <response id="cancel" translatable="yes" context="tab-color-dialog.cancel" appearance="suggested">Cancel</response>
        \\    </responses>
        \\  </object>
        \\  <menu id="m">
        \\    <item>
        \\      <attribute name="label" translatable="yes" context="window-main-menu.about">About</attribute>
        \\      <attribute name="action">win.about</attribute>
        \\    </item>
        \\    <item>
        \\      <attribute name="label" translatable="yes" context="no-such-message">Kept</attribute>
        \\    </item>
        \\  </menu>
        \\</interface>
    ;
    const result = try translate(testing.allocator, xml);
    defer testing.allocator.free(result);
    // Before `i18n.load`, `t` is the source catalog's English.
    try testing.expectEqualStrings(
        \\<interface>
        \\  <object class="AdwAlertDialog" id="d">
        \\    <property name="heading">Tab Color</property>
        \\    <responses>
        \\      <response id="cancel" appearance="suggested">Cancel</response>
        \\    </responses>
        \\  </object>
        \\  <menu id="m">
        \\    <item>
        \\      <attribute name="label">About Ghostty</attribute>
        \\      <attribute name="action">win.about</attribute>
        \\    </item>
        \\    <item>
        \\      <attribute name="label" translatable="yes" context="no-such-message">Kept</attribute>
        \\    </item>
        \\  </menu>
        \\</interface>
    , result);
}

test "translate an element on its own" {
    const testing = std.testing;
    const result = try translate(
        testing.allocator,
        \\<property name="title" translatable="yes" context="debug-warning">x</property>
        ,
    );
    defer testing.allocator.free(result);
    try testing.expectEqualStrings(
        "<property name=\"title\">⚠️ You're running a debug build of Ghostty! Performance will be degraded.</property>",
        result,
    );
}

/// A `C_("id", "English")` in a Blueprint file. `id` borrows from the file;
/// `english` is unescaped and owned.
const BlueprintString = struct { id: []const u8, english: []u8 };

/// Every `C_("id", "English")` in `source`, a Blueprint file.
fn blueprintStrings(
    alloc: Allocator,
    source: []const u8,
) !std.ArrayList(BlueprintString) {
    var result: std.ArrayList(BlueprintString) = .empty;
    errdefer {
        for (result.items) |item| alloc.free(item.english);
        result.deinit(alloc);
    }

    var pos: usize = 0;
    while (std.mem.findPos(u8, source, pos, "C_(")) |at| {
        pos = at + "C_(".len;
        skipSpace(source, &pos);
        // An identifier has nothing to unescape, so it can be borrowed.
        const id_start = pos + 1;
        const id = try blueprintString(alloc, source, &pos);
        defer alloc.free(id);
        skipSpace(source, &pos);
        if (pos >= source.len or source[pos] != ',') return error.InvalidBlueprint;
        pos += 1;
        const text = try blueprintString(alloc, source, &pos);
        errdefer alloc.free(text);
        try result.append(alloc, .{
            .id = source[id_start..][0..id.len],
            .english = text,
        });
    }
    return result;
}

/// The string literal at `pos`, after any whitespace, unescaped.
fn blueprintString(alloc: Allocator, source: []const u8, pos: *usize) ![]u8 {
    skipSpace(source, pos);
    if (pos.* >= source.len or source[pos.*] != '"') return error.InvalidBlueprint;
    pos.* += 1;

    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(alloc);
    while (pos.* < source.len) : (pos.* += 1) {
        switch (source[pos.*]) {
            '"' => {
                pos.* += 1;
                return out.toOwnedSlice(alloc);
            },
            '\\' => {
                pos.* += 1;
                if (pos.* >= source.len) break;
                try out.append(alloc, switch (source[pos.*]) {
                    'n' => '\n',
                    't' => '\t',
                    else => |c| c,
                });
            },
            else => |c| try out.append(alloc, c),
        }
    }
    return error.InvalidBlueprint;
}

fn skipSpace(source: []const u8, pos: *usize) void {
    while (pos.* < source.len and std.ascii.isWhitespace(source[pos.*])) pos.* += 1;
}

test "Blueprint English matches the source catalog" {
    const testing = std.testing;
    const gresource = @import("build/gresource.zig");

    var failed = false;
    inline for (gresource.blueprints) |bp| {
        const path = std.fmt.comptimePrint("ui/{d}.{d}/{s}.blp", .{ bp.major, bp.minor, bp.name });
        var strings = try blueprintStrings(testing.allocator, @embedFile(path));
        defer {
            for (strings.items) |item| testing.allocator.free(item.english);
            strings.deinit(testing.allocator);
        }

        for (strings.items) |item| {
            const id = std.meta.stringToEnum(i18n.Id, item.id) orelse {
                std.debug.print("{s}: unknown message '{s}'\n", .{ path, item.id });
                failed = true;
                continue;
            };
            const expected = i18n.english(id) orelse {
                std.debug.print("{s}: message '{s}' is not plain text\n", .{ path, item.id });
                failed = true;
                continue;
            };
            if (!std.mem.eql(u8, expected, item.english)) {
                std.debug.print(
                    "{s}: '{s}' is \"{s}\" here but \"{s}\" in i18n/en-US.ftl\n",
                    .{ path, item.id, item.english, expected },
                );
                failed = true;
            }
        }
    }
    try testing.expect(!failed);
}

test blueprintStrings {
    const testing = std.testing;
    var strings = try blueprintStrings(testing.allocator,
        \\  label: C_("a.b", "Copy");
        \\  body: C_(
        \\    "c",
        \\    "Say \"hi\""
        \\  );
    );
    defer {
        for (strings.items) |item| testing.allocator.free(item.english);
        strings.deinit(testing.allocator);
    }
    try testing.expectEqual(@as(usize, 2), strings.items.len);
    try testing.expectEqualStrings("a.b", strings.items[0].id);
    try testing.expectEqualStrings("Copy", strings.items[0].english);
    try testing.expectEqualStrings("c", strings.items[1].id);
    try testing.expectEqualStrings("Say \"hi\"", strings.items[1].english);
}
