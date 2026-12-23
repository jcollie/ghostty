//! The rectangular area addressed by the VT420 rectangle sequences
//! (DECCRA, DECERA, DECSERA, DECFRA, DECRQCRA).
const std = @import("std");
const testing = std.testing;
const size = @import("size.zig");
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
    /// `origin` is set (DECOM), coordinates are relative to its top-left,
    /// as in xterm. The margins do not otherwise limit the rectangle.
    /// Omitted coordinates default to the edges of the screen, and
    /// coordinates are clamped to it. Returns null if the rectangle is
    /// empty.
    pub fn resolve(
        self: Rect,
        rows: size.CellCountInt,
        cols: size.CellCountInt,
        origin: ?Terminal.ScrollingRegion,
    ) ?Resolved {
        if (rows == 0 or cols == 0) return null;
        const top_margin: u16 = if (origin) |o| o.top else 0;
        const left_margin: u16 = if (origin) |o| o.left else 0;
        const top = limit(self.top, 1, top_margin, rows);
        const left = limit(self.left, 1, left_margin, cols);
        const bottom = limit(self.bottom, rows, top_margin, rows);
        const right = limit(self.right, cols, left_margin, cols);
        if (top > bottom or left > right) return null;
        return .{
            .top = top - 1,
            .left = left - 1,
            .bottom = bottom - 1,
            .right = right - 1,
        };
    }

    fn limit(v: u16, default: u16, margin: u16, max: u16) u16 {
        const n = if (v == 0) default else v;
        return std.math.clamp(n +| margin, 1, max);
    }
};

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
        // Origin mode offsets the rectangle but doesn't limit it to the
        // margins.
        .{
            .rect = .{},
            .origin = region,
            .expected = .{ .top = 1, .left = 2, .bottom = 4, .right = 9 },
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
