const std = @import("std");
const cimgui = @import("dcimgui");
const terminal = @import("../../terminal/main.zig");
const pagepkg = @import("../../terminal/page.zig");
const stylepkg = @import("../../terminal/style.zig");
const widgets = @import("../widgets.zig");
const i18n = widgets.i18n;

const PageList = terminal.PageList;

/// Cell pointers resolved against a Node.PreservedPage rather than the
/// PageList node.
/// Omitting the node makes it impossible for inspector helpers to
/// accidentally restore the original compressed page.
const InspectedCell = struct {
    row: *pagepkg.Row,
    cell: *pagepkg.Cell,
    row_idx: terminal.size.CellCountInt,
    col_idx: terminal.size.CellCountInt,
};

/// PageList inspector widget.
pub const Inspector = struct {
    pub const empty: Inspector = .{};

    pub fn draw(_: *const Inspector, pages: *PageList) void {
        var buf: widgets.Buf = undefined;
        cimgui.c.ImGui_TextWrapped("%s", i18n.t(.@"inspector-pagelist-intro").ptr);

        if (cimgui.c.ImGui_CollapsingHeader(
            widgets.label(&buf, .@"inspector-pagelist-overview"),
            cimgui.c.ImGuiTreeNodeFlags_DefaultOpen,
        )) {
            summaryTable(pages);
        }

        if (cimgui.c.ImGui_CollapsingHeader(
            widgets.label(&buf, .@"inspector-pagelist-compression"),
            cimgui.c.ImGuiTreeNodeFlags_DefaultOpen,
        )) {
            compressionTable(pages);
        }

        if (cimgui.c.ImGui_CollapsingHeader(
            widgets.label(&buf, .@"inspector-pagelist-scrollbar-regions"),
            cimgui.c.ImGuiTreeNodeFlags_DefaultOpen,
        )) {
            cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-pagelist-scrollbar"));
            scrollbarInfo(pages);
            cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-pagelist-regions"));
            regionsTable(pages);
        }

        if (cimgui.c.ImGui_CollapsingHeader(
            widgets.label(&buf, .@"inspector-pagelist-tracked-pins"),
            cimgui.c.ImGuiTreeNodeFlags_DefaultOpen,
        )) {
            trackedPinsTable(pages);
        }

        if (cimgui.c.ImGui_CollapsingHeader(
            widgets.label(&buf, .@"inspector-pagelist-pages"),
            cimgui.c.ImGuiTreeNodeFlags_DefaultOpen,
        )) {
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-pages.tooltip"));

            const active_pin = pages.getTopLeft(.active);
            const viewport_pin = pages.getTopLeft(.viewport);

            var row_offset = pages.total_rows;
            var index: usize = pages.totalPages();
            var node = pages.pages.last;
            while (node) |page_node| : (node = page_node.prev) {
                const rows = page_node.rows();
                const resident = page_node.pageIfResident();
                const compressed = page_node.storage() == .compressed;
                row_offset -= rows;
                index -= 1;

                // We use our location as the ID so that even if reallocations
                // happen we remain open if we're open already.
                cimgui.c.ImGui_PushIDInt(@intCast(index));
                defer cimgui.c.ImGui_PopID();

                // Open up the tree node.
                if (!widgets.page.treeNode(.{
                    .cols = page_node.cols(),
                    .rows = rows,
                    .index = index,
                    .row_range = .{ row_offset, row_offset + rows - 1 },
                    .active = node == active_pin.node,
                    .viewport = node == viewport_pin.node,
                    .compressed = compressed,
                    .dirty = if (resident) |page| page.isDirty() else null,
                })) continue;
                defer cimgui.c.ImGui_TreePop();

                // Decode compressed contents into a temporary page. The
                // original node stays compressed while its entry is open.
                var preserved = page_node.pagePreservingState(
                    std.heap.page_allocator,
                ) catch {
                    cimgui.c.ImGui_TextDisabled(
                        "%s",
                        i18n.t(.@"inspector-pagelist-pages.copy-failed").ptr,
                    );
                    continue;
                };
                defer preserved.deinit();
                widgets.page.inspector(preserved.page());
            }
        }
    }
};

fn summaryTable(pages: *const PageList) void {
    if (!cimgui.c.ImGui_BeginTable(
        "pagelist_summary",
        3,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-overview.active-grid"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-overview.active-grid-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    var grid_buf: [64]u8 = undefined;
    cimgui.c.ImGui_TextUnformatted(widgets.fmt(&grid_buf, .@"inspector-pagelist-overview-active-grid-size", &.{
        .{ .name = "cols", .value = .int(pages.cols) },
        .{ .name = "rows", .value = .int(pages.rows) },
    }));

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-overview.pages"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-overview.pages-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_Text("%zu", pages.totalPages());

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-overview.total-rows"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-overview.total-rows-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_Text("%zu", pages.total_rows);

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-overview.scrollback-limit"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-overview.scrollback-limit-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    var limit_buf: [64]u8 = undefined;
    const limit = formatBytes(&limit_buf, pages.limits.max(.bytes));
    cimgui.c.ImGui_TextUnformatted(limit.ptr);

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-overview.viewport"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-overview.viewport-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_Text("%s", @tagName(pages.viewport).ptr);
}

fn compressionTable(pages: *const PageList) void {
    const memory = pages.memoryStats();

    if (!cimgui.c.ImGui_BeginTable(
        "pagelist_compression",
        3,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    compressionTextRow(
        i18n.t(.@"inspector-pagelist-compression.platform-support"),
        i18n.t(.@"inspector-pagelist-compression.platform-support-tooltip"),
        if (terminal.compression_enabled)
            i18n.t(.@"inspector-pagelist-compression.supported")
        else
            i18n.t(.@"inspector-pagelist-compression.unsupported"),
    );

    var state_buf: [96]u8 = undefined;
    const state = widgets.fmt(&state_buf, .@"inspector-pagelist-compression-page-states", &.{
        .{ .name = "compressed", .value = .int(memory.compressed_pages) },
        .{ .name = "resident", .value = .int(memory.resident_pages) },
    });
    compressionTextRow(
        i18n.t(.@"inspector-pagelist-compression.page-states"),
        i18n.t(.@"inspector-pagelist-compression.page-states-tooltip"),
        state,
    );

    var raw_buf: [64]u8 = undefined;
    compressionTextRow(
        i18n.t(.@"inspector-pagelist-compression.uncompressed-size"),
        i18n.t(.@"inspector-pagelist-compression.uncompressed-size-tooltip"),
        formatBytes(&raw_buf, memory.raw_bytes),
    );

    var encoded_buf: [64]u8 = undefined;
    var compressed_raw_buf: [64]u8 = undefined;
    var storage_buf: [160]u8 = undefined;
    const storage = if (memory.decommitted_raw_bytes > 0) storage: {
        const ratio = percentage(
            memory.encoded_bytes,
            memory.decommitted_raw_bytes,
        );
        break :storage widgets.fmt(&storage_buf, .@"inspector-pagelist-compression-storage", &.{
            .{ .name = "encoded", .value = .{ .string = formatBytes(&encoded_buf, memory.encoded_bytes) } },
            .{ .name = "raw", .value = .{ .string = formatBytes(
                &compressed_raw_buf,
                memory.decommitted_raw_bytes,
            ) } },
            .{ .name = "ratio", .value = decimal(ratio, 1) },
        });
    } else i18n.t(.@"inspector-pagelist-compression.compressed-storage-none");
    compressionTextRow(
        i18n.t(.@"inspector-pagelist-compression.compressed-storage"),
        i18n.t(.@"inspector-pagelist-compression.compressed-storage-tooltip"),
        storage,
    );

    var resident_buf: [64]u8 = undefined;
    compressionTextRow(
        i18n.t(.@"inspector-pagelist-compression.estimated-resident"),
        i18n.t(.@"inspector-pagelist-compression.estimated-resident-tooltip"),
        formatBytes(&resident_buf, memory.estimatedResidentBytes()),
    );

    var savings_bytes_buf: [64]u8 = undefined;
    var savings_buf: [128]u8 = undefined;
    const savings = memory.estimatedSavings();
    const savings_text = widgets.fmt(&savings_buf, .@"inspector-pagelist-compression-savings", &.{
        .{ .name = "savings", .value = .{ .string = formatBytes(&savings_bytes_buf, savings) } },
        .{ .name = "percent", .value = decimal(percentage(savings, memory.raw_bytes), 1) },
    });
    compressionTextRow(
        i18n.t(.@"inspector-pagelist-compression.estimated-savings"),
        i18n.t(.@"inspector-pagelist-compression.estimated-savings-tooltip"),
        savings_text,
    );
}

/// A number written with exactly `digits` digits after the decimal point,
/// in the user's locale.
fn decimal(value: f64, digits: u8) i18n.Value {
    return .{ .number = .{
        .value = value,
        .options = .{
            .minimum_fraction_digits = digits,
            .maximum_fraction_digits = digits,
        },
    } };
}

fn compressionTextRow(
    label: [:0]const u8,
    help: [:0]const u8,
    value: [:0]const u8,
) void {
    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_Text("%s", label.ptr);
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(help);
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_TextUnformatted(value.ptr);
}

fn formatBytes(buf: []u8, bytes: usize) [:0]const u8 {
    if (bytes >= 1024 * 1024) {
        const value: f64 = @as(f64, @floatFromInt(bytes)) / (1024 * 1024);
        return widgets.fmt(buf, .@"inspector-pagelist-size-mib", &.{
            .{ .name = "mib", .value = decimal(value, 2) },
        });
    }

    if (bytes >= 1024) {
        const value: f64 = @as(f64, @floatFromInt(bytes)) / 1024;
        return widgets.fmt(buf, .@"inspector-pagelist-size-kib", &.{
            .{ .name = "kib", .value = decimal(value, 1) },
        });
    }

    return widgets.fmt(buf, .@"inspector-pagelist-size-bytes", &.{
        .{ .name = "bytes", .value = .int(bytes) },
    });
}

fn percentage(numerator: usize, denominator: usize) f64 {
    if (denominator == 0) return 0;
    return 100 *
        @as(f64, @floatFromInt(numerator)) /
        @as(f64, @floatFromInt(denominator));
}

fn scrollbarInfo(pages: *PageList) void {
    const scrollbar = pages.scrollbar();

    // If we have a scrollbar, show it.
    if (scrollbar.total > 0) {
        var delta_row: isize = 0;
        scrollbarWidget(&scrollbar, &delta_row);
        if (delta_row != 0) {
            pages.scroll(.{ .delta_row = delta_row });
        }
    }

    if (!cimgui.c.ImGui_BeginTable(
        "scrollbar_info",
        3,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-scrollbar.total"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-scrollbar.total-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_Text("%d", scrollbar.total);

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-scrollbar.offset"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-scrollbar.offset-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_Text("%d", scrollbar.offset);

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-scrollbar.length"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(i18n.t(.@"inspector-pagelist-scrollbar.length-tooltip"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    cimgui.c.ImGui_Text("%d", scrollbar.len);
}

fn regionsTable(pages: *PageList) void {
    if (!cimgui.c.ImGui_BeginTable(
        "pagelist_regions",
        4,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-regions.region"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn("", cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-regions.top-left"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-regions.bottom-right"), cimgui.c.ImGuiTableColumnFlags_WidthStretch);
    cimgui.c.ImGui_TableHeadersRow();

    inline for (comptime std.meta.tags(terminal.point.Tag)) |tag| {
        regionRow(pages, tag);
    }
}

fn regionRow(pages: *const PageList, comptime tag: terminal.point.Tag) void {
    const tl_pin = pages.getTopLeft(tag);
    const br_pin = pages.getBottomRight(tag);

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_Text("%s", @tagName(tag).ptr);

    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    widgets.helpMarker(regionHelpText(tag));

    _ = cimgui.c.ImGui_TableSetColumnIndex(2);
    if (pages.pointFromPin(tag, tl_pin)) |pt| {
        const coord = pt.coord();
        cimgui.c.ImGui_Text("(%d, %d)", coord.x, coord.y);
    } else {
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-regions.top-left-none").ptr);
    }

    _ = cimgui.c.ImGui_TableSetColumnIndex(3);
    if (br_pin) |br| {
        if (pages.pointFromPin(tag, br)) |pt| {
            const coord = pt.coord();
            cimgui.c.ImGui_Text("(%d, %d)", coord.x, coord.y);
        } else {
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-regions.bottom-right-none").ptr);
        }
    } else {
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-regions.bottom-right-empty").ptr);
    }
}

fn regionHelpText(tag: terminal.point.Tag) [:0]const u8 {
    return switch (tag) {
        .active => i18n.t(.@"inspector-pagelist-regions.active-tooltip"),
        .viewport => i18n.t(.@"inspector-pagelist-regions.viewport-tooltip"),
        .screen => i18n.t(.@"inspector-pagelist-regions.screen-tooltip"),
        .history => i18n.t(.@"inspector-pagelist-regions.history-tooltip"),
    };
}

fn trackedPinsTable(pages: *const PageList) void {
    if (!cimgui.c.ImGui_BeginTable(
        "tracked_pins",
        5,
        cimgui.c.ImGuiTableFlags_Borders |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-tracked-pins.index"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-tracked-pins.pin"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-tracked-pins.context"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-tracked-pins.dirty"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-pagelist-tracked-pins.state"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableHeadersRow();

    const active_pin = pages.getTopLeft(.active);
    const viewport_pin = pages.getTopLeft(.viewport);

    for (pages.trackedPins(), 0..) |tracked, idx| {
        const pin = tracked.*;
        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_Text("%d", idx);

        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        if (pin.garbage) {
            cimgui.c.ImGui_TextColored(.{ .x = 1.0, .y = 0.5, .z = 0.3, .w = 1.0 }, "(%d, %d)", pin.x, pin.y);
        } else {
            cimgui.c.ImGui_Text("(%d, %d)", pin.x, pin.y);
        }

        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        if (pages.pointFromPin(.screen, pin)) |pt| {
            const coord = pt.coord();
            cimgui.c.ImGui_Text(
                "screen (%d, %d)",
                coord.x,
                coord.y,
            );
        } else {
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-tracked-pins.screen-out-of-range").ptr);
        }

        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        if (pin.node.pageIfResident()) |page| {
            const dirty = page.dirty or
                page.getRowAndCell(pin.x, pin.y).row.dirty;
            if (dirty) {
                cimgui.c.ImGui_TextColored(.{ .x = 1.0, .y = 0.4, .z = 0.4, .w = 1.0 }, "%s", i18n.t(.@"inspector-pagelist-tracked-pins.is-dirty").ptr);
            } else {
                cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-tracked-pins.is-clean").ptr);
            }
        } else {
            // Dirty state lives in the discarded mapping. Keep inspector
            // traversal metadata-only rather than restoring this page.
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-tracked-pins.is-compressed").ptr);
        }

        _ = cimgui.c.ImGui_TableSetColumnIndex(4);
        if (pin.eql(active_pin)) {
            cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.9, .z = 0.4, .w = 1.0 }, "%s", i18n.t(.@"inspector-pagelist-tracked-pins.active-top").ptr);
        } else if (pin.eql(viewport_pin)) {
            cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.8, .z = 1.0, .w = 1.0 }, "%s", i18n.t(.@"inspector-pagelist-tracked-pins.viewport-top").ptr);
        } else if (pin.garbage) {
            cimgui.c.ImGui_TextColored(.{ .x = 1.0, .y = 0.5, .z = 0.3, .w = 1.0 }, "%s", i18n.t(.@"inspector-pagelist-tracked-pins.garbage").ptr);
        } else if (tracked == pages.viewport_pin) {
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-tracked-pins.viewport-pin"));
        } else {
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-tracked-pins.tracked").ptr);
        }
    }
}

fn scrollbarWidget(
    scrollbar: *const PageList.Scrollbar,
    delta_row: *isize,
) void {
    delta_row.* = 0;

    const avail_width = cimgui.c.ImGui_GetContentRegionAvail().x;
    const bar_height: f32 = cimgui.c.ImGui_GetFrameHeight();
    const cursor_pos = cimgui.c.ImGui_GetCursorScreenPos();

    const total_f: f32 = @floatFromInt(scrollbar.total);
    const offset_f: f32 = @floatFromInt(scrollbar.offset);
    const len_f: f32 = @floatFromInt(scrollbar.len);

    const grab_start = (offset_f / total_f) * avail_width;
    const grab_width = @max((len_f / total_f) * avail_width, 4.0);

    const draw_list = cimgui.c.ImGui_GetWindowDrawList();
    const bg_color = cimgui.c.ImGui_GetColorU32(cimgui.c.ImGuiCol_ScrollbarBg);
    const grab_color = cimgui.c.ImGui_GetColorU32(cimgui.c.ImGuiCol_ScrollbarGrab);

    const bg_min: cimgui.c.ImVec2 = cursor_pos;
    const bg_max: cimgui.c.ImVec2 = .{ .x = cursor_pos.x + avail_width, .y = cursor_pos.y + bar_height };
    cimgui.c.ImDrawList_AddRectFilledEx(
        draw_list,
        bg_min,
        bg_max,
        bg_color,
        0,
        0,
    );

    const grab_min: cimgui.c.ImVec2 = .{
        .x = cursor_pos.x + grab_start,
        .y = cursor_pos.y,
    };
    const grab_max: cimgui.c.ImVec2 = .{
        .x = cursor_pos.x + grab_start + grab_width,
        .y = cursor_pos.y + bar_height,
    };
    cimgui.c.ImDrawList_AddRectFilledEx(
        draw_list,
        grab_min,
        grab_max,
        grab_color,
        0,
        0,
    );
    _ = cimgui.c.ImGui_InvisibleButton(
        "scrollbar_drag",
        .{ .x = avail_width, .y = bar_height },
        0,
    );
    if (cimgui.c.ImGui_IsItemActive()) {
        const drag_delta = cimgui.c.ImGui_GetMouseDragDelta(
            cimgui.c.ImGuiMouseButton_Left,
            0.0,
        );
        if (drag_delta.x != 0) {
            const row_delta = (drag_delta.x / avail_width) * total_f;
            delta_row.* = @intFromFloat(row_delta);
            cimgui.c.ImGui_ResetMouseDragDelta();
        }
    }

    if (cimgui.c.ImGui_IsItemHovered(cimgui.c.ImGuiHoveredFlags_DelayShort)) {
        cimgui.c.ImGui_SetTooltip(
            "offset=%d len=%d total=%d",
            scrollbar.offset,
            scrollbar.len,
            scrollbar.total,
        );
    }
}

/// Grid inspector widget for choosing and inspecting a specific cell.
pub const CellChooser = struct {
    lookup_region: terminal.point.Tag,
    lookup_coord: terminal.point.Coordinate,
    cell_info: CellInfo,

    pub const empty: CellChooser = .{
        .lookup_region = .viewport,
        .lookup_coord = .{ .x = 0, .y = 0 },
        .cell_info = .empty,
    };

    pub fn draw(
        self: *CellChooser,
        pages: *const PageList,
    ) void {
        cimgui.c.ImGui_TextWrapped("%s", i18n.t(.@"inspector-pagelist-cell-chooser-intro").ptr);

        cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-pagelist-cell-chooser"));

        const region_max = maxCoord(pages, self.lookup_region);
        if (region_max) |coord| {
            self.lookup_coord.x = @min(self.lookup_coord.x, coord.x);
            self.lookup_coord.y = @min(self.lookup_coord.y, coord.y);
        } else {
            self.lookup_coord = .{ .x = 0, .y = 0 };
        }

        {
            const disabled = region_max == null;
            cimgui.c.ImGui_BeginDisabled(disabled);
            defer cimgui.c.ImGui_EndDisabled();

            const preview = @tagName(self.lookup_region);
            const combo_width = comptime blk: {
                var max_len: usize = 0;
                for (std.meta.tags(terminal.point.Tag)) |tag| {
                    max_len = @max(max_len, @tagName(tag).len);
                }
                break :blk max_len + 4;
            };
            const xs: [combo_width]u8 = @splat('X');
            cimgui.c.ImGui_SetNextItemWidth(cimgui.c.ImGui_CalcTextSize(&xs).x);
            if (cimgui.c.ImGui_BeginCombo(
                "##grid_region",
                preview.ptr,
                cimgui.c.ImGuiComboFlags_HeightSmall,
            )) {
                inline for (comptime std.meta.tags(terminal.point.Tag)) |tag| {
                    const selected = tag == self.lookup_region;
                    if (cimgui.c.ImGui_SelectableEx(
                        @tagName(tag).ptr,
                        selected,
                        cimgui.c.ImGuiSelectableFlags_None,
                        .{ .x = 0, .y = 0 },
                    )) {
                        self.lookup_region = tag;
                    }
                    if (selected) cimgui.c.ImGui_SetItemDefaultFocus();
                }
                cimgui.c.ImGui_EndCombo();
            }

            cimgui.c.ImGui_SameLine();

            const width = cimgui.c.ImGui_CalcTextSize("00000").x;
            var x_value: terminal.size.CellCountInt = self.lookup_coord.x;
            var y_value: u32 = self.lookup_coord.y;
            var changed = false;

            cimgui.c.ImGui_AlignTextToFramePadding();
            cimgui.c.ImGui_Text("x:");
            cimgui.c.ImGui_SameLine();
            cimgui.c.ImGui_SetNextItemWidth(width);
            if (cimgui.c.ImGui_InputScalar(
                "##grid_x",
                cimgui.c.ImGuiDataType_U16,
                &x_value,
            )) changed = true;

            cimgui.c.ImGui_SameLine();
            cimgui.c.ImGui_AlignTextToFramePadding();
            cimgui.c.ImGui_Text("y:");
            cimgui.c.ImGui_SameLine();
            cimgui.c.ImGui_SetNextItemWidth(width);
            if (cimgui.c.ImGui_InputScalar(
                "##grid_y",
                cimgui.c.ImGuiDataType_U32,
                &y_value,
            )) changed = true;

            cimgui.c.ImGui_SameLine();
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-chooser.tooltip"));

            if (changed) {
                if (region_max) |coord| {
                    self.lookup_coord.x = @min(x_value, coord.x);
                    self.lookup_coord.y = @min(y_value, coord.y);
                }
            }
        }

        if (region_max) |coord| {
            var range_buf: widgets.Buf = undefined;
            cimgui.c.ImGui_TextDisabled("%s", widgets.fmt(&range_buf, .@"inspector-pagelist-cell-chooser-range", &.{
                .{ .name = "x", .value = .int(coord.x) },
                .{ .name = "y", .value = .int(coord.y) },
            }).ptr);
        } else {
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-chooser.no-rows").ptr);
            return;
        }

        const pt = switch (self.lookup_region) {
            .active => terminal.Point{ .active = self.lookup_coord },
            .viewport => terminal.Point{ .viewport = self.lookup_coord },
            .screen => terminal.Point{ .screen = self.lookup_coord },
            .history => terminal.Point{ .history = self.lookup_coord },
        };

        const pin = pages.pin(pt) orelse {
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-chooser.out-of-range").ptr);
            return;
        };

        // Cell pointers must come from the same page whose auxiliary tables
        // we inspect. For compressed nodes this is an independent preserved
        // page, leaving the PageList node compressed across inspector frames.
        var preserved = pin.node.pagePreservingState(
            std.heap.page_allocator,
        ) catch {
            cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-chooser.copy-failed").ptr);
            return;
        };
        defer preserved.deinit();

        const page = preserved.page();
        const rac = page.getRowAndCell(pin.x, pin.y);
        const cell: InspectedCell = .{
            .row = rac.row,
            .cell = rac.cell,
            .row_idx = pin.y,
            .col_idx = pin.x,
        };

        self.cell_info.draw(cell, pt, page);

        if (cell.cell.style_id != stylepkg.default_id) {
            cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-pagelist-cell-chooser.style"));
            const style = page.styles.get(
                page.memory,
                cell.cell.style_id,
            ).*;
            widgets.style.table(style, null);
        }

        if (cell.cell.hyperlink) {
            cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-pagelist-cell-chooser.hyperlink"));
            hyperlinkTable(cell, page);
        }

        if (cell.cell.hasGrapheme()) {
            cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-pagelist-cell-chooser.grapheme"));
            graphemeTable(cell, page);
        }
    }
};

fn maxCoord(
    pages: *const PageList,
    tag: terminal.point.Tag,
) ?terminal.point.Coordinate {
    const br_pin = pages.getBottomRight(tag) orelse return null;
    const br_point = pages.pointFromPin(tag, br_pin) orelse return null;
    return br_point.coord();
}

fn hyperlinkTable(cell: InspectedCell, page: *const terminal.Page) void {
    if (!cimgui.c.ImGui_BeginTable(
        "cell_hyperlink",
        2,
        cimgui.c.ImGuiTableFlags_None,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    const link_id = page.lookupHyperlink(cell.cell) orelse {
        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-hyperlink.status"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-hyperlink.missing").ptr);
        return;
    };

    const entry = page.hyperlink_set.get(page.memory, link_id);

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-hyperlink.id"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    switch (entry.id) {
        .implicit => |value| cimgui.c.ImGui_Text("implicit %d", value),
        .explicit => |slice| {
            const id = slice.slice(page.memory);
            if (id.len == 0) {
                cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-hyperlink.id-empty").ptr);
            } else {
                cimgui.c.ImGui_Text("%.*s", id.len, id.ptr);
            }
        },
    }

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-hyperlink.uri"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    const uri = entry.uri.slice(page.memory);
    if (uri.len == 0) {
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-hyperlink.uri-empty").ptr);
    } else {
        cimgui.c.ImGui_Text("%.*s", uri.len, uri.ptr);
    }

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-hyperlink.ref-count"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    const refs = page.hyperlink_set.refCount(page.memory, link_id);
    cimgui.c.ImGui_Text("%d", refs);
}

fn graphemeTable(cell: InspectedCell, page: *const terminal.Page) void {
    if (!cimgui.c.ImGui_BeginTable(
        "cell_grapheme",
        2,
        cimgui.c.ImGuiTableFlags_None,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    const cps = page.lookupGrapheme(cell.cell) orelse {
        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-grapheme.status"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-grapheme.missing").ptr);
        return;
    };

    cimgui.c.ImGui_TableNextRow();
    _ = cimgui.c.ImGui_TableSetColumnIndex(0);
    cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-grapheme.extra-codepoints"));
    _ = cimgui.c.ImGui_TableSetColumnIndex(1);
    if (cps.len == 0) {
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-grapheme.none").ptr);
        return;
    }

    var buf: [96]u8 = undefined;
    if (cimgui.c.ImGui_BeginListBox("##grapheme_list", .{ .x = 0, .y = 0 })) {
        defer cimgui.c.ImGui_EndListBox();
        for (cps) |cp| {
            const label = std.mem.printSentinel(&buf, "U+{X}", .{cp}, 0) catch "U+?";
            _ = cimgui.c.ImGui_SelectableEx(
                label.ptr,
                false,
                cimgui.c.ImGuiSelectableFlags_None,
                .{ .x = 0, .y = 0 },
            );
        }
    }
}

/// Cell inspector widget.
pub const CellInfo = struct {
    pub const empty: CellInfo = .{};

    pub fn draw(
        _: *const CellInfo,
        cell: InspectedCell,
        point: terminal.Point,
        page: *const terminal.Page,
    ) void {
        if (!cimgui.c.ImGui_BeginTable(
            "cell_info",
            3,
            cimgui.c.ImGuiTableFlags_BordersInnerV |
                cimgui.c.ImGuiTableFlags_RowBg |
                cimgui.c.ImGuiTableFlags_SizingFixedFit,
        )) return;
        defer cimgui.c.ImGui_EndTable();

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.grid-position"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.grid-position-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            const coord = point.coord();
            cimgui.c.ImGui_Text("(%d, %d)", coord.x, coord.y);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.page-location"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.page-location-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            cimgui.c.ImGui_Text("row=%d col=%d", cell.row_idx, cell.col_idx);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.content"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.content-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            cimgui.c.ImGui_Text("%s", @tagName(cell.cell.content_tag).ptr);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.codepoint"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.codepoint-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            const cp = cell.cell.codepoint();
            if (cp == 0) {
                cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-info.codepoint-empty").ptr);
            } else {
                cimgui.c.ImGui_Text("U+%04X", @as(u32, cp));
            }
        }

        if (cell.cell.hasGrapheme()) {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.grapheme"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.grapheme-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            if (cimgui.c.ImGui_BeginListBox("##cell_grapheme", .{ .x = 0, .y = 0 })) {
                defer cimgui.c.ImGui_EndListBox();
                if (page.lookupGrapheme(cell.cell)) |cps| {
                    var buf: [96]u8 = undefined;
                    for (cps) |cp| {
                        const label = std.mem.printSentinel(&buf, "U+{X}", .{cp}, 0) catch "U+?";
                        _ = cimgui.c.ImGui_SelectableEx(
                            label.ptr,
                            false,
                            cimgui.c.ImGuiSelectableFlags_None,
                            .{ .x = 0, .y = 0 },
                        );
                    }
                } else {
                    var label_buf: widgets.Buf = undefined;
                    _ = cimgui.c.ImGui_SelectableEx(
                        widgets.label(&label_buf, .@"inspector-pagelist-cell-info.grapheme-missing"),
                        false,
                        cimgui.c.ImGuiSelectableFlags_None,
                        .{ .x = 0, .y = 0 },
                    );
                }
            }
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.width"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.width-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            cimgui.c.ImGui_Text("%s", @tagName(cell.cell.wide).ptr);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.row-flags"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.row-flags-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            const row = cell.row;
            if (row.wrap or row.wrap_continuation or row.grapheme or row.styled or row.hyperlink) {
                if (row.wrap) {
                    cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.8, .z = 1.0, .w = 1.0 }, "wrap");
                    cimgui.c.ImGui_SameLine();
                }
                if (row.wrap_continuation) {
                    cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.8, .z = 1.0, .w = 1.0 }, "cont");
                    cimgui.c.ImGui_SameLine();
                }
                if (row.grapheme) {
                    cimgui.c.ImGui_TextColored(.{ .x = 0.9, .y = 0.7, .z = 0.3, .w = 1.0 }, "grapheme");
                    cimgui.c.ImGui_SameLine();
                }
                if (row.styled) {
                    cimgui.c.ImGui_TextColored(.{ .x = 0.7, .y = 0.9, .z = 0.5, .w = 1.0 }, "styled");
                    cimgui.c.ImGui_SameLine();
                }
                if (row.hyperlink) {
                    cimgui.c.ImGui_TextColored(.{ .x = 0.8, .y = 0.6, .z = 1.0, .w = 1.0 }, "link");
                    cimgui.c.ImGui_SameLine();
                }
            } else {
                cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-info.row-flags-none").ptr);
            }
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.style-id"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.style-id-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            cimgui.c.ImGui_Text("%d", cell.cell.style_id);
        }

        {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.style"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.style-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);
            if (cell.cell.style_id == stylepkg.default_id) {
                cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-info.style-default").ptr);
            } else {
                cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-pagelist-cell-info.style-see-below").ptr);
            }
        }

        if (cell.cell.hyperlink) {
            cimgui.c.ImGui_TableNextRow();
            _ = cimgui.c.ImGui_TableSetColumnIndex(0);
            cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-pagelist-cell-info.hyperlink"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(1);
            widgets.helpMarker(i18n.t(.@"inspector-pagelist-cell-info.hyperlink-tooltip"));
            _ = cimgui.c.ImGui_TableSetColumnIndex(2);

            const link_id = page.lookupHyperlink(cell.cell) orelse 0;
            cimgui.c.ImGui_Text("id=%d", link_id);
        }
    }
};
