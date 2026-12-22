const std = @import("std");
const assert = @import("../quirks.zig").inlineAssert;
const Allocator = std.mem.Allocator;
const Action = @import("Binding.zig").Action;
const i18n = @import("../os/i18n.zig");

/// A command is a named binding action that can be executed from
/// something like a command palette.
///
/// A command must be associated with a binding; all commands can be
/// mapped to traditional `keybind` configurations. This restriction
/// makes it so that there is nothing special about commands and likewise
/// it makes it trivial and consistent to define custom commands.
///
/// For apprt implementers: a command palette doesn't have to make use
/// of all the fields here. We try to provide as much information as
/// possible to make it easier to implement a command palette in the way
/// that makes the most sense for the application.
pub const Command = struct {
    action: Action,
    title: [:0]const u8,
    description: [:0]const u8 = "",

    /// ghostty_command_s
    pub const C = extern struct {
        action_key: [*:0]const u8,
        action: [*:0]const u8,
        title: [*:0]const u8,
        description: [*:0]const u8,
    };

    pub fn clone(self: *const Command, alloc: Allocator) Allocator.Error!Command {
        return .{
            .action = try self.action.clone(alloc),
            .title = try alloc.dupeSentinel(u8, self.title, 0),
            .description = try alloc.dupeSentinel(u8, self.description, 0),
        };
    }

    pub fn equal(self: Command, other: Command) bool {
        if (self.action.hash() != other.action.hash()) return false;
        if (!std.mem.eql(u8, self.title, other.title)) return false;
        if (!std.mem.eql(u8, self.description, other.description)) return false;
        return true;
    }

    /// Convert this command to a C struct at comptime.
    pub fn comptimeCval(self: Command) C {
        assert(@inComptime());

        return .{
            .action_key = @tagName(self.action),
            .action = std.fmt.comptimePrint("{f}", .{self.action}),
            .title = self.title,
            .description = self.description,
        };
    }

    /// Convert this command to a C struct at runtime.
    ///
    /// This shares memory with the original command.
    ///
    /// The action string is allocated using the provided allocator. You can
    /// free the slice directly if you need to but we recommend an arena
    /// for this.
    pub fn cval(self: Command, alloc: Allocator) Allocator.Error!C {
        var buf: std.Io.Writer.Allocating = .init(alloc);
        defer buf.deinit();
        self.action.format(&buf.writer) catch return error.OutOfMemory;
        const action = try buf.toOwnedSliceSentinel(0);

        return .{
            .action_key = @tagName(self.action),
            .action = action.ptr,
            .title = self.title,
            .description = self.description,
        };
    }

    /// This command with its title and description in the user's
    /// language. `ids` is the default command's entry in `default_ids`.
    pub fn translated(self: Command, ids: Ids) Command {
        return .{
            .action = self.action,
            .title = i18n.t(ids.title),
            .description = i18n.t(ids.description),
        };
    }

    /// The messages a default command's title and description come from.
    pub const Ids = struct {
        title: i18n.Id,
        description: i18n.Id,
    };

    /// Implements a comparison function for std.mem.sortUnstable
    /// and similar functions. The sorting is defined by Ghostty
    /// to be what we prefer. If a caller wants some other sorting,
    /// they should do it themselves.
    pub fn lessThan(_: void, lhs: Command, rhs: Command) bool {
        return std.ascii.orderIgnoreCase(lhs.title, rhs.title) == .lt;
    }
};

/// A default command, and the messages its title and description come from.
const Entry = struct {
    command: Command,
    ids: Command.Ids,
};

/// A default command for `action`, titled and described by the message `id`
/// and its `.description` attribute in the source catalog.
fn entry(action: Action, comptime id: i18n.Id) Entry {
    const description = @field(i18n.Id, @tagName(id) ++ ".description");
    return .{
        .command = .{
            .action = action,
            .title = i18n.sourceText(id),
            .description = i18n.sourceText(description),
        },
        .ids = .{ .title = id, .description = description },
    };
}

/// Every default command, sorted by its English title.
const default_entries: []const Entry = defaults: {
    @setEvalBranchQuota(100_000);

    var count: usize = 0;
    for (@typeInfo(Action.Key).@"enum".field_names) |field| {
        const action = @field(Action.Key, field);
        count += actionCommands(action).len;
    }

    var result: [count]Entry = undefined;
    var i: usize = 0;
    for (@typeInfo(Action.Key).@"enum".field_names) |field| {
        const action = @field(Action.Key, field);
        const commands = actionCommands(action);
        for (commands) |cmd| {
            result[i] = cmd;
            i += 1;
        }
    }

    std.mem.sortUnstable(Entry, &result, {}, struct {
        fn lessThan(_: void, lhs: Entry, rhs: Entry) bool {
            return Command.lessThan({}, lhs.command, rhs.command);
        }
    }.lessThan);

    assert(i == count);
    const final = result;
    break :defaults &final;
};

pub const defaults: []const Command = defaults: {
    var result: [default_entries.len]Command = undefined;
    for (default_entries, &result) |e, *cmd| cmd.* = e.command;
    const final = result;
    break :defaults &final;
};

/// The messages each of `defaults` comes from, in the same order.
pub const default_ids: []const Command.Ids = ids: {
    var result: [default_entries.len]Command.Ids = undefined;
    for (default_entries, &result) |e, *ids| ids.* = e.ids;
    const final = result;
    break :ids &final;
};

/// The messages of the default command whose action is exactly `action`,
/// parameter included, or null if no default command has that action.
pub fn idsFor(action: Action) ?Command.Ids {
    for (defaults, default_ids) |cmd, ids| {
        if (cmd.action.equal(action)) return ids;
    }
    return null;
}

/// Defaults in C-compatible form.
pub const defaultsC: []const Command.C = defaults: {
    @setEvalBranchQuota(100_000);
    var result: [defaults.len]Command.C = undefined;
    for (defaults, 0..) |cmd, i| result[i] = cmd.comptimeCval();
    const final = result;
    break :defaults &final;
};

/// Returns the set of commands associated with this action key by
/// default. Not all actions should have commands. As a general guideline,
/// an action should have a command only if it is useful and reasonable
/// to appear in a command palette.
fn actionCommands(action: Action.Key) []const Entry {
    // This is implemented as a function and switch rather than a
    // flat comptime const because we want to ensure we get a compiler
    // error when a new binding is added so that the contributor has
    // to consider whether that new binding should have commands or not.
    const result: []const Entry = switch (action) {
        // Note: the use of `comptime` prefix on the return values
        // ensures that the data returned is all in the binary and
        // and not pointing to the stack.

        .reset => comptime &.{entry(.reset, .@"command-reset")},

        .copy_to_clipboard => comptime &.{
            entry(.{ .copy_to_clipboard = .mixed }, .@"command-copy-to-clipboard-mixed"),
            entry(.{ .copy_to_clipboard = .plain }, .@"command-copy-to-clipboard-plain"),
            entry(.{ .copy_to_clipboard = .vt }, .@"command-copy-to-clipboard-vt"),
            entry(.{ .copy_to_clipboard = .html }, .@"command-copy-to-clipboard-html"),
        },

        .copy_url_to_clipboard => comptime &.{entry(.copy_url_to_clipboard, .@"command-copy-url-to-clipboard")},

        .copy_title_to_clipboard => comptime &.{entry(.copy_title_to_clipboard, .@"command-copy-title-to-clipboard")},

        .paste_from_clipboard => comptime &.{entry(.paste_from_clipboard, .@"command-paste-from-clipboard")},

        .paste_from_selection => comptime &.{entry(.paste_from_selection, .@"command-paste-from-selection")},

        .start_search => comptime &.{entry(.start_search, .@"command-start-search")},

        .search_selection => comptime &.{entry(.search_selection, .@"command-search-selection")},

        .end_search => comptime &.{entry(.end_search, .@"command-end-search")},

        .navigate_search => comptime &.{
            entry(.{ .navigate_search = .next }, .@"command-navigate-search-next"),
            entry(.{ .navigate_search = .previous }, .@"command-navigate-search-previous"),
        },

        .increase_font_size => comptime &.{entry(.{ .increase_font_size = 1 }, .@"command-increase-font-size")},

        .decrease_font_size => comptime &.{entry(.{ .decrease_font_size = 1 }, .@"command-decrease-font-size")},

        .reset_font_size => comptime &.{entry(.reset_font_size, .@"command-reset-font-size")},

        .clear_screen => comptime &.{entry(.clear_screen, .@"command-clear-screen")},

        .select_all => comptime &.{entry(.select_all, .@"command-select-all")},

        .scroll_to_top => comptime &.{entry(.scroll_to_top, .@"command-scroll-to-top")},

        .scroll_to_bottom => comptime &.{entry(.scroll_to_bottom, .@"command-scroll-to-bottom")},

        .scroll_to_selection => comptime &.{entry(.scroll_to_selection, .@"command-scroll-to-selection")},

        .scroll_page_up => comptime &.{entry(.scroll_page_up, .@"command-scroll-page-up")},

        .scroll_page_down => comptime &.{entry(.scroll_page_down, .@"command-scroll-page-down")},

        .write_screen_file => comptime &.{
            entry(.{ .write_screen_file = .copy }, .@"command-write-screen-file-copy"),
            entry(.{ .write_screen_file = .paste }, .@"command-write-screen-file-paste"),
            entry(.{ .write_screen_file = .open }, .@"command-write-screen-file-open"),

            entry(.{ .write_screen_file = .{
                .action = .copy,
                .emit = .html,
            } }, .@"command-write-screen-file-copy-html"),
            entry(.{ .write_screen_file = .{
                .action = .paste,
                .emit = .html,
            } }, .@"command-write-screen-file-paste-html"),
            entry(.{ .write_screen_file = .{
                .action = .open,
                .emit = .html,
            } }, .@"command-write-screen-file-open-html"),

            entry(.{ .write_screen_file = .{
                .action = .copy,
                .emit = .vt,
            } }, .@"command-write-screen-file-copy-vt"),
            entry(.{ .write_screen_file = .{
                .action = .paste,
                .emit = .vt,
            } }, .@"command-write-screen-file-paste-vt"),
            entry(.{ .write_screen_file = .{
                .action = .open,
                .emit = .vt,
            } }, .@"command-write-screen-file-open-vt"),
        },

        .write_selection_file => comptime &.{
            entry(.{ .write_selection_file = .copy }, .@"command-write-selection-file-copy"),
            entry(.{ .write_selection_file = .paste }, .@"command-write-selection-file-paste"),
            entry(.{ .write_selection_file = .open }, .@"command-write-selection-file-open"),

            entry(.{ .write_selection_file = .{
                .action = .copy,
                .emit = .html,
            } }, .@"command-write-selection-file-copy-html"),
            entry(.{ .write_selection_file = .{
                .action = .paste,
                .emit = .html,
            } }, .@"command-write-selection-file-paste-html"),
            entry(.{ .write_selection_file = .{
                .action = .open,
                .emit = .html,
            } }, .@"command-write-selection-file-open-html"),

            entry(.{ .write_selection_file = .{
                .action = .copy,
                .emit = .vt,
            } }, .@"command-write-selection-file-copy-vt"),
            entry(.{ .write_selection_file = .{
                .action = .paste,
                .emit = .vt,
            } }, .@"command-write-selection-file-paste-vt"),
            entry(.{ .write_selection_file = .{
                .action = .open,
                .emit = .vt,
            } }, .@"command-write-selection-file-open-vt"),
        },

        .new_window => comptime &.{entry(.new_window, .@"command-new-window")},

        .new_tab => comptime &.{entry(.new_tab, .@"command-new-tab")},

        .move_tab => comptime &.{
            entry(.{ .move_tab = -1 }, .@"command-move-tab-left"),
            entry(.{ .move_tab = 1 }, .@"command-move-tab-right"),
        },

        .move_tab_to_new_window => comptime &.{entry(.move_tab_to_new_window, .@"command-move-tab-to-new-window")},

        .toggle_tab_overview => comptime &.{entry(.toggle_tab_overview, .@"command-toggle-tab-overview")},

        .prompt_surface_title => comptime &.{entry(.prompt_surface_title, .@"command-prompt-surface-title")},

        .prompt_tab_title => comptime &.{entry(.prompt_tab_title, .@"command-prompt-tab-title")},

        .prompt_window_title => comptime &.{entry(.prompt_window_title, .@"command-prompt-window-title")},

        .new_split => comptime &.{
            entry(.{ .new_split = .left }, .@"command-new-split-left"),
            entry(.{ .new_split = .right }, .@"command-new-split-right"),
            entry(.{ .new_split = .up }, .@"command-new-split-up"),
            entry(.{ .new_split = .down }, .@"command-new-split-down"),
        },

        .goto_split => comptime &.{
            entry(.{ .goto_split = .previous }, .@"command-goto-split-previous"),
            entry(.{ .goto_split = .next }, .@"command-goto-split-next"),
            entry(.{ .goto_split = .left }, .@"command-goto-split-left"),
            entry(.{ .goto_split = .right }, .@"command-goto-split-right"),
            entry(.{ .goto_split = .up }, .@"command-goto-split-up"),
            entry(.{ .goto_split = .down }, .@"command-goto-split-down"),
        },

        .goto_window => comptime &.{
            entry(.{ .goto_window = .previous }, .@"command-goto-window-previous"),
            entry(.{ .goto_window = .next }, .@"command-goto-window-next"),
        },

        .toggle_split_zoom => comptime &.{entry(.toggle_split_zoom, .@"command-toggle-split-zoom")},

        .toggle_readonly => comptime &.{entry(.toggle_readonly, .@"command-toggle-readonly")},

        .equalize_splits => comptime &.{entry(.equalize_splits, .@"command-equalize-splits")},

        .reset_window_size => comptime &.{entry(.reset_window_size, .@"command-reset-window-size")},

        .inspector => comptime &.{entry(.{ .inspector = .toggle }, .@"command-inspector-toggle")},

        .show_gtk_inspector => comptime &.{entry(.show_gtk_inspector, .@"command-show-gtk-inspector")},

        .show_on_screen_keyboard => comptime &.{entry(.show_on_screen_keyboard, .@"command-show-on-screen-keyboard")},

        .open_config => comptime &.{
            entry(.{ .open_config = .os_open }, .@"command-open-config-os-open"),
            entry(.{ .open_config = .new_window }, .@"command-open-config-new-window"),
        },

        .reload_config => comptime &.{entry(.reload_config, .@"command-reload-config")},

        .set_window_theme => comptime &.{
            entry(.{ .set_window_theme = .config }, .@"command-set-window-theme-config"),
            entry(.{ .set_window_theme = .system }, .@"command-set-window-theme-system"),
            entry(.{ .set_window_theme = .light }, .@"command-set-window-theme-light"),
            entry(.{ .set_window_theme = .dark }, .@"command-set-window-theme-dark"),
        },

        .close_surface => comptime &.{entry(.close_surface, .@"command-close-surface")},

        .close_tab => comptime &.{
            entry(.{ .close_tab = .this }, .@"command-close-tab-this"),
            entry(.{ .close_tab = .other }, .@"command-close-tab-other"),
            entry(.{ .close_tab = .right }, .@"command-close-tab-right"),
        },

        .close_window => comptime &.{entry(.close_window, .@"command-close-window")},

        .close_all_windows => comptime &.{entry(.close_all_windows, .@"command-close-all-windows")},

        .toggle_maximize => comptime &.{entry(.toggle_maximize, .@"command-toggle-maximize")},

        .toggle_fullscreen => comptime &.{entry(.toggle_fullscreen, .@"command-toggle-fullscreen")},

        .toggle_window_decorations => comptime &.{entry(.toggle_window_decorations, .@"command-toggle-window-decorations")},

        .toggle_window_float_on_top => comptime &.{entry(.toggle_window_float_on_top, .@"command-toggle-window-float-on-top")},

        .toggle_secure_input => comptime &.{entry(.toggle_secure_input, .@"command-toggle-secure-input")},

        .toggle_mouse_reporting => comptime &.{entry(.toggle_mouse_reporting, .@"command-toggle-mouse-reporting")},

        .toggle_background_opacity => comptime &.{entry(.toggle_background_opacity, .@"command-toggle-background-opacity")},

        .check_for_updates => comptime &.{entry(.check_for_updates, .@"command-check-for-updates")},

        .undo => comptime &.{entry(.undo, .@"command-undo")},

        .redo => comptime &.{entry(.redo, .@"command-redo")},

        .quit => comptime &.{entry(.quit, .@"command-quit")},

        .text => comptime &.{entry(.{ .text = "👻" }, .@"command-text-ghost")},

        // No commands because they're parameterized and there
        // aren't obvious values users would use. It is possible that
        // these may have commands in the future if there are very
        // common values that users tend to use.
        .csi,
        .esc,
        .cursor_key,
        .set_font_size,
        .set_surface_title,
        .set_tab_title,
        .set_window_title,
        .search,
        .scroll_to_row,
        .scroll_page_fractional,
        .scroll_page_lines,
        .adjust_selection,
        .jump_to_prompt,
        .write_scrollback_file,
        .goto_tab,
        .resize_split,
        .activate_key_table,
        .activate_key_table_once,
        .deactivate_key_table,
        .deactivate_all_key_tables,
        .end_key_sequence,
        .crash,
        => comptime &.{},

        // No commands because I'm not sure they make sense in a command
        // palette context.
        .toggle_command_palette,
        .toggle_quick_terminal,
        .toggle_visibility,
        .previous_tab,
        .next_tab,
        .last_tab,
        => comptime &.{},

        // No commands for obvious reasons
        .ignore,
        .unbind,
        => comptime &.{},
    };

    // All generated commands should have the same action as the
    // action passed in.
    for (result) |e| assert(e.command.action == action);

    return result;
}

test "command defaults" {
    // This just ensures that defaults is analyzed and works.
    const testing = std.testing;
    try testing.expect(defaults.len > 0);
    try testing.expectEqual(defaults.len, defaultsC.len);
}

test "idsFor" {
    const testing = std.testing;

    try testing.expectEqual(
        i18n.Id.@"command-new-window",
        idsFor(.new_window).?.title,
    );
    try testing.expectEqual(
        i18n.Id.@"command-new-split-right",
        idsFor(.{ .new_split = .right }).?.title,
    );

    // The parameter has to match too, and some actions have no command.
    try testing.expect(idsFor(.{ .goto_tab = 3 }) == null);
    try testing.expect(idsFor(.toggle_quick_terminal) == null);
}
