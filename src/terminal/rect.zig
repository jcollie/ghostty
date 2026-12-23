//! The rectangular area addressed by the VT420 rectangle sequences
//! (DECCARA, DECCRA, DECERA, DECSERA, DECFRA, DECRARA, DECRQCRA).
const std = @import("std");
const testing = std.testing;
const size = @import("size.zig");
const style = @import("style.zig");
const Terminal = @import("Terminal.zig");

/// A rectangle as it arrives in `Pt ; Pl ; Pb ; Pr`. The coordinates are
/// 1-based and inclusive, and zero means the parameter was omitted.
pub const Rect = extern struct {
    top: u16 = 0,
    left: u16 = 0,
    bottom: u16 = 0,
    right: u16 = 0,

    /// A rectangle within the active area. The coordinates are 0-based
    /// and inclusive.
    pub const Resolved = struct {
        top: size.CellCountInt,
        left: size.CellCountInt,
        bottom: size.CellCountInt,
        right: size.CellCountInt,
    };

    /// Resolve the rectangle against a screen of the given size. If
    /// `origin` is set (DECOM), coordinates are relative to its top-left
    /// and the rectangle is limited to it, as in xterm. Otherwise the
    /// margins have no effect. Omitted coordinates default to the edges of
    /// the screen or `origin`, and coordinates are clamped to them. Returns
    /// null if the rectangle is empty.
    pub fn resolve(
        self: Rect,
        rows: size.CellCountInt,
        cols: size.CellCountInt,
        origin: ?Terminal.ScrollingRegion,
    ) ?Resolved {
        if (rows == 0 or cols == 0) return null;
        const area: Terminal.ScrollingRegion = origin orelse .{
            .top = 0,
            .bottom = rows - 1,
            .left = 0,
            .right = cols - 1,
        };
        const top = limit(self.top, 1, area.top, area.bottom);
        const left = limit(self.left, 1, area.left, area.right);
        const bottom = limit(self.bottom, rows, area.top, area.bottom);
        const right = limit(self.right, cols, area.left, area.right);
        if (top > bottom or left > right) return null;
        return .{ .top = top, .left = left, .bottom = bottom, .right = right };
    }

    /// Turn a 1-based coordinate relative to `min` into a 0-based one that
    /// is at most `max`.
    fn limit(v: u16, default: u16, min: u16, max: u16) u16 {
        const n = if (v == 0) default else v;
        return @min((n - 1) +| min, max);
    }
};

/// A change to the attributes of a cell, from DECCARA or DECRARA. Any list
/// of their parameters comes down to clearing some attributes and then
/// inverting some.
pub const AttributeChange = extern struct {
    clear: Attributes = .{},
    invert: Attributes = .{},

    /// The attributes that can be changed. DEC only has the VT420's own
    /// attributes. Invisible is an xterm extension.
    pub const Attributes = packed struct(u8) {
        bold: bool = false,
        underline: bool = false,
        blink: bool = false,
        inverse: bool = false,
        invisible: bool = false,
        _padding: u3 = 0,

        /// The attributes that a parameter of zero stands for. As in xterm
        /// this doesn't have the extension.
        const all: Attributes = .{
            .bold = true,
            .underline = true,
            .blink = true,
            .inverse = true,
        };

        fn int(self: Attributes) u8 {
            return @bitCast(self);
        }

        /// The attribute that an SGR parameter turns on, or null if it
        /// can't be changed.
        fn fromSgr(param: u16) ?Attributes {
            return switch (param) {
                1 => .{ .bold = true },
                4 => .{ .underline = true },
                5 => .{ .blink = true },
                7 => .{ .inverse = true },
                8 => .{ .invisible = true },
                else => null,
            };
        }
    };

    /// The change made by the SGR parameters of DECCARA. Unknown parameters,
    /// including colors, are ignored.
    pub fn fromSet(params: []const u16) AttributeChange {
        var clear: u8 = 0;
        var invert: u8 = 0;
        for (params) |param| {
            if (Attributes.fromSgr(param)) |attr| {
                // Turning on is clearing and then inverting.
                clear |= attr.int();
                invert |= attr.int();
                continue;
            }

            const attr = switch (param) {
                0 => Attributes.all,
                22, 24, 25, 27, 28 => Attributes.fromSgr(param - 20) orelse
                    // 22 turns off 1 rather than 2.
                    Attributes{ .bold = true },
                else => continue,
            };
            clear |= attr.int();
            invert &= ~attr.int();
        }

        return .{ .clear = @bitCast(clear), .invert = @bitCast(invert) };
    }

    /// The change made by the parameters of DECRARA. Unknown parameters are
    /// ignored.
    pub fn fromReverse(params: []const u16) AttributeChange {
        var invert: u8 = 0;
        for (params) |param| {
            const attr = if (param == 0)
                Attributes.all
            else
                Attributes.fromSgr(param) orelse continue;
            invert ^= attr.int();
        }

        return .{ .invert = @bitCast(invert) };
    }

    /// Apply the change to a style.
    pub fn apply(self: AttributeChange, s: style.Style) style.Style {
        const old: Attributes = .{
            .bold = s.flags.bold,
            .underline = s.flags.underline != .none,
            .blink = s.flags.blink,
            .inverse = s.flags.inverse,
            .invisible = s.flags.invisible,
        };
        const new: Attributes = @bitCast(
            (old.int() & ~self.clear.int()) ^ self.invert.int(),
        );

        var result = s;
        result.flags.bold = new.bold;
        result.flags.blink = new.blink;
        result.flags.inverse = new.inverse;
        result.flags.invisible = new.invisible;
        // An existing underline keeps its kind.
        if (new.underline != old.underline) {
            result.flags.underline = if (new.underline) .single else .none;
        }
        return result;
    }
};

test "AttributeChange: fromSet" {
    const plain: style.Style = .{};
    const bold: style.Style = .{ .flags = .{ .bold = true } };
    const everything: style.Style = .{
        .fg_color = .palette(1),
        .flags = .{
            .bold = true,
            .italic = true,
            .blink = true,
            .inverse = true,
            .invisible = true,
            .underline = .curly,
        },
    };

    const cases = [_]struct {
        params: []const u16,
        in: style.Style,
        out: style.Style,
    }{
        .{ .params = &.{}, .in = everything, .out = everything },
        .{ .params = &.{1}, .in = plain, .out = bold },
        .{ .params = &.{1}, .in = bold, .out = bold },
        .{ .params = &.{22}, .in = bold, .out = plain },
        .{ .params = &.{ 1, 22 }, .in = bold, .out = plain },
        .{ .params = &.{ 22, 1 }, .in = plain, .out = bold },
        .{ .params = &.{ 4, 0, 1 }, .in = plain, .out = bold },
        .{ .params = &.{4}, .in = plain, .out = .{ .flags = .{ .underline = .single } } },
        .{ .params = &.{4}, .in = everything, .out = everything },
        .{
            .params = &.{ 1, 4, 5, 7, 8 },
            .in = plain,
            .out = .{ .flags = .{
                .bold = true,
                .underline = .single,
                .blink = true,
                .inverse = true,
                .invisible = true,
            } },
        },
        .{
            .params = &.{0},
            .in = everything,
            .out = .{
                .fg_color = .palette(1),
                .flags = .{ .italic = true, .invisible = true },
            },
        },
        .{
            .params = &.{ 22, 24, 25, 27, 28 },
            .in = everything,
            .out = .{
                .fg_color = .palette(1),
                .flags = .{ .italic = true },
            },
        },
        // Colors and other attributes are ignored.
        .{ .params = &.{ 2, 3, 9, 31, 42, 23, 26, 65535 }, .in = plain, .out = plain },
    };

    for (cases) |case| try testing.expectEqual(
        case.out,
        AttributeChange.fromSet(case.params).apply(case.in),
    );
}

test "AttributeChange: fromReverse" {
    const plain: style.Style = .{};
    const bold: style.Style = .{ .flags = .{ .bold = true } };

    const cases = [_]struct {
        params: []const u16,
        in: style.Style,
        out: style.Style,
    }{
        .{ .params = &.{}, .in = bold, .out = bold },
        .{ .params = &.{1}, .in = plain, .out = bold },
        .{ .params = &.{1}, .in = bold, .out = plain },
        .{ .params = &.{ 1, 1 }, .in = plain, .out = plain },
        .{
            .params = &.{0},
            .in = bold,
            .out = .{ .flags = .{
                .underline = .single,
                .blink = true,
                .inverse = true,
            } },
        },
        .{
            .params = &.{ 4, 8 },
            .in = .{ .flags = .{ .underline = .curly } },
            .out = .{ .flags = .{ .invisible = true } },
        },
        // The parameters that turn attributes off mean nothing here.
        .{ .params = &.{ 22, 31 }, .in = bold, .out = bold },
    };

    for (cases) |case| try testing.expectEqual(
        case.out,
        AttributeChange.fromReverse(case.params).apply(case.in),
    );
}

test "Rect: resolve" {
    const region: Terminal.ScrollingRegion = .{
        .top = 1,
        .bottom = 3,
        .left = 2,
        .right = 8,
    };

    const cases = [_]struct {
        rect: Rect,
        origin: ?Terminal.ScrollingRegion = null,
        expected: ?Rect.Resolved,
    }{
        // Defaults to the whole screen.
        .{
            .rect = .{},
            .expected = .{ .top = 0, .left = 0, .bottom = 4, .right = 9 },
        },
        // Clamped to the screen.
        .{
            .rect = .{ .top = 2, .left = 3, .bottom = 65535, .right = 65535 },
            .expected = .{ .top = 1, .left = 2, .bottom = 4, .right = 9 },
        },
        // Empty.
        .{ .rect = .{ .top = 3, .bottom = 2 }, .expected = null },
        .{ .rect = .{ .left = 3, .right = 2 }, .expected = null },
        // Origin mode offsets the rectangle and limits it to the margins.
        .{
            .rect = .{},
            .origin = region,
            .expected = .{ .top = 1, .left = 2, .bottom = 3, .right = 8 },
        },
        .{
            .rect = .{ .top = 2, .left = 2, .bottom = 4, .right = 8 },
            .origin = region,
            .expected = .{ .top = 2, .left = 3, .bottom = 3, .right = 8 },
        },
        .{
            .rect = .{ .top = 65535, .left = 65535, .bottom = 65535, .right = 65535 },
            .origin = region,
            .expected = .{ .top = 3, .left = 8, .bottom = 3, .right = 8 },
        },
        .{
            .rect = .{ .top = 1, .left = 1, .bottom = 1, .right = 1 },
            .origin = region,
            .expected = .{ .top = 1, .left = 2, .bottom = 1, .right = 2 },
        },
    };

    for (cases) |case| {
        try testing.expectEqual(
            case.expected,
            case.rect.resolve(5, 10, case.origin),
        );
    }
}
