const std = @import("std");
const builtin = @import("builtin");
const assert = @import("../../quirks.zig").inlineAssert;
const Allocator = std.mem.Allocator;
const cimgui = @import("dcimgui");
const inspector = @import("../main.zig");
const widgets = @import("../widgets.zig");
const i18n = widgets.i18n;
const input = @import("../../input.zig");
const renderer = @import("../../renderer.zig");
const terminal = @import("../../terminal/main.zig");
const Surface = @import("../../Surface.zig");
const global = @import("../../global.zig");

/// This is discovered via the hardcoded string in the ImGui demo window.
const window_imgui_demo = "Dear ImGui Demo";

/// The inspector's windows. Each is named by its translated title, with the
/// message identifier as its ImGui identity (see `widgets.label`), so that
/// `ImGui_Begin`, `DockBuilderDockWindow` and `SetWindowFocusStr` agree.
const Window = enum {
    keyboard,
    terminal,
    surface,
    termio,
    renderer,

    fn name(self: Window, buf: *widgets.Buf) [:0]const u8 {
        return switch (self) {
            .keyboard => widgets.label(buf, .@"inspector-surface-windows.keyboard"),
            .terminal => widgets.label(buf, .@"inspector-surface-windows.terminal"),
            .surface => widgets.label(buf, .@"inspector-surface-windows.surface"),
            .termio => widgets.label(buf, .@"inspector-surface-windows.terminal-io"),
            .renderer => widgets.label(buf, .@"inspector-surface-windows.renderer"),
        };
    }
};

pub const Inspector = struct {
    /// Internal GUI state
    surface_info: Info,
    key_stream: widgets.key.Stream,
    terminal_info: widgets.terminal.Info,
    vt_stream: widgets.termio.Stream,
    renderer_info: widgets.renderer.Info,
    show_demo_window: bool,

    pub fn init(alloc: Allocator) !Inspector {
        return .{
            .surface_info = .empty,
            .key_stream = try .init(alloc),
            .terminal_info = .empty,
            .vt_stream = try .init(alloc),
            .renderer_info = .empty,
            .show_demo_window = true,
        };
    }

    pub fn deinit(self: *Inspector, alloc: Allocator) void {
        self.key_stream.deinit(alloc);
        self.vt_stream.deinit(alloc);
        self.renderer_info.deinit(alloc);
    }

    pub fn draw(
        self: *Inspector,
        surface: *Surface,
        mouse: Mouse,
    ) void {
        // Create our dockspace first. If we had to setup our dockspace,
        // then it is a first render.
        const dockspace_id = cimgui.c.ImGui_GetID("Main Dockspace");
        const first_render = createDockSpace(dockspace_id);
        var buf: widgets.Buf = undefined;

        // Draw everything that requires the terminal state mutex.
        {
            surface.renderer_state.mutex.lockUncancelable(global.io());
            defer surface.renderer_state.mutex.unlock(global.io());
            const t = surface.renderer_state.terminal;

            // Terminal info window
            {
                self.terminal_info.dockDetached();
                const open = cimgui.c.ImGui_Begin(
                    Window.terminal.name(&buf),
                    null,
                    cimgui.c.ImGuiWindowFlags_NoFocusOnAppearing,
                );
                defer cimgui.c.ImGui_End();
                self.terminal_info.draw(open, t);
            }

            // Surface info window
            {
                const open = cimgui.c.ImGui_Begin(
                    Window.surface.name(&buf),
                    null,
                    cimgui.c.ImGuiWindowFlags_NoFocusOnAppearing,
                );
                defer cimgui.c.ImGui_End();
                self.surface_info.draw(
                    open,
                    surface,
                    mouse,
                );
            }

            // Keyboard info window
            {
                const open = cimgui.c.ImGui_Begin(
                    Window.keyboard.name(&buf),
                    null,
                    cimgui.c.ImGuiWindowFlags_NoFocusOnAppearing,
                );
                defer cimgui.c.ImGui_End();
                self.key_stream.draw(
                    open,
                    surface.alloc,
                );
            }

            // Terminal IO window
            {
                const open = cimgui.c.ImGui_Begin(
                    Window.termio.name(&buf),
                    null,
                    cimgui.c.ImGuiWindowFlags_NoFocusOnAppearing,
                );
                defer cimgui.c.ImGui_End();
                if (open) {
                    self.vt_stream.draw(
                        surface,
                        &t.colors.palette.current,
                    );
                }
            }

            // Renderer info window
            {
                const open = cimgui.c.ImGui_Begin(
                    Window.renderer.name(&buf),
                    null,
                    cimgui.c.ImGuiWindowFlags_NoFocusOnAppearing,
                );
                defer cimgui.c.ImGui_End();
                self.renderer_info.draw(
                    surface.alloc,
                    open,
                );
            }
        }

        // In debug we show the ImGui demo window so we can easily view
        // available widgets and such.
        if (comptime builtin.mode == .debug) {
            if (self.show_demo_window) {
                cimgui.c.ImGui_ShowDemoWindow(&self.show_demo_window);
            }
        }

        if (first_render) {
            // On first render, setup our initial focus state. We only
            // do this on first render so that we can let the user change
            // focus afterward without it snapping back.
            cimgui.c.ImGui_SetWindowFocusStr(Window.terminal.name(&buf));
        }
    }

    /// Create the global dock space for the inspector. A dock space
    /// is a special area where windows can be docked into. The global
    /// dock space fills the entire main viewport.
    ///
    /// Returns true if this was the first time the dock space was created.
    fn createDockSpace(dockspace_id: cimgui.c.ImGuiID) bool {
        const viewport: *cimgui.c.ImGuiViewport = cimgui.c.ImGui_GetMainViewport();
        var buf: widgets.Buf = undefined;

        // Initial Docking setup
        const setup = cimgui.ImGui_DockBuilderGetNode(dockspace_id) == null;
        if (setup) {
            // Register our dockspace node
            assert(cimgui.ImGui_DockBuilderAddNodeEx(
                dockspace_id,
                cimgui.ImGuiDockNodeFlagsPrivate.DockSpace,
            ) == dockspace_id);

            // Ensure it is the full size of the viewport
            cimgui.ImGui_DockBuilderSetNodeSize(
                dockspace_id,
                viewport.Size,
            );

            // We only initialize one central docking point now but
            // this is the point we'd pre-split and so on for the initial
            // layout.
            const dock_id_main: cimgui.c.ImGuiID = dockspace_id;
            cimgui.ImGui_DockBuilderDockWindow(window_imgui_demo, dock_id_main);
            cimgui.ImGui_DockBuilderDockWindow(Window.terminal.name(&buf), dock_id_main);
            cimgui.ImGui_DockBuilderDockWindow(Window.surface.name(&buf), dock_id_main);
            cimgui.ImGui_DockBuilderDockWindow(Window.keyboard.name(&buf), dock_id_main);
            cimgui.ImGui_DockBuilderDockWindow(Window.termio.name(&buf), dock_id_main);
            cimgui.ImGui_DockBuilderDockWindow(Window.renderer.name(&buf), dock_id_main);
            cimgui.ImGui_DockBuilderFinish(dockspace_id);
        }

        // Put the dockspace over the viewport.
        assert(cimgui.c.ImGui_DockSpaceOverViewportEx(
            dockspace_id,
            viewport,
            cimgui.c.ImGuiDockNodeFlags_PassthruCentralNode,
            null,
        ) == dockspace_id);
        return setup;
    }
};

pub const Mouse = struct {
    /// Last hovered x/y
    last_xpos: f64 = 0,
    last_ypos: f64 = 0,

    // Last hovered screen point
    last_point: ?terminal.Pin = null,
};

/// Surface information inspector widget.
pub const Info = struct {
    pub const empty: Info = .{};

    /// Draw the surface info window.
    pub fn draw(
        self: *Info,
        open: bool,
        surface: *const Surface,
        mouse: Mouse,
    ) void {
        _ = self;
        if (!open) return;

        var buf: widgets.Buf = undefined;
        if (cimgui.c.ImGui_CollapsingHeader(
            widgets.label(&buf, .@"inspector-surface-help"),
            cimgui.c.ImGuiTreeNodeFlags_None,
        )) {
            cimgui.c.ImGui_TextWrapped("%s", i18n.t(.@"inspector-surface-help.text").ptr);
        }

        cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-surface-dimensions"));
        dimensionsTable(surface);

        cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-surface-font"));
        fontTable(surface);

        cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-surface-mouse"));
        mouseTable(surface, mouse);
    }
};

fn dimensionsTable(surface: *const Surface) void {
    _ = cimgui.c.ImGui_BeginTable(
        "table_size",
        2,
        cimgui.c.ImGuiTableFlags_None,
    );
    defer cimgui.c.ImGui_EndTable();

    // Screen Size
    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-dimensions.screen-size"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "%dpx x %dpx",
                surface.size.screen.width,
                surface.size.screen.height,
            );
        }
    }

    // Grid Size
    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-dimensions.grid-size"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            const grid_size = surface.size.grid();
            var buf: widgets.Buf = undefined;
            cimgui.c.ImGui_TextUnformatted(widgets.fmt(&buf, .@"inspector-surface-grid-size", &.{
                .{ .name = "columns", .value = .int(grid_size.columns) },
                .{ .name = "rows", .value = .int(grid_size.rows) },
            }));
        }
    }

    // Cell Size
    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-dimensions.cell-size"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "%dpx x %dpx",
                surface.size.cell.width,
                surface.size.cell.height,
            );
        }
    }

    // Padding
    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-dimensions.window-padding"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            var buf: widgets.Buf = undefined;
            cimgui.c.ImGui_TextUnformatted(widgets.fmt(&buf, .@"inspector-surface-window-padding", &.{
                .{ .name = "top", .value = .int(surface.size.padding.top) },
                .{ .name = "bottom", .value = .int(surface.size.padding.bottom) },
                .{ .name = "left", .value = .int(surface.size.padding.left) },
                .{ .name = "right", .value = .int(surface.size.padding.right) },
            }));
        }
    }
}

fn fontTable(surface: *const Surface) void {
    _ = cimgui.c.ImGui_BeginTable(
        "table_font",
        2,
        cimgui.c.ImGuiTableFlags_None,
    );
    defer cimgui.c.ImGui_EndTable();

    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-font.size-points"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "%.2f pt",
                surface.font_size.points,
            );
        }
    }

    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-font.size-pixels"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "%.2f px",
                surface.font_size.pixels(),
            );
        }
    }
}

fn mouseTable(
    surface: *const Surface,
    mouse: Mouse,
) void {
    _ = cimgui.c.ImGui_BeginTable(
        "table_mouse",
        2,
        cimgui.c.ImGuiTableFlags_None,
    );
    defer cimgui.c.ImGui_EndTable();

    const surface_mouse = &surface.mouse;
    const t = surface.renderer_state.terminal;

    {
        const hover_point: terminal.point.Coordinate = pt: {
            const p = mouse.last_point orelse break :pt .{};
            const pt = t.screens.active.pages.pointFromPin(
                .active,
                p,
            ) orelse break :pt .{};
            break :pt pt.coord();
        };

        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-mouse.hover-grid"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "row=%d, col=%d",
                hover_point.y,
                hover_point.x,
            );
        }
    }

    {
        const coord: renderer.Coordinate.Terminal = (renderer.Coordinate{
            .surface = .{
                .x = mouse.last_xpos,
                .y = mouse.last_ypos,
            },
        }).convert(.terminal, surface.size).terminal;

        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-mouse.hover-point"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "(%dpx, %dpx)",
                @as(i64, @intFromFloat(coord.x)),
                @as(i64, @intFromFloat(coord.y)),
            );
        }
    }

    const any_click = for (surface_mouse.click_state) |state| {
        if (state == .press) break true;
    } else false;

    click: {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-mouse.click-state"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            if (!any_click) {
                cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-mouse.no-buttons"));
                break :click;
            }

            for (surface_mouse.click_state, 0..) |state, i| {
                if (state != .press) continue;
                const button: input.MouseButton = @fromBackingInt(@intCast(i));
                cimgui.c.ImGui_SameLine();
                cimgui.c.ImGui_Text("%s", @as([*]const u8, @ptrCast(switch (button) {
                    .unknown => "?",
                    .left => "L",
                    .middle => "M",
                    .right => "R",
                    .four => "{4}",
                    .five => "{5}",
                    .six => "{6}",
                    .seven => "{7}",
                    .eight => "{8}",
                    .nine => "{9}",
                    .ten => "{10}",
                    .eleven => "{11}",
                })));
            }
        }
    }

    {
        const left_click_point: terminal.point.Coordinate = pt: {
            const p = surface_mouse.selection_gesture.validatedLeftClickPin(&t.screens) orelse
                break :pt .{};
            const pt = t.screens.active.pages.pointFromPin(
                .active,
                p.*,
            ) orelse break :pt .{};
            break :pt pt.coord();
        };

        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-mouse.click-grid"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "row=%d, col=%d",
                left_click_point.y,
                left_click_point.x,
            );
        }
    }

    {
        cimgui.c.ImGui_TableNextRow();
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-surface-mouse.click-point"));
        }
        {
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            cimgui.c.ImGui_Text(
                "(%dpx, %dpx)",
                @as(u32, @intFromFloat(surface_mouse.selection_gesture.left_click_xpos)),
                @as(u32, @intFromFloat(surface_mouse.selection_gesture.left_click_ypos)),
            );
        }
    }
}
