const std = @import("std");
const cimgui = @import("dcimgui");
const terminal = @import("../../terminal/main.zig");
const units = @import("../units.zig");
const widgets = @import("../widgets.zig");
const i18n = widgets.i18n;

const PageList = terminal.PageList;
const Page = terminal.Page;

pub fn inspector(page: *const terminal.Page) void {
    cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-page-managed-memory"));
    managedMemory(page);

    cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-page-styles"));
    stylesList(page);

    cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-page-hyperlinks"));
    hyperlinksList(page);

    cimgui.c.ImGui_SeparatorText(i18n.t(.@"inspector-page-rows"));
    rowsTable(page);
}

/// Draw a tree node header with metadata about this page. Returns if
/// the tree node is open or not. If it is open you must close it with
/// TreePop.
pub fn treeNode(state: struct {
    /// Page dimensions available without reading its backing memory.
    cols: terminal.size.CellCountInt,
    rows: terminal.size.CellCountInt,
    /// The index of the page in a page list, used for headers.
    index: usize,
    /// The range of rows this page covers, inclusive.
    row_range: [2]usize,
    /// Whether this page is the active or viewport node.
    active: bool,
    viewport: bool,
    /// Whether the page backing memory is currently compressed.
    compressed: bool,
    /// Dirty state is unavailable without restoring a compressed page.
    dirty: ?bool,
}) bool {
    // Setup our node.
    var buf: widgets.Buf = undefined;
    const open = open: {
        // The page's index, rather than the translated text, is the tree
        // node's identity.
        const label = widgets.labelFmt(&buf, .@"inspector-page-tree-node", &.{
            .{ .name = "index", .value = .int(state.index) },
        }, "Page {d}", .{state.index});

        const flags = cimgui.c.ImGuiTreeNodeFlags_AllowOverlap |
            cimgui.c.ImGuiTreeNodeFlags_SpanFullWidth |
            cimgui.c.ImGuiTreeNodeFlags_FramePadding;
        break :open cimgui.c.ImGui_TreeNodeEx(label.ptr, flags);
    };

    // Move our cursor into the tree header so we can add extra info.
    const header_min = cimgui.c.ImGui_GetItemRectMin();
    const header_max = cimgui.c.ImGui_GetItemRectMax();
    const header_height = header_max.y - header_min.y;
    const text_line = cimgui.c.ImGui_GetTextLineHeight();
    const y_center = header_min.y + (header_height - text_line) * 0.5;
    cimgui.c.ImGui_SetCursorScreenPos(.{ .x = header_min.x + 170, .y = y_center });

    // Metadata
    cimgui.c.ImGui_TextDisabled("%s", widgets.fmt(&buf, .@"inspector-page-tree-node.size", &.{
        .{ .name = "cols", .value = .int(state.cols) },
        .{ .name = "rows", .value = .int(state.rows) },
    }).ptr);
    cimgui.c.ImGui_SameLine();
    cimgui.c.ImGui_TextUnformatted(widgets.fmt(&buf, .@"inspector-page-tree-node.row-range", &.{
        .{ .name = "start", .value = .int(state.row_range[0]) },
        .{ .name = "end", .value = .int(state.row_range[1]) },
    }));

    // Labels
    if (state.active) {
        cimgui.c.ImGui_SameLine();
        cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.9, .z = 0.4, .w = 1.0 }, "%s", i18n.t(.@"inspector-page-tree-node.active").ptr);
    }
    if (state.viewport) {
        cimgui.c.ImGui_SameLine();
        cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.8, .z = 1.0, .w = 1.0 }, "%s", i18n.t(.@"inspector-page-tree-node.viewport").ptr);
    }
    if (state.compressed) {
        cimgui.c.ImGui_SameLine();
        cimgui.c.ImGui_TextColored(.{ .x = 0.8, .y = 0.6, .z = 1.0, .w = 1.0 }, "%s", i18n.t(.@"inspector-page-tree-node.compressed").ptr);
    }
    if (state.dirty orelse false) {
        cimgui.c.ImGui_SameLine();
        cimgui.c.ImGui_TextColored(.{ .x = 1.0, .y = 0.4, .z = 0.4, .w = 1.0 }, "%s", i18n.t(.@"inspector-page-tree-node.dirty").ptr);
    }

    return open;
}

pub fn managedMemory(page: *const Page) void {
    if (cimgui.c.ImGui_BeginTable(
        "##overview",
        3,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) {
        defer cimgui.c.ImGui_EndTable();

        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.memory-size"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.memory-size-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        var buf: widgets.Buf = undefined;
        cimgui.c.ImGui_TextUnformatted(widgets.fmt(&buf, .@"inspector-page-managed-memory.memory-size-value", &.{
            .{ .name = "kib", .value = .int(units.toKibiBytes(page.memory.len)) },
        }));
    }

    if (cimgui.c.ImGui_BeginTable(
        "##managed",
        4,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) {
        defer cimgui.c.ImGui_EndTable();

        cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-managed-memory.resource"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
        cimgui.c.ImGui_TableSetupColumn("", cimgui.c.ImGuiTableColumnFlags_WidthFixed);
        cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-managed-memory.used"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
        cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-managed-memory.capacity"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
        cimgui.c.ImGui_TableHeadersRow();

        const size = page.size;
        const cap = page.capacity;
        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.columns"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.columns-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", size.cols);
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", cap.cols);

        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.rows"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.rows-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", size.rows);
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", cap.rows);

        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.styles"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.styles-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", page.styles.count());
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", page.styles.layout.cap);

        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.graphemes"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.graphemes-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", page.graphemeCount());
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", page.graphemeCapacity());

        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.strings"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.strings-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", page.string_alloc.usedBytes(page.memory));
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", page.string_alloc.capacityBytes());

        const hyperlink_map = page.hyperlink_map.map(page.memory);
        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.hyperlink-map"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.hyperlink-map-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", hyperlink_map.count());
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", hyperlink_map.capacity());

        cimgui.c.ImGui_TableNextRow();
        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_TextUnformatted(i18n.t(.@"inspector-page-managed-memory.hyperlink-ids"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        widgets.helpMarker(i18n.t(.@"inspector-page-managed-memory.hyperlink-ids-tooltip"));
        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        cimgui.c.ImGui_Text("%d", page.hyperlink_set.count());
        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        cimgui.c.ImGui_Text("%d", page.hyperlink_set.layout.cap);
    }
}

fn rowsTable(page: *const terminal.Page) void {
    const visible_rows: usize = @min(page.size.rows, 12);
    const row_height: f32 = cimgui.c.ImGui_GetTextLineHeightWithSpacing();
    const child_height: f32 = row_height * (@as(f32, @floatFromInt(visible_rows)) + 2.0);

    // Child window so scrolling is separate.
    // This defer first is not a bug, EndChild always needs to be called.
    defer cimgui.c.ImGui_EndChild();
    if (!cimgui.c.ImGui_BeginChild(
        "##page_rows",
        .{ .x = 0.0, .y = child_height },
        cimgui.c.ImGuiChildFlags_Borders,
        cimgui.c.ImGuiWindowFlags_None,
    )) return;

    if (!cimgui.c.ImGui_BeginTable(
        "##page_rows_table",
        10,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableSetupScrollFreeze(0, 1);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.row"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.text"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.dirty"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.wrap"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.continuation"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.styled"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.grapheme"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.link"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.prompt"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-rows.kitty"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableHeadersRow();

    const rows = page.rows.ptr(page.memory)[0..page.size.rows];
    for (rows, 0..) |*row, row_index| {
        var text_cells: usize = 0;
        const cells = page.getCells(row);
        for (cells) |cell| {
            if (cell.hasText()) {
                text_cells += 1;
            }
        }

        cimgui.c.ImGui_TableNextRow();

        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_Text("%d", row_index);

        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        if (text_cells == 0) {
            cimgui.c.ImGui_TextDisabled("0");
        } else {
            cimgui.c.ImGui_Text("%d", text_cells);
        }

        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        flagCell(row.dirty);

        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        flagCell(row.wrap);

        _ = cimgui.c.ImGui_TableSetColumnIndex(4);
        flagCell(row.wrap_continuation);

        _ = cimgui.c.ImGui_TableSetColumnIndex(5);
        flagCell(row.styled);

        _ = cimgui.c.ImGui_TableSetColumnIndex(6);
        flagCell(row.grapheme);

        _ = cimgui.c.ImGui_TableSetColumnIndex(7);
        flagCell(row.hyperlink);

        _ = cimgui.c.ImGui_TableSetColumnIndex(8);
        cimgui.c.ImGui_Text("%s", @tagName(row.semantic_prompt).ptr);

        _ = cimgui.c.ImGui_TableSetColumnIndex(9);
        flagCell(row.kitty_virtual_placeholder);
    }
}

fn stylesList(page: *const Page) void {
    const items = page.styles.items.ptr(page.memory)[0..page.styles.layout.cap];

    var count: usize = 0;
    for (items, 0..) |item, index| {
        if (index == 0) continue;
        if (item.meta.ref == 0) continue;
        count += 1;
    }

    if (count == 0) {
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-page-styles.none").ptr);
        return;
    }

    const visible_rows: usize = @min(count, 8);
    const row_height: f32 = cimgui.c.ImGui_GetTextLineHeightWithSpacing();
    const child_height: f32 = row_height * (@as(f32, @floatFromInt(visible_rows)) + 2.0);

    defer cimgui.c.ImGui_EndChild();
    if (!cimgui.c.ImGui_BeginChild(
        "##page_styles",
        .{ .x = 0.0, .y = child_height },
        cimgui.c.ImGuiChildFlags_Borders,
        cimgui.c.ImGuiWindowFlags_None,
    )) return;

    if (!cimgui.c.ImGui_BeginTable(
        "##page_styles_table",
        3,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableSetupScrollFreeze(0, 1);
    var buf: widgets.Buf = undefined;
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-styles.id"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-styles.refs"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-styles.style"), cimgui.c.ImGuiTableColumnFlags_WidthStretch);
    cimgui.c.ImGui_TableHeadersRow();

    for (items, 0..) |item, index| {
        if (index == 0) continue;
        if (item.meta.ref == 0) continue;

        cimgui.c.ImGui_TableNextRow();
        cimgui.c.ImGui_PushIDInt(@intCast(index));
        defer cimgui.c.ImGui_PopID();

        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_Text("%d", index);

        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        cimgui.c.ImGui_Text("%d", item.meta.ref);

        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        if (cimgui.c.ImGui_TreeNodeEx(
            widgets.label(&buf, .@"inspector-page-style-details"),
            cimgui.c.ImGuiTreeNodeFlags_None,
        )) {
            defer cimgui.c.ImGui_TreePop();
            widgets.style.table(item.value, null);
        }
    }
}

fn hyperlinksList(page: *const Page) void {
    const items = page.hyperlink_set.items.ptr(page.memory)[0..page.hyperlink_set.layout.cap];

    var count: usize = 0;
    for (items, 0..) |item, index| {
        if (index == 0) continue;
        if (item.meta.ref == 0) continue;
        count += 1;
    }

    if (count == 0) {
        cimgui.c.ImGui_TextDisabled("%s", i18n.t(.@"inspector-page-hyperlinks.none").ptr);
        return;
    }

    const visible_rows: usize = @min(count, 8);
    const row_height: f32 = cimgui.c.ImGui_GetTextLineHeightWithSpacing();
    const child_height: f32 = row_height * (@as(f32, @floatFromInt(visible_rows)) + 2.0);

    defer cimgui.c.ImGui_EndChild();
    if (!cimgui.c.ImGui_BeginChild(
        "##page_hyperlinks",
        .{ .x = 0.0, .y = child_height },
        cimgui.c.ImGuiChildFlags_Borders,
        cimgui.c.ImGuiWindowFlags_None,
    )) return;

    if (!cimgui.c.ImGui_BeginTable(
        "##page_hyperlinks_table",
        4,
        cimgui.c.ImGuiTableFlags_BordersInnerV |
            cimgui.c.ImGuiTableFlags_RowBg |
            cimgui.c.ImGuiTableFlags_SizingFixedFit,
    )) return;
    defer cimgui.c.ImGui_EndTable();

    cimgui.c.ImGui_TableSetupScrollFreeze(0, 1);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-hyperlinks.id"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-hyperlinks.refs"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-hyperlinks.explicit-id"), cimgui.c.ImGuiTableColumnFlags_WidthFixed);
    cimgui.c.ImGui_TableSetupColumn(i18n.t(.@"inspector-page-hyperlinks.uri"), cimgui.c.ImGuiTableColumnFlags_WidthStretch);
    cimgui.c.ImGui_TableHeadersRow();

    for (items, 0..) |item, index| {
        if (index == 0) continue;
        if (item.meta.ref == 0) continue;

        cimgui.c.ImGui_TableNextRow();

        _ = cimgui.c.ImGui_TableSetColumnIndex(0);
        cimgui.c.ImGui_Text("%d", index);

        _ = cimgui.c.ImGui_TableSetColumnIndex(1);
        cimgui.c.ImGui_Text("%d", item.meta.ref);

        _ = cimgui.c.ImGui_TableSetColumnIndex(2);
        switch (item.value.id) {
            .explicit => |slice| {
                const explicit_id = slice.slice(page.memory);
                cimgui.c.ImGui_Text("%.*s", explicit_id.len, explicit_id.ptr);
            },
            .implicit => cimgui.c.ImGui_TextDisabled("-"),
        }

        _ = cimgui.c.ImGui_TableSetColumnIndex(3);
        const uri = item.value.uri.slice(page.memory);
        cimgui.c.ImGui_Text("%.*s", uri.len, uri.ptr);
    }
}

fn flagCell(value: bool) void {
    if (value) {
        cimgui.c.ImGui_TextColored(.{ .x = 0.4, .y = 0.9, .z = 0.4, .w = 1.0 }, "%s", i18n.t(.@"inspector-page-rows.flag-set").ptr);
    } else {
        cimgui.c.ImGui_TextDisabled("-");
    }
}
