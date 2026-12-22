//! Generates the table of message identifiers from the source catalog.
//!
//! Run by the build with the path to `i18n/en-US.ftl`. It writes, to
//! standard output, a Zig file declaring `Id`: one tag per message and one
//! per attribute (`msg` and `msg.attr`, which cannot collide because a Fluent
//! identifier cannot contain a dot). Asking for a message that the source
//! catalog does not define is therefore a compile error rather than a string
//! that shows through untranslated.
//!
//! Alongside it is `variables`, indexed by `Id`, listing the variables each
//! pattern refers to. That is what lets the runtime tell a message that can be
//! formatted once and cached from one that needs arguments, and what the
//! tests check every translation against.
//!
//! And `source_text`, also indexed by `Id`: the English of every pattern that
//! is plain text once its term references are substituted, and null for the
//! rest. That is what code needing a message's English at compile time --
//! the command palette's sort order, the C API's command list -- reads,
//! rather than repeating the text beside the identifier.
//!
//! A source catalog with junk in it fails the build: a message the parser
//! skipped would otherwise be missing from `Id` with nothing to say why.

const std = @import("std");
const fluent = @import("fluent");
const ast = fluent.syntax.ast;

pub fn main(init: std.process.Init) !void {
    const alloc = init.arena.allocator();
    const io = init.io;

    const args = try init.minimal.args.toSlice(alloc);
    if (args.len != 2) {
        std.log.err("usage: {s} SOURCE.ftl", .{args[0]});
        std.process.exit(1);
    }
    const path = args[1];

    const source = try std.Io.Dir.cwd().readFileAlloc(io, path, alloc, .unlimited);
    var resource = try fluent.syntax.parse(alloc, source);
    defer resource.deinit();

    if (resource.hasJunk()) {
        for (resource.body) |entry| switch (entry) {
            .junk => |junk| std.log.err(
                "{s}: could not parse bytes {d}..{d}: {s}",
                .{ path, junk.span.start, junk.span.end, junk.content },
            ),
            else => {},
        };
        std.process.exit(1);
    }

    var buf: [4096]u8 = undefined;
    var stdout = std.Io.File.stdout().writerStreaming(io, &buf);
    try generate(alloc, resource, &stdout.interface);
    try stdout.end();
}

/// One message or attribute of the source catalog.
pub const Pattern = struct {
    /// `message`, or `message.attribute`.
    id: []const u8,
    /// The variables it refers to, each once, in the order they first appear.
    vars: []const []const u8,
    /// Its English if it is plain text once terms are substituted.
    text: ?[]const u8,
};

/// Every message and attribute of `resource`, in the order the file defines
/// them. Allocated from `alloc` and never freed piecemeal: pass an arena.
pub fn collect(
    alloc: std.mem.Allocator,
    resource: fluent.syntax.Resource,
) std.mem.Allocator.Error![]const Pattern {
    var patterns: std.ArrayList(Pattern) = .empty;

    // Terms first, so a message can use one defined below it.
    var terms: std.StringHashMapUnmanaged(ast.Pattern) = .empty;
    for (resource.body) |entry| switch (entry) {
        .term => |t| try terms.put(alloc, t.id.name, t.value),
        else => {},
    };

    for (resource.body) |entry| {
        const message = switch (entry) {
            .message => |m| m,
            else => continue,
        };
        const name = message.id.name;
        if (message.value) |value| try patterns.append(alloc, .{
            .id = name,
            .vars = try variables(alloc, value),
            .text = try plainText(alloc, &terms, value),
        });
        for (message.attributes) |attr| try patterns.append(alloc, .{
            .id = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ name, attr.id.name }),
            .vars = try variables(alloc, attr.value),
            .text = try plainText(alloc, &terms, attr.value),
        });
    }
    return patterns.items;
}

/// Write the `Id` enum and its `variables` table for `resource`.
fn generate(
    alloc: std.mem.Allocator,
    resource: fluent.syntax.Resource,
    w: *std.Io.Writer,
) !void {
    const patterns = try collect(alloc, resource);

    try w.writeAll(
        \\// THIS FILE IS AUTO GENERATED from i18n/en-US.ftl by
        \\// src/build/i18n_ids.zig. Edit the catalog, not this file.
        \\
        \\/// Every message and attribute in the source catalog. An attribute is
        \\/// named `message.attribute`.
        \\pub const Id = enum {
        \\
    );
    for (patterns) |p| try w.print("    {f},\n", .{std.zig.fmtId(p.id)});
    try w.writeAll(
        \\};
        \\
        \\/// The variables each pattern refers to, indexed by `Id`, in the
        \\/// order they first appear.
        \\pub const variables = [_][]const []const u8{
        \\
    );
    for (patterns) |p| {
        try w.writeAll("    &.{");
        for (p.vars, 0..) |v, i| {
            if (i > 0) try w.writeAll(", ");
            try w.print("\"{f}\"", .{std.zig.fmtString(v)});
        }
        try w.writeAll("},\n");
    }
    try w.writeAll(
        \\};
        \\
        \\/// The English of each pattern that is plain text with its terms
        \\/// substituted, indexed by `Id`; null for the rest.
        \\pub const source_text = [_]?[:0]const u8{
        \\
    );
    for (patterns) |p| {
        if (p.text) |t|
            try w.print("    \"{f}\",\n", .{std.zig.fmtString(t)})
        else
            try w.writeAll("    null,\n");
    }
    try w.writeAll("};\n");
}

/// The text of `pattern` if it is plain text once its term references are
/// substituted, or null if it has anything a caller would have to supply.
fn plainText(
    alloc: std.mem.Allocator,
    terms: *const std.StringHashMapUnmanaged(ast.Pattern),
    pattern: ast.Pattern,
) std.mem.Allocator.Error!?[]const u8 {
    var out: std.ArrayList(u8) = .empty;
    if (!try appendPlain(alloc, terms, pattern, &out, 0)) return null;
    return out.items;
}

fn appendPlain(
    alloc: std.mem.Allocator,
    terms: *const std.StringHashMapUnmanaged(ast.Pattern),
    pattern: ast.Pattern,
    out: *std.ArrayList(u8),
    depth: usize,
) std.mem.Allocator.Error!bool {
    // A term that refers to itself, however indirectly.
    if (depth > 16) return false;
    for (pattern.elements) |element| switch (element) {
        .text => |t| try out.appendSlice(alloc, t),
        .placeable => |expr| switch (expr.*) {
            .string_literal => |lit| {
                var w: std.Io.Writer.Allocating = .fromArrayList(alloc, out);
                defer out.* = w.toArrayList();
                lit.unescape(&w.writer) catch return error.OutOfMemory;
            },
            .term_reference => |t| {
                if (t.attribute != null or t.arguments != null) return false;
                const value = terms.get(t.id.name) orelse return false;
                if (!try appendPlain(alloc, terms, value, out, depth + 1)) return false;
            },
            else => return false,
        },
    };
    return true;
}

/// The variables `pattern` refers to, each once.
fn variables(alloc: std.mem.Allocator, pattern: ast.Pattern) ![]const []const u8 {
    var found: std.ArrayList([]const u8) = .empty;
    try walkPattern(alloc, &found, pattern);
    return found.items;
}

fn walkPattern(
    alloc: std.mem.Allocator,
    found: *std.ArrayList([]const u8),
    pattern: ast.Pattern,
) std.mem.Allocator.Error!void {
    for (pattern.elements) |element| switch (element) {
        .text => {},
        .placeable => |expr| try walkExpression(alloc, found, expr.*),
    };
}

fn walkExpression(
    alloc: std.mem.Allocator,
    found: *std.ArrayList([]const u8),
    expr: ast.Expression,
) std.mem.Allocator.Error!void {
    switch (expr) {
        .string_literal, .number_literal, .message_reference => {},
        .variable_reference => |id| {
            for (found.items) |v| if (std.mem.eql(u8, v, id.name)) return;
            try found.append(alloc, id.name);
        },
        .term_reference => |t| if (t.arguments) |a| try walkArguments(alloc, found, a),
        .function_reference => |f| try walkArguments(alloc, found, f.arguments),
        .select_expression => |s| {
            try walkExpression(alloc, found, s.selector.*);
            for (s.variants) |v| try walkPattern(alloc, found, v.value);
        },
        .placeable => |inner| try walkExpression(alloc, found, inner.*),
    }
}

fn walkArguments(
    alloc: std.mem.Allocator,
    found: *std.ArrayList([]const u8),
    args: ast.CallArguments,
) std.mem.Allocator.Error!void {
    for (args.positional) |p| try walkExpression(alloc, found, p);
}

test "messages, attributes and their variables" {
    const alloc = std.testing.allocator;
    var arena: std.heap.ArenaAllocator = .init(alloc);
    defer arena.deinit();

    var resource = try fluent.syntax.parse(alloc,
        \\-app = Ghostty
        \\plain = Hello
        \\about = About { -app }
        \\greet = Hello, { $name }, from { -app }
        \\count = { $n ->
        \\    [one] One { $thing }
        \\   *[other] { NUMBER($n) } { $thing }
        \\ }
        \\dialog =
        \\    .title = Title
        \\    .body = { $path }
        \\
    );
    defer resource.deinit();

    var out: std.Io.Writer.Allocating = .init(alloc);
    defer out.deinit();
    try generate(arena.allocator(), resource, &out.writer);

    try std.testing.expectEqualStrings(
        \\// THIS FILE IS AUTO GENERATED from i18n/en-US.ftl by
        \\// src/build/i18n_ids.zig. Edit the catalog, not this file.
        \\
        \\/// Every message and attribute in the source catalog. An attribute is
        \\/// named `message.attribute`.
        \\pub const Id = enum {
        \\    plain,
        \\    about,
        \\    greet,
        \\    count,
        \\    @"dialog.title",
        \\    @"dialog.body",
        \\};
        \\
        \\/// The variables each pattern refers to, indexed by `Id`, in the
        \\/// order they first appear.
        \\pub const variables = [_][]const []const u8{
        \\    &.{},
        \\    &.{},
        \\    &.{"name"},
        \\    &.{"n", "thing"},
        \\    &.{},
        \\    &.{"path"},
        \\};
        \\
        \\/// The English of each pattern that is plain text with its terms
        \\/// substituted, indexed by `Id`; null for the rest.
        \\pub const source_text = [_]?[:0]const u8{
        \\    "Hello",
        \\    "About Ghostty",
        \\    null,
        \\    null,
        \\    "Title",
        \\    null,
        \\};
        \\
    , out.written());
}
