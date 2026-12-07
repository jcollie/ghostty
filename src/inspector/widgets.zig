const std = @import("std");
const cimgui = @import("dcimgui");
pub const i18n = @import("../os/main.zig").i18n;

pub const page = @import("widgets/page.zig");
pub const pagelist = @import("widgets/pagelist.zig");
pub const key = @import("widgets/key.zig");
pub const renderer = @import("widgets/renderer.zig");
pub const screen = @import("widgets/screen.zig");
pub const style = @import("widgets/style.zig");
pub const surface = @import("widgets/surface.zig");
pub const terminal = @import("widgets/terminal.zig");
pub const termio = @import("widgets/termio.zig");

/// A buffer for `label` and `fmt`. ImGui copies what it is given before the
/// call returns, so one buffer serves every label a function draws.
pub const Buf = [256]u8;

/// The translation of `id` as an ImGui label, `"<text>###<id>"`.
///
/// ImGui identifies a window, a header or a button by its label, so a
/// translated label would make the identity depend on the locale, and two
/// messages translated alike in one window would become one widget.
/// Everything after `###` is the identity and is not shown, so the message
/// identifier keeps it the same in every language.
pub fn label(buf: *Buf, comptime id: i18n.Id) [:0]const u8 {
    const suffix = "###" ++ @tagName(id);
    const text = i18n.t(id);
    const room = buf.len - suffix.len - 1;
    const len = removeIsolates(buf[0..room], text);
    @memcpy(buf[len..][0..suffix.len], suffix);
    buf[len + suffix.len] = 0;
    return buf[0 .. len + suffix.len :0];
}

/// The translation of `id`, formatted with `args`, as an ImGui label whose
/// identity is `identity` formatted with `identity_args`: for a label that
/// names one of several things, such as a page by its index, where `label`'s
/// message identifier would make them all one widget. See `label`.
pub fn labelFmt(
    buf: *Buf,
    comptime id: i18n.Id,
    args: i18n.Args,
    comptime identity: []const u8,
    identity_args: anytype,
) [:0]const u8 {
    // Room for the identity first: a long translation is cut, the identity
    // never is.
    const identity_room = 64;
    const text = fmt(buf[0 .. buf.len - identity_room], id, args);
    const suffix = std.fmt.bufPrintSentinel(
        buf[text.len..],
        "###" ++ identity,
        identity_args,
        0,
    ) catch unreachable; // an identity is a name and a number or two
    return buf[0 .. text.len + suffix.len :0];
}

/// The translation of `id`, formatted with `args` into `buf`. For text drawn
/// every frame: nothing is allocated.
pub fn fmt(buf: []u8, comptime id: i18n.Id, args: i18n.Args) [:0]const u8 {
    const text = i18n.bufPrint(buf, id, args);
    // In place: the result is never longer than what it is made from.
    const len = removeIsolates(buf[0 .. buf.len - 1], text);
    buf[len] = 0;
    return buf[0..len :0];
}

/// Copy `src` into `dst` without Unicode bidi isolates, as much of it as
/// fits, ending on a whole character. Returns the length written. `dst` may
/// be `src` itself, or start at the same place.
///
/// Fluent wraps every placeable in U+2068 and U+2069, so that a right-to-left
/// argument cannot reorder the sentence around it. ImGui lays text out left
/// to right and has no glyph for either, so it would draw them as boxes.
fn removeIsolates(dst: []u8, src: []const u8) usize {
    var len: usize = 0;
    var i: usize = 0;
    while (i < src.len) {
        const n = std.unicode.utf8ByteSequenceLength(src[i]) catch 1;
        const char = src[i..@min(i + n, src.len)];
        i += char.len;
        if (std.mem.eql(u8, char, "\u{2068}") or std.mem.eql(u8, char, "\u{2069}")) continue;
        if (len + char.len > dst.len) break;
        std.mem.copyForwards(u8, dst[len..], char);
        len += char.len;
    }
    return len;
}

test "label, fmt and labelFmt with the catalog loaded" {
    const testing = std.testing;
    var environ: std.process.Environ.Map = .init(testing.allocator);
    defer environ.deinit();
    try environ.put("LANG", "en_US.UTF-8");
    try i18n.load(testing.allocator, &environ);
    defer i18n.unload();

    var buf: Buf = undefined;
    try testing.expectEqualStrings(
        "Overlays###inspector-renderer-overlays",
        label(&buf, .@"inspector-renderer-overlays"),
    );

    // Numbers are grouped for the locale, the plural is chosen, and the
    // isolates around each argument are gone.
    try testing.expectEqualStrings(
        "1,048,576 bytes (1,024 KiB)",
        fmt(&buf, .@"inspector-screen-kitty-graphics.memory-usage-value", &.{
            .{ .name = "bytes", .value = .int(1048576) },
            .{ .name = "kib", .value = .int(1024) },
        }),
    );
    try testing.expectEqualStrings(
        "1 byte (0 KiB)",
        fmt(&buf, .@"inspector-screen-kitty-graphics.memory-usage-value", &.{
            .{ .name = "bytes", .value = .int(1) },
            .{ .name = "kib", .value = .int(0) },
        }),
    );

    try testing.expectEqualStrings(
        "Page 3###Page 3",
        labelFmt(&buf, .@"inspector-page-tree-node", &.{
            .{ .name = "index", .value = .int(3) },
        }, "Page {d}", .{3}),
    );
}

test removeIsolates {
    var buf: [32]u8 = undefined;
    const len = removeIsolates(&buf, "About \u{2068}Ghostty\u{2069}");
    try std.testing.expectEqualStrings("About Ghostty", buf[0..len]);

    // Cut on a whole character, never inside one.
    const short = removeIsolates(buf[0..2], "é");
    try std.testing.expectEqual(@as(usize, 2), short);
    try std.testing.expectEqual(@as(usize, 0), removeIsolates(buf[0..1], "é"));
}

/// Draws a "(?)" disabled text marker that shows some help text
/// on hover.
pub fn helpMarker(text: [:0]const u8) void {
    cimgui.c.ImGui_TextDisabled("(?)");
    if (!cimgui.c.ImGui_BeginItemTooltip()) return;
    defer cimgui.c.ImGui_EndTooltip();

    cimgui.c.ImGui_PushTextWrapPos(cimgui.c.ImGui_GetFontSize() * 35.0);
    defer cimgui.c.ImGui_PopTextWrapPos();

    cimgui.c.ImGui_TextUnformatted(text.ptr);
}

/// DetachableHeader allows rendering a collapsing header that can be
/// detached into its own window.
pub const DetachableHeader = struct {
    /// Set whether the window is detached.
    detached: bool = false,

    /// If true, detaching will move the item into a docking position
    /// to the right.
    dock: bool = true,

    // Internal state do not touch.
    window_first: bool = true,

    /// The dock node to split for the detached window, waiting for
    /// `dockWindow`.
    split_node: cimgui.c.ImGuiID = 0,

    pub fn windowEnd(self: *DetachableHeader) void {
        _ = self;

        // If we started the window, we need to end it.
        cimgui.c.ImGui_End();
    }

    /// Returns null if there is no window created (not detached).
    /// Otherwise returns whether the window is open.
    ///
    /// The first time after detaching, this returns null and leaves the
    /// window to appear on the next frame, once `dockWindow` has made room
    /// for it.
    pub fn window(
        self: *DetachableHeader,
        name: [:0]const u8,
    ) ?bool {
        // If we're not detached, we don't create a window.
        if (!self.detached) {
            self.window_first = true;
            return null;
        }

        // If this is our first time showing the window then we need to
        // setup docking. We only do this on the first time because we
        // don't want to reset a user's docking behavior later.
        if (self.window_first) dock: {
            self.window_first = false;
            if (!self.dock) break :dock;
            const dock_id = cimgui.c.ImGui_GetWindowDockID();
            if (dock_id == 0) break :dock;

            // Splitting the node now would move the window being drawn --
            // the one this header is in -- to a new node between its Begin
            // and its End, and ImGui asserts in End when that happens. So
            // the split waits for `dockWindow`, outside the window.
            self.split_node = dock_id;
            return null;
        }

        return cimgui.c.ImGui_Begin(
            name,
            &self.detached,
            cimgui.c.ImGuiWindowFlags_NoFocusOnAppearing,
        );
    }

    /// Dock a newly detached window to the right of the window it came
    /// from. Must be called outside of that window -- before its Begin --
    /// with the name `window` is given. Does nothing unless a header has
    /// just been detached.
    pub fn dockWindow(self: *DetachableHeader, name: [:0]const u8) void {
        const dock_id = self.split_node;
        if (dock_id == 0) return;
        self.split_node = 0;

        var dock_id_right: cimgui.c.ImGuiID = 0;
        var dock_id_left: cimgui.c.ImGuiID = 0;
        _ = cimgui.ImGui_DockBuilderSplitNode(
            dock_id,
            cimgui.c.ImGuiDir_Right,
            0.4,
            &dock_id_right,
            &dock_id_left,
        );
        cimgui.ImGui_DockBuilderDockWindow(name, dock_id_right);
        cimgui.ImGui_DockBuilderFinish(dock_id);
    }

    pub fn header(
        self: *DetachableHeader,
        name: [:0]const u8,
    ) bool {
        // If we're detached, create a separate window.
        if (self.detached) return false;

        // Make sure all headers have a unique ID in the stack. We only
        // need to do this for the header side because creating a window
        // automatically creates an ID.
        cimgui.c.ImGui_PushID(name);
        defer cimgui.c.ImGui_PopID();

        // Create the collapsing header with the pop out button overlaid.
        cimgui.c.ImGui_SetNextItemAllowOverlap();
        const is_open = cimgui.c.ImGui_CollapsingHeader(
            name,
            cimgui.c.ImGuiTreeNodeFlags_None,
        );

        // Place pop-out button inside the header bar
        const header_max = cimgui.c.ImGui_GetItemRectMax();
        const header_min = cimgui.c.ImGui_GetItemRectMin();
        const frame_height = cimgui.c.ImGui_GetFrameHeight();
        const button_size = frame_height - 4;
        const padding = 4;

        cimgui.c.ImGui_SameLine();
        cimgui.c.ImGui_SetCursorScreenPos(.{
            .x = header_max.x - button_size - padding,
            .y = header_min.y + 2,
        });
        {
            cimgui.c.ImGui_PushStyleVarImVec2(
                cimgui.c.ImGuiStyleVar_FramePadding,
                .{ .x = 0, .y = 0 },
            );
            defer cimgui.c.ImGui_PopStyleVar();
            if (cimgui.c.ImGui_ButtonEx(
                ">>##detach",
                .{ .x = button_size, .y = button_size },
            )) {
                self.detached = true;
            }
        }

        if (cimgui.c.ImGui_IsItemHovered(cimgui.c.ImGuiHoveredFlags_DelayShort)) {
            cimgui.c.ImGui_SetTooltip("%s", i18n.t(.@"inspector-detach-button.tooltip").ptr);
        }

        return is_open;
    }
};
