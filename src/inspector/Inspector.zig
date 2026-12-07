//! The Inspector is a development tool to debug the terminal. This is
//! useful for terminal application developers as well as people potentially
//! debugging issues in Ghostty itself.
const Inspector = @This();

const std = @import("std");
const assert = @import("../quirks.zig").inlineAssert;
const Allocator = std.mem.Allocator;
const builtin = @import("builtin");
const cimgui = @import("dcimgui");
const Surface = @import("../Surface.zig");
const font = @import("../font/main.zig");
const global = @import("../global.zig");
const i18n = @import("../os/main.zig").i18n;
const terminal = @import("../terminal/main.zig");
const inspector = @import("main.zig");
const widgets = @import("widgets.zig");

const log = std.log.scoped(.inspector);

/// Mouse state that we track in addition to normal mouse states that
/// Ghostty always knows about.
mouse: widgets.surface.Mouse = .{},

// ImGui state
gui: widgets.surface.Inspector,

/// Setup the ImGui state. This requires an ImGui context to be set.
pub fn setup() void {
    const io: *cimgui.c.ImGuiIO = cimgui.c.ImGui_GetIO();

    // Enable docking, which we use heavily for the UI.
    io.ConfigFlags |= cimgui.c.ImGuiConfigFlags_DockingEnable;

    // Our colorspace is sRGB.
    io.ConfigFlags |= cimgui.c.ImGuiConfigFlags_IsSRGB;

    // Disable the ini file to save layout
    io.IniFilename = null;
    io.LogFilename = null;

    // Use our own embedded font
    {
        // TODO: This will have to be recalculated for different screen DPIs.
        // This is currently hardcoded to a 2x content scale.
        const font_size = 16 * 2;

        var font_config: cimgui.c.ImFontConfig = undefined;
        cimgui.ext.ImFontConfig_ImFontConfig(&font_config);
        font_config.FontDataOwnedByAtlas = false;
        const base = cimgui.c.ImFontAtlas_AddFontFromMemoryTTF(
            io.Fonts,
            @ptrCast(@constCast(font.embedded.regular.ptr)),
            @intCast(font.embedded.regular.len),
            font_size,
            &font_config,
            null,
        ) orelse return;

        addFallbackFonts(io.Fonts, base, font_size);
    }
}

/// The most fonts `addFallbackFonts` merges in. Each is read whole into
/// memory by ImGui, and a CJK font can be tens of megabytes.
const max_fallback_fonts = 4;

/// The most codepoints `addFallbackFonts` asks font discovery about. A
/// translation's characters are mostly covered by the first font found for
/// one of them, so this bounds only a script no font on the system has.
const max_fallback_searches = 32;

/// Merge into `base` the system fonts needed for the characters the user's
/// translations use that the embedded font lacks, so that a translated
/// inspector is not drawn as boxes.
///
/// The characters are taken from the inspector's messages in the `.ftl`
/// source of every catalog in the user's locale chain. Nothing is searched for
/// in English: the embedded font covers it. Without font discovery (a build
/// with no fontconfig or CoreText) missing characters stay missing.
fn addFallbackFonts(atlas: *cimgui.c.ImFontAtlas, base: *cimgui.c.ImFont, font_size: f32) void {
    if (comptime font.Discover == void) return;

    const alloc = global.alloc();
    var lib = font.Library.init(alloc) catch return;
    defer lib.deinit();
    var disco = font.Discover.init(lib) catch return;
    defer disco.deinit();

    var fonts: usize = 0;
    var searches: usize = 0;
    for (i18n.sources()) |source| {
        var lines = std.mem.splitScalar(u8, source, '\n');
        var in_inspector = false;
        while (lines.next()) |line| {
            // An entry starts at the beginning of a line, and continues on
            // the indented lines after it. A comment or a blank line ends it.
            if (line.len == 0 or line[0] == '#') {
                in_inspector = false;
                continue;
            }
            if (line[0] != ' ') in_inspector = std.mem.startsWith(u8, line, "inspector-");
            if (!in_inspector) continue;

            const view = std.unicode.Utf8View.init(line) catch continue;
            var it = view.iterator();
            while (it.nextCodepoint()) |cp| {
                if (cp < 0x80 or invisible(cp)) continue;
                if (cimgui.c.ImFont_IsGlyphInFont(base, cp)) continue;
                if (fonts == max_fallback_fonts or searches == max_fallback_searches) return;
                searches += 1;
                if (addFallbackFont(alloc, &disco, atlas, cp, font_size)) fonts += 1;
            }
        }
    }
}

/// A character that is never drawn -- a variation selector, a joiner, a
/// direction mark -- and so needs no font.
fn invisible(cp: u21) bool {
    return switch (cp) {
        0x200B...0x200F, // zero-width space, joiners, direction marks
        0x2028...0x202E, // separators and embeddings
        0x2060...0x206F, // word joiner, isolates, invisible operators
        0xFE00...0xFE0F, // variation selectors
        0xFEFF, // zero-width no-break space
        0xE0100...0xE01EF, // variation selectors supplement
        => true,
        else => false,
    };
}

/// Find a system font with `cp` in it and merge it into the font added
/// last. False if there is none, or it could not be read.
fn addFallbackFont(
    alloc: Allocator,
    disco: *font.Discover,
    atlas: *cimgui.c.ImFontAtlas,
    cp: u21,
    font_size: f32,
) bool {
    var disco_it = disco.discover(alloc, .{ .codepoint = cp }) catch return false;
    defer disco_it.deinit();
    while (disco_it.next() catch return false) |deferred| {
        var face = deferred;
        defer face.deinit();
        if (!face.hasCodepoint(cp, null)) continue;
        var buf: [std.Io.Dir.max_path_bytes]u8 = undefined;
        const file = face.file(&buf) orelse continue;

        var config: cimgui.c.ImFontConfig = undefined;
        cimgui.ext.ImFontConfig_ImFontConfig(&config);
        config.MergeMode = true;
        config.FontNo = file.index;
        if (cimgui.c.ImFontAtlas_AddFontFromFileTTF(
            atlas,
            file.path.ptr,
            font_size,
            &config,
            null,
        ) == null) continue;

        log.debug("inspector fallback font for U+{X:0>4}: {s}", .{ cp, file.path });
        return true;
    }
    return false;
}

pub fn init(alloc: Allocator) !Inspector {
    var gui: widgets.surface.Inspector = try .init(alloc);
    errdefer gui.deinit(alloc);
    return .{ .gui = gui };
}

pub fn deinit(self: *Inspector, alloc: Allocator) void {
    self.gui.deinit(alloc);
}

/// Returns the renderer info panel. This is a convenience function
/// to access and find this state to read and modify.
pub fn rendererInfo(self: *Inspector) *widgets.renderer.Info {
    return &self.gui.renderer_info;
}

/// Record a keyboard event.
pub fn recordKeyEvent(
    self: *Inspector,
    alloc: Allocator,
    ev: inspector.KeyEvent,
) Allocator.Error!void {
    const max_capacity = 50;

    const events: *widgets.key.EventRing = &self.gui.key_stream.events;
    events.append(ev) catch |err| switch (err) {
        error.OutOfMemory => if (events.capacity() < max_capacity) {
            // We're out of memory, but we can allocate to our capacity.
            const new_capacity = @min(events.capacity() * 2, max_capacity);
            try events.resize(alloc, new_capacity);
            try events.append(ev);
        } else {
            var it = events.iterator(.forward);
            if (it.next()) |old_ev| old_ev.deinit(alloc);
            events.deleteOldest(1);
            try events.append(ev);
        },
    };
}

/// Record data read from the pty.
pub fn recordPtyRead(
    self: *Inspector,
    alloc: Allocator,
    t: *terminal.Terminal,
    data: []const u8,
) !void {
    try self.gui.vt_stream.recordPtyRead(
        alloc,
        t,
        data,
    );
}

/// Render the frame.
pub fn render(
    self: *Inspector,
    surface: *Surface,
) void {
    // Draw the UI
    self.gui.draw(
        surface,
        self.mouse,
    );

    // We always trigger a rebuild of the surface when the inspector
    // is focused because modifying the inspector can change the terminal
    // state. This is KIND OF expensive (wasted CPU if nothing was done)
    // but the inspector is a development tool and it expressly costs
    // more resources while open so its okay.
    surface.renderer_thread.wakeup.notify() catch {};
}
