const std = @import("std");
const cimgui = @import("dcimgui");
const terminal = @import("../../terminal/main.zig");
const widgets = @import("../widgets.zig");
const i18n = widgets.i18n;

/// Render a style as a table.
pub fn table(
    st: terminal.Style,
    palette: ?*const terminal.color.Palette,
) void {
    {
        _ = cimgui.c.ImGui_BeginTable(
            "style",
            2,
            cimgui.c.ImGuiTableFlags_None,
        );
        defer cimgui.c.ImGui_EndTable();
        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-style.foreground"));
            cimgui.c.ImGui_SameLine();
            widgets.helpMarker(i18n.t(.@"inspector-style.foreground-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            color("fg", st.fg_color, palette);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-style.background"));
            cimgui.c.ImGui_SameLine();
            widgets.helpMarker(i18n.t(.@"inspector-style.background-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            color("bg", st.bg_color, palette);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-style.underline"));
            cimgui.c.ImGui_SameLine();
            widgets.helpMarker(i18n.t(.@"inspector-style.underline-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            color("underline", st.underline_color, palette);
        }

        // The flags' names are the fields of `terminal.Style.Flags`, and
        // stay in English; only their help is translated.
        const style_flags = .{
            .{ "bold", .@"inspector-style.bold-tooltip" },
            .{ "italic", .@"inspector-style.italic-tooltip" },
            .{ "faint", .@"inspector-style.faint-tooltip" },
            .{ "blink", .@"inspector-style.blink-tooltip" },
            .{ "inverse", .@"inspector-style.inverse-tooltip" },
            .{ "invisible", .@"inspector-style.invisible-tooltip" },
            .{ "strikethrough", .@"inspector-style.strikethrough-tooltip" },
        };
        inline for (style_flags) |entry| entry: {
            const style = entry[0];
            const help = entry[1];
            if (!@field(st.flags, style)) break :entry;

            cimgui.c.ImGui_TableNextRow();
            {
                _ = cimgui.c.ImGui_TableSetColumnIndex(0);
                cimgui.c.ImGui_Text(style.ptr);
                cimgui.c.ImGui_SameLine();
                widgets.helpMarker(i18n.t(help));
            }
            {
                _ = cimgui.c.ImGui_TableSetColumnIndex(1);
                cimgui.c.ImGui_Text("true");
            }
        }
    }

    cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-style.unset-note").ptr);
}

/// Render a style color.
pub fn color(
    id: [:0]const u8,
    c: terminal.Style.Color,
    palette: ?*const terminal.color.Palette,
) void {
    cimgui.c.ImGui_PushID(id);
    defer cimgui.c.ImGui_PopID();

    switch (c.value()) {
        .none => cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-style-color.default")),

        .palette => |idx| {
            var buf: widgets.Buf = undefined;
            cimgui.c.ImGui_TextUnformatted(widgets.fmt(&buf, .@"inspector-style-color-palette", &.{
                .{ .name = "index", .value = .int(idx) },
            }));
            if (palette) |p| {
                const rgb = p[idx];
                var data: [3]f32 = .{
                    @as(f32, @floatFromInt(rgb.r)) / 255,
                    @as(f32, @floatFromInt(rgb.g)) / 255,
                    @as(f32, @floatFromInt(rgb.b)) / 255,
                };
                _ = cimgui.c.ImGui_ColorEdit3(
                    "color_fg",
                    &data,
                    cimgui.c.ImGuiColorEditFlags_DisplayHex |
                        cimgui.c.ImGuiColorEditFlags_NoPicker |
                        cimgui.c.ImGuiColorEditFlags_NoLabel,
                );
            }
        },

        .rgb => |rgb| {
            var data: [3]f32 = .{
                @as(f32, @floatFromInt(rgb.r)) / 255,
                @as(f32, @floatFromInt(rgb.g)) / 255,
                @as(f32, @floatFromInt(rgb.b)) / 255,
            };
            _ = cimgui.c.ImGui_ColorEdit3(
                "color_fg",
                &data,
                cimgui.c.ImGuiColorEditFlags_DisplayHex |
                    cimgui.c.ImGuiColorEditFlags_NoPicker |
                    cimgui.c.ImGuiColorEditFlags_NoLabel,
            );
        },
    }
}
