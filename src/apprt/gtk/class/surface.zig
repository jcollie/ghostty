const std = @import("std");
const assert = @import("../../../quirks.zig").inlineAssert;
const builtin = @import("builtin");
const Allocator = std.mem.Allocator;
const adw = @import("adw");
const gdk = @import("gdk");
const gio = @import("gio");
const giounix = @import("giounix");
const glib = @import("glib");
const graphene = @import("graphene");
const gobject = @import("gobject");
const gtk = @import("gtk");

const apprt = @import("../../../apprt.zig");
const build_config = @import("../../../build_config.zig");
const build_options = @import("build_options");
const configpkg = @import("../../../config.zig");
const datastruct = @import("../../../datastruct/main.zig");
const font = @import("../../../font/main.zig");
const input = @import("../../../input.zig");
const internal_os = @import("../../../os/main.zig");
const renderer = @import("../../../renderer.zig");
const terminal = @import("../../../terminal/main.zig");
const DragContent = @import("drag_content.zig").DragContent;
const CoreSurface = @import("../../../Surface.zig");
const CoreConfig = @import("../../../config/Config.zig");
const termio = @import("../../../termio.zig");
const gresource = @import("../build/gresource.zig");
const ext = @import("../ext.zig");
const gsettings = @import("../gsettings.zig");
const gtk_key = @import("../key.zig");
const gtk_version = @import("../gtk_version.zig");
const ApprtSurface = @import("../Surface.zig");
const Common = @import("../class.zig").Common;
const Application = @import("application.zig").Application;
const Config = @import("config.zig").Config;
const ResizeOverlay = @import("resize_overlay.zig").ResizeOverlay;
const SearchOverlay = @import("search_overlay.zig").SearchOverlay;
const KeyStateOverlay = @import("key_state_overlay.zig").KeyStateOverlay;
const A11y = @import("surface_a11y.zig");
const ChildExited = @import("surface_child_exited.zig").SurfaceChildExited;
const ClipboardConfirmationDialog = @import("clipboard_confirmation_dialog.zig").ClipboardConfirmationDialog;
const TitleDialog = @import("title_dialog.zig").TitleDialog;
const Window = @import("window.zig").Window;
const InspectorWindow = @import("inspector_window.zig").InspectorWindow;
const SplitTree = @import("split_tree.zig").SplitTree;
const SurfaceScrolledWindow = @import("surface_scrolled_window.zig").SurfaceScrolledWindow;
const RenderSurface = @import("render_surface.zig").RenderSurface;
const i18n = @import("../../../os/i18n.zig");
const Color = CoreConfig.Color;
const RepeatableColorMap = CoreConfig.RepeatableColorMap;
const global = @import("../../../global.zig");
const Overrides = @import("Overrides.zig");
const scale_util = @import("../scale.zig");
const DesktopNotifications = @import("../desktop_notifications.zig");
const ProgramStatus = @import("../program_status.zig");

const log = std.log.scoped(.gtk_ghostty_surface);

pub const Surface = extern struct {
    const Self = @This();
    parent_instance: Parent,
    pub const Parent = adw.Bin;
    pub const Implements = [_]type{
        gtk.Scrollable,
        gtk.AccessibleText,
    };
    pub const getGObjectType = gobject.ext.defineClass(Self, .{
        .name = "GhosttySurface",
        .instanceInit = &init,
        .classInit = &Class.init,
        .parent_class = &Class.parent,
        .private = .{ .Type = Private, .offset = &Private.offset },
        .implements = &.{
            gobject.ext.implement(gtk.Scrollable, .{}),
            gobject.ext.implement(gtk.AccessibleText, .{
                .init = &A11y.initAccessibleTextInterface,
            }),
        },
    });

    /// A SplitTree implementation that stores surfaces.
    pub const Tree = datastruct.SplitTree(Self);

    pub const properties = struct {
        /// This property is set to true when the bell is ringing. Note that
        /// this property will only emit a changed signal when there is a
        /// full state change. If a bell is ringing and another bell event
        /// comes through, the change notification will NOT be emitted.
        ///
        /// If you need to know every scenario the bell is triggered,
        /// listen to the `bell` signal instead.
        pub const @"bell-ringing" = struct {
            pub const name = "bell-ringing";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = C.privateShallowFieldAccessor("bell_ringing"),
                },
            );
        };

        pub const config = struct {
            pub const name = "config";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*Config,
                .{
                    .accessor = C.privateObjFieldAccessor("config"),
                },
            );
        };

        pub const @"child-exited" = struct {
            pub const name = "child-exited";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.privateFieldAccessor(
                        Self,
                        Private,
                        &Private.offset,
                        "child_exited",
                    ),
                },
            );
        };

        pub const @"default-size" = struct {
            pub const name = "default-size";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*Size,
                .{
                    .accessor = C.privateBoxedFieldAccessor("default_size"),
                },
            );
        };

        pub const @"error" = struct {
            pub const name = "error";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.privateFieldAccessor(
                        Self,
                        Private,
                        &Private.offset,
                        "error",
                    ),
                },
            );
        };

        pub const @"font-size-request" = struct {
            pub const name = "font-size-request";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*font.face.DesiredSize,
                .{
                    .accessor = C.privateBoxedFieldAccessor("font_size_request"),
                },
            );
        };

        pub const focused = struct {
            pub const name = "focused";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.privateFieldAccessor(
                        Self,
                        Private,
                        &Private.offset,
                        "focused",
                    ),
                },
            );
        };

        pub const mapped = struct {
            pub const name = "mapped";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.privateFieldAccessor(
                        Self,
                        Private,
                        &Private.offset,
                        "mapped",
                    ),
                },
            );
        };

        pub const @"min-size" = struct {
            pub const name = "min-size";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*Size,
                .{
                    .accessor = C.privateBoxedFieldAccessor("min_size"),
                },
            );
        };

        pub const @"mouse-hidden" = struct {
            pub const name = "mouse-hidden";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.typedAccessor(
                        Self,
                        bool,
                        .{
                            .getter = getMouseHidden,
                            .setter = setMouseHidden,
                        },
                    ),
                },
            );
        };

        pub const @"mouse-shape" = struct {
            pub const name = "mouse-shape";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                terminal.MouseShape,
                .{
                    .default = .text,
                    .accessor = gobject.ext.typedAccessor(
                        Self,
                        terminal.MouseShape,
                        .{
                            .getter = getMouseShape,
                            .setter = setMouseShape,
                        },
                    ),
                },
            );
        };

        pub const @"mouse-hover-url" = struct {
            pub const name = "mouse-hover-url";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?[:0]const u8,
                .{
                    .default = null,
                    .accessor = C.privateStringFieldAccessor("mouse_hover_url"),
                },
            );
        };

        pub const pwd = struct {
            pub const name = "pwd";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?[:0]const u8,
                .{
                    .default = null,
                    .accessor = C.privateStringFieldAccessor("pwd"),
                },
            );
        };

        pub const title = struct {
            pub const name = "title";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?[:0]const u8,
                .{
                    .default = null,
                    .accessor = C.privateStringFieldAccessor("title"),
                },
            );
        };

        pub const @"title-override" = struct {
            pub const name = "title-override";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?[:0]const u8,
                .{
                    .default = null,
                    .accessor = C.privateStringFieldAccessor("title_override"),
                },
            );
        };

        pub const zoom = struct {
            pub const name = "zoom";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.privateFieldAccessor(
                        Self,
                        Private,
                        &Private.offset,
                        "zoom",
                    ),
                },
            );
        };

        pub const @"is-split" = struct {
            pub const name = "is-split";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.privateFieldAccessor(
                        Self,
                        Private,
                        &Private.offset,
                        "is_split",
                    ),
                },
            );
        };

        pub const @"show-border-overlay" = struct {
            pub const name = "show-border-overlay";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = .{
                        .getter = propShowBorderOverlay,
                    },
                },
            );
        };

        pub const hadjustment = struct {
            pub const name = "hadjustment";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*gtk.Adjustment,
                .{
                    .accessor = .{
                        .getter = getHAdjustmentValue,
                        .setter = setHAdjustmentValue,
                    },
                },
            );
        };

        pub const vadjustment = struct {
            pub const name = "vadjustment";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*gtk.Adjustment,
                .{
                    .accessor = .{
                        .getter = getVAdjustmentValue,
                        .setter = setVAdjustmentValue,
                    },
                },
            );
        };

        pub const @"hscroll-policy" = struct {
            pub const name = "hscroll-policy";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                gtk.ScrollablePolicy,
                .{
                    .default = .natural,
                    .accessor = C.privateShallowFieldAccessor("hscroll_policy"),
                },
            );
        };

        pub const @"vscroll-policy" = struct {
            pub const name = "vscroll-policy";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                gtk.ScrollablePolicy,
                .{
                    .default = .natural,
                    .accessor = C.privateShallowFieldAccessor("vscroll_policy"),
                },
            );
        };

        pub const @"key-sequence" = struct {
            pub const name = "key-sequence";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*ext.StringList,
                .{
                    .accessor = gobject.ext.typedAccessor(
                        Self,
                        ?*ext.StringList,
                        .{
                            .getter = getKeySequence,
                            .getter_transfer = .full,
                        },
                    ),
                },
            );
        };

        pub const @"key-table" = struct {
            pub const name = "key-table";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                ?*ext.StringList,
                .{
                    .accessor = gobject.ext.typedAccessor(
                        Self,
                        ?*ext.StringList,
                        .{
                            .getter = getKeyTable,
                            .getter_transfer = .full,
                        },
                    ),
                },
            );
        };

        pub const readonly = struct {
            pub const name = "readonly";
            const impl = gobject.ext.defineProperty(
                name,
                Self,
                bool,
                .{
                    .default = false,
                    .accessor = gobject.ext.typedAccessor(
                        Self,
                        bool,
                        .{
                            .getter = getReadonly,
                        },
                    ),
                },
            );
        };
    };

    pub const signals = struct {
        /// Emitted whenever the bell event is received. Unlike the
        /// `bell-ringing` property, this is emitted every time the event
        /// is received and not just on state changes.
        pub const bell = struct {
            pub const name = "bell";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };
        /// Emitted whenever the surface would like to be closed for any
        /// reason.
        ///
        /// The surface view does NOT handle its own close confirmation.
        /// If there is a process alive then the boolean parameter will
        /// specify it and the parent widget should handle this request.
        ///
        /// This signal lets the containing widget decide how closure works.
        /// This lets this Surface widget be used as a split, tab, etc.
        /// without it having to be aware of its own semantics.
        pub const @"close-request" = struct {
            pub const name = "close-request";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };

        /// Emitted whenever the clipboard has been written. The string
        /// is the text representation of the written contents, empty
        /// when there is none (e.g. an image-only Kitty clipboard
        /// protocol write). The boolean is true when the write cleared
        /// the clipboard, i.e. it carried no non-empty representation.
        pub const @"clipboard-write" = struct {
            pub const name = "clipboard-write";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{
                    apprt.Clipboard,
                    [*:0]const u8,
                    bool,
                },
                void,
            );
        };

        /// Emitted whenever the surface reads the clipboard.
        pub const @"clipboard-read" = struct {
            pub const name = "clipboard-read";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };

        /// Emitted after the surface is initialized.
        pub const init = struct {
            pub const name = "init";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };

        /// Emitted just prior to the context menu appearing.
        pub const menu = struct {
            pub const name = "menu";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };

        /// Emitted when the focus wants to be brought to the top and
        /// focused. The parameter is the timestamp of the user interaction
        /// that asked for this, or zero if we don't have one. See
        /// `Surface.present` for why that matters.
        pub const @"present-request" = struct {
            pub const name = "present-request";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{c_uint},
                void,
            );
        };

        /// Emitted when this surface requests its container to toggle its
        /// fullscreen state.
        pub const @"toggle-fullscreen" = struct {
            pub const name = "toggle-fullscreen";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };

        /// Emitted when this surface requests its container to toggle its
        /// maximized state.
        pub const @"toggle-maximize" = struct {
            pub const name = "toggle-maximize";
            pub const connect = impl.connect;
            const impl = gobject.ext.defineSignal(
                name,
                Self,
                &.{},
                void,
            );
        };
    };

    const Private = struct {
        /// The configuration that this surface is using.
        config: ?*Config = null,

        /// The default size for a window that embeds this surface.
        default_size: ?*Size = null,

        /// The minimum size for this surface. Embedders enforce this,
        /// not the surface itself.
        min_size: ?*Size = null,

        /// The smallest size, in logical pixels, that this surface can be
        /// resized to within a split: one cell plus the window padding.
        split_min_size: Size = .{ .width = 1, .height = 1 },

        /// The size of a cell, in pixels, from the last cell_size action.
        cell_size: ?Size = null,

        /// The requested font size. This only applies to initialization
        /// and has no effect later.
        font_size_request: ?*font.face.DesiredSize = null,

        /// The mouse shape to show for the surface.
        mouse_shape: terminal.MouseShape = .default,

        /// Whether the mouse should be hidden or not as requested externally.
        mouse_hidden: bool = false,

        /// The source that applies the mouse shape and hidden state to
        /// the render surface's cursor. See `queueCursorUpdate`.
        idle_cursor: ?c_uint = null,

        /// The name of the cursor last set on the render surface.
        cursor_name: ?[:0]const u8 = null,

        /// The URL that the mouse is currently hovering over.
        mouse_hover_url: ?[:0]const u8 = null,

        /// The current working directory. This has to be reported externally,
        /// usually by shell integration which then talks to libghostty
        /// which triggers this property.
        ///
        /// If this is set prior to initialization then the surface will
        /// start in this pwd. If it is set after, it has no impact on the
        /// core surface.
        pwd: ?[:0]const u8 = null,

        /// The title of this surface, if any has been set.
        title: ?[:0]const u8 = null,

        /// The manually overridden title of this surface from `promptTitle`.
        title_override: ?[:0]const u8 = null,

        /// The current focus state of the terminal based on the
        /// focus events.
        focused: bool = true,

        /// Whether the RenderSurface widget is mapped. Some operations like
        /// grabbing focus only work if a widget is mapped.
        mapped: bool = false,

        /// Whether this surface is "zoomed" or not. A zoomed surface
        /// shows up taking the full bounds of a split view.
        zoom: bool = false,

        /// The RenderSurface that displays the rendered output of the surface.
        render_surface: *RenderSurface,
        graphics_offload: *gtk.GraphicsOffload,

        /// The labels for the left/right sides of the URL hover tooltip.
        url_left: *gtk.Label,
        url_right: *gtk.Label,

        /// The resize overlay
        resize_overlay: *ResizeOverlay,

        /// The search overlay
        search_overlay: *SearchOverlay,

        /// The key state overlay
        key_state_overlay: *KeyStateOverlay,

        /// The apprt Surface.
        rt_surface: ApprtSurface = undefined,

        /// The core surface backing this GTK surface.
        ///
        /// This starts out null and unrealized and is initialized eagerly
        /// when we get our first resize event, since we don't know what
        /// size GTK will allocate for this widget beforehand. This will
        /// then be realized when the widget itself is realized.
        core_surface: ?*CoreSurface = null,

        /// Cached metrics for libghostty callbacks
        size: apprt.SurfaceSize,
        cursor_pos: apprt.CursorPos,

        /// Various input method state. All related to key input.
        in_keyevent: IMKeyEvent = .false,
        im_context: *gtk.IMMulticontext,
        im_composing: bool = false,
        im_buf: [128]u8 = undefined,
        im_len: u7 = 0,

        /// True when we have a precision scroll in progress
        precision_scroll: bool = false,

        /// True when the child has exited.
        child_exited: bool = false,

        // Pulses the progress bar while the work is indeterminate.
        progress_bar_timer: ?c_uint = null,

        /// The program status record that wants the user's attention most,
        /// or null if there are no records. See `updateProgramStatus`.
        program_status: ?ProgramStatus.Summary = null,

        /// When the last program status notification was sent, in
        /// milliseconds on a monotonic clock.
        program_status_notified: ?i64 = null,

        // Desktop notifications and timers owned by this surface.
        desktop_notifications: DesktopNotifications,

        // True while the bell is ringing. This will be set to false (after
        // true) under various scenarios, but can also manually be set to
        // false by a parent widget.
        bell_ringing: bool = false,

        /// True if this surface is in an error state. This is currently
        /// a simple boolean with no additional information on WHAT the
        /// error state is, because we don't yet need it or use it. For now,
        /// if this is true, then it means the terminal is non-functional.
        @"error": bool = false,

        /// The source that handles setting our child property.
        idle_rechild: ?c_uint = null,

        /// The source that handles scanning the subprocesses for interesting
        /// properties.
        scanner_source: ?c_uint = null,

        /// The last process group that was scanned for its properties.
        last_pgrp: i32 = 0,

        border_overlay_color: ?Color = null,

        /// A weak reference to an inspector window.
        inspector: ?*InspectorWindow = null,

        // True if the current surface is a split, this is used to apply
        // unfocused-split-* options
        is_split: bool = false,
        is_split_binding: ?*gobject.Binding = null,

        action_group: ?*gio.SimpleActionGroup = null,

        // Accessibility state for GtkAccessibleText; see surface_a11y.zig.
        a11y: A11y = .{},

        // Gtk.Scrollable interface adjustments
        hadj: ?*gtk.Adjustment = null,
        vadj: ?*gtk.Adjustment = null,
        hscroll_policy: gtk.ScrollablePolicy = .natural,
        vscroll_policy: gtk.ScrollablePolicy = .natural,
        vadj_signal_group: ?*gobject.SignalGroup = null,

        // Key state tracking for key sequences and tables
        key_sequence: std.ArrayList([:0]const u8) = .empty,
        key_tables: std.ArrayList([:0]const u8) = .empty,

        // Template binds
        child_exited_overlay: *ChildExited,
        context_menu: *gtk.PopoverMenu,
        drop_target: *gtk.DropTarget,
        dnd_drop_target: *gtk.DropTargetAsync,
        surface_drop_target: *gtk.DropTarget,
        drag_handle: *gtk.Widget,
        drop_overlay: *gtk.Widget,
        progress_bar_overlay: *gtk.ProgressBar,
        error_page: *adw.StatusPage,
        terminal_page: *gtk.Overlay,
        border_overlay: *gtk.Box,

        /// The context for this surface (window, tab, or split)
        context: apprt.surface.NewSurfaceContext = .window,

        /// Whether primary paste (middle-click paste) is enabled.
        gtk_enable_primary_paste: bool = true,

        /// True when a left mouse down was consumed purely for a focus change,
        /// and the matching left mouse release should also be suppressed.
        suppress_left_mouse_release: bool = false,

        /// Kitty drag and drop protocol (OSC 72) state.
        dnd: Dnd = .{},

        /// How much pending horizontal scroll do we have?
        pending_horizontal_scroll: f64 = 0.0,

        /// Timer to reset the amount of horizontal scroll if the user
        /// stops scrolling.
        pending_horizontal_scroll_reset: ?c_uint = null,

        overrides: struct {
            command: ?configpkg.Command = null,
            shell_integration: ?configpkg.Config.ShellIntegration = null,
            working_directory: ?[:0]const u8 = null,

            pub const none: @This() = .{};
        } = .none,

        pub var offset: c_int = 0;
    };

    pub fn new(overrides: Overrides) *Self {
        const self = gobject.ext.newInstance(Self, .{
            .@"title-override" = overrides.title,
        });
        const alloc = Application.default().allocator();
        const priv: *Private = self.private();
        priv.overrides = .{
            .command = if (overrides.command) |c| c.clone(alloc) catch null else null,
            .shell_integration = overrides.shell_integration,
            .working_directory = if (overrides.working_directory) |wd| alloc.dupeSentinel(u8, wd, 0) catch null else null,
        };
        return self;
    }

    pub fn core(self: *Self) ?*CoreSurface {
        const priv = self.private();
        return priv.core_surface;
    }

    /// The accessibility state for this surface.
    pub fn a11y(self: *Self) *A11y {
        return &self.private().a11y;
    }

    pub fn rt(self: *Self) *ApprtSurface {
        const priv = self.private();
        return &priv.rt_surface;
    }

    /// Set the parent of this surface. This will extract the information
    /// required to initialize this surface with the proper values but doesn't
    /// retain any memory.
    ///
    /// If the surface is already realized this does nothing.
    pub fn setParent(
        self: *Self,
        parent: *CoreSurface,
        context: apprt.surface.NewSurfaceContext,
    ) void {
        const priv: *Private = self.private();

        // This is a mistake! We can only set a parent before surface
        // realization. We log this because this is probably a logic error.
        if (priv.core_surface != null) {
            log.warn("setParent called after surface is already realized", .{});
            return;
        }

        // Store the context so initSurface can use it
        priv.context = context;

        // Setup our font size
        const font_size_ptr = glib.ext.create(font.face.DesiredSize);
        errdefer glib.ext.destroy(font_size_ptr);
        font_size_ptr.* = parent.font_size;
        priv.font_size_request = font_size_ptr;
        self.as(gobject.Object).notifyByPspec(properties.@"font-size-request".impl.param_spec);

        // Remainder needs a config. If there is no config we just assume
        // we aren't inheriting any of these values.
        if (priv.config) |config_obj| {
            // Setup our cwd if configured to inherit
            if (apprt.surface.shouldInheritWorkingDirectory(context, config_obj.get())) {
                if (parent.rt_surface.surface.getPwd()) |pwd| {
                    priv.pwd = glib.ext.dupeZ(u8, pwd);
                    self.as(gobject.Object).notifyByPspec(properties.pwd.impl.param_spec);
                }
            }
        }
    }

    /// Force the surface to redraw itself. Ghostty often will only redraw
    /// the terminal in reaction to internal changes. If there are external
    /// events that invalidate the surface, such as the widget moving parents,
    /// then we should force a redraw.
    pub fn redraw(self: *Self) void {
        const priv = self.private();
        priv.render_surface.as(gtk.Widget).queueDraw();
    }

    /// The renderer pushed a new frame: draw it.
    pub fn framePushed(self: *Self) void {
        self.private().a11y.framePushed();
        self.redraw();
    }

    /// Callback used to determine whether border should be shown around the
    /// surface.
    fn closureShouldBorderOverlayBeShown(
        _: *Self,
        config_: ?*Config,
        bell_ringing_: c_int,
        show_border_overlay_: c_int,
    ) callconv(.c) c_int {
        const bell_ringing = bell_ringing_ != 0;
        const show_border_overlay = show_border_overlay_ != 0;

        // If the bell isn't ringing exit early because when the surface is
        // first created there's a race between this code being run and the
        // config being set on the surface. That way we don't overwhelm people
        // with the warning that we issue if the config isn't set and overwhelm
        // ourselves with large numbers of bug reports.
        if (!bell_ringing and !show_border_overlay) return @intFromBool(false);

        const config = if (config_) |v| v.get() else {
            log.warn("config unavailable for computing whether border should be shown, likely bug", .{});
            return @intFromBool(false);
        };

        if (bell_ringing and config.@"bell-features".border) return @intFromBool(true);
        if (show_border_overlay) return @intFromBool(true);
        return @intFromBool(false);
    }

    pub fn bindIsSplit(self: *Self, tree: *SplitTree) void {
        const priv = self.private();
        if (priv.is_split_binding) |binding| {
            binding.unbind();
            binding.unref();
            priv.is_split_binding = null;
        }

        const binding = tree.as(gobject.Object).bindProperty(
            "is-split",
            self.as(gobject.Object),
            "is-split",
            .{ .sync_create = true },
        );
        // The ref created by bindProperty is owned by the binding itself.
        // We need another ref to prevent the binding object from being
        // freed if the source object (SplitTree) is finalized. Otherwise
        // our pointer to the binding could become stale.
        binding.ref();
        priv.is_split_binding = binding;
    }

    /// Callback used to determine whether unfocused-split-fill / unfocused-split-opacity
    /// should be applied to the surface
    fn closureShouldUnfocusedSplitBeShown(
        _: *Self,
        search_active: c_int,
        focused: c_int,
        is_split: c_int,
    ) callconv(.c) c_int {
        return @intFromBool(search_active == 0 and focused == 0 and is_split != 0);
    }

    pub fn toggleFullscreen(self: *Self) void {
        signals.@"toggle-fullscreen".impl.emit(
            self,
            null,
            .{},
            null,
        );
    }

    pub fn toggleMaximize(self: *Self) void {
        signals.@"toggle-maximize".impl.emit(
            self,
            null,
            .{},
            null,
        );
    }

    pub fn toggleCommandPalette(self: *Self) bool {
        // TODO: pass the surface with the action
        return self.as(gtk.Widget).activateAction("win.toggle-command-palette", null) != 0;
    }

    pub fn controlInspector(
        self: *Self,
        value: apprt.Action.Value(.inspector),
    ) bool {
        // Let's see if we have an inspector already.
        const priv = self.private();
        if (priv.inspector) |inspector| switch (value) {
            .show => {},
            // Our weak ref will set our private value to null
            .toggle, .hide => inspector.as(gtk.Window).destroy(),
        } else switch (value) {
            .toggle, .show => {
                const inspector = InspectorWindow.new(self);
                inspector.present();
                inspector.as(gobject.Object).weakRef(inspectorWeakNotify, self);
                priv.inspector = inspector;
            },

            .hide => {},
        }

        return true;
    }

    /// Redraw our inspector, if there is one associated with this surface.
    pub fn redrawInspector(self: *Self) void {
        const priv = self.private();
        if (priv.inspector) |v| v.queueRender();
    }

    /// Handle a key sequence action from the apprt.
    pub fn keySequenceAction(
        self: *Self,
        value: apprt.action.KeySequence,
    ) Allocator.Error!void {
        const priv = self.private();
        const alloc = Application.default().allocator();

        self.as(gobject.Object).freezeNotify();
        defer self.as(gobject.Object).thawNotify();
        self.as(gobject.Object).notifyByPspec(properties.@"key-sequence".impl.param_spec);

        switch (value) {
            .trigger => |trigger| {
                // Convert the trigger to a human-readable label
                var buf: std.Io.Writer.Allocating = .init(alloc);
                defer buf.deinit();
                if (gtk_key.labelFromTrigger(&buf.writer, trigger)) |success| {
                    if (!success) return;
                } else |_| return error.OutOfMemory;

                // Make space
                try priv.key_sequence.ensureUnusedCapacity(alloc, 1);

                // Copy and append
                const duped = try buf.toOwnedSliceSentinel(0);
                errdefer alloc.free(duped);
                priv.key_sequence.appendAssumeCapacity(duped);
            },
            .end => {
                // Free all the stored strings and clear
                for (priv.key_sequence.items) |s| alloc.free(s);
                priv.key_sequence.clearAndFree(alloc);
            },
        }
    }

    /// Handle a key table action from the apprt.
    pub fn keyTableAction(
        self: *Self,
        value: apprt.action.KeyTable,
    ) Allocator.Error!void {
        const priv = self.private();
        const alloc = Application.default().allocator();

        self.as(gobject.Object).freezeNotify();
        defer self.as(gobject.Object).thawNotify();
        self.as(gobject.Object).notifyByPspec(properties.@"key-table".impl.param_spec);

        switch (value) {
            .activate => |name| {
                // Duplicate the name string and push onto stack
                const duped = try alloc.dupeSentinel(u8, name, 0);
                errdefer alloc.free(duped);
                try priv.key_tables.append(alloc, duped);
            },
            .deactivate => {
                // Pop and free the top table
                if (priv.key_tables.pop()) |s| alloc.free(s);
            },
            .deactivate_all => {
                // Free all tables and clear
                for (priv.key_tables.items) |s| alloc.free(s);
                priv.key_tables.clearAndFree(alloc);
            },
        }
    }

    pub fn showOnScreenKeyboard(self: *Self, event: ?*gdk.Event) bool {
        const priv = self.private();
        return priv.im_context.as(gtk.IMContext).activateOsk(event) != 0;
    }

    /// Set the scrollbar state for this surface. This will setup the
    /// properties for our Gtk.Scrollable interface properly.
    pub fn setScrollbar(self: *Self, scrollbar: terminal.Scrollbar) void {
        // Update existing adjustment in-place. If we don't have an
        // adjustment then we do nothing because we're not part of a
        // scrolled window.
        const vadj = self.getVAdjustment() orelse return;

        // Check if values match existing adjustment and skip update if so
        const value: f64 = @floatFromInt(scrollbar.offset);
        const upper: f64 = @floatFromInt(scrollbar.total);
        const page_size: f64 = @floatFromInt(scrollbar.len);

        if (std.math.approxEqAbs(f64, vadj.getValue(), value, 0.001) and
            std.math.approxEqAbs(f64, vadj.getUpper(), upper, 0.001) and
            std.math.approxEqAbs(f64, vadj.getPageSize(), page_size, 0.001))
        {
            return;
        }

        // If we have a vadjustment we MUST have the signal group since
        // it is setup in the prop handler.
        const priv = self.private();
        const group = priv.vadj_signal_group.?;

        // During manual scrollbar changes from Ghostty core we don't
        // want to emit value-changed signals so we block them. This would
        // cause a waste of resources at best and infinite loops at worst.
        group.block();
        defer group.unblock();

        vadj.configure(
            value, // value: current scroll position
            0, // lower: minimum value
            upper, // upper: maximum value (total scrollable area)
            1, // step_increment: amount to scroll on arrow click
            page_size, // page_increment: amount to scroll on page up/down
            page_size, // page_size: size of visible area
        );
    }

    /// The program status record that wants the user's attention most,
    /// or null if there are no records.
    pub fn getProgramStatus(self: *Self) ?ProgramStatus.Summary {
        return self.private().program_status;
    }

    /// The core's program status records changed. Read the chosen record
    /// and update everything this surface shows from it: the progress bar
    /// and notifications. The tab and the program status window read the
    /// result with `getProgramStatus` and `core().programStatus`.
    pub fn updateProgramStatus(self: *Self) void {
        const priv = self.private();
        const core_surface = priv.core_surface orelse return;

        const Chosen = struct {
            summary: ?ProgramStatus.Summary = null,
            title: std.ArrayList(u8) = .empty,
            msg: std.ArrayList(u8) = .empty,
            alloc: Allocator,

            // This runs with the terminal locked, so it only copies.
            fn visit(chosen: *@This(), entry: CoreSurface.ProgramStatusEntry) void {
                if (!entry.chosen) return;
                const r = entry.record orelse return;
                chosen.summary = .{
                    .state = r.state,
                    .kind = r.kind,
                    .progress = r.progress,
                    .paused = r.paused,
                };

                const label = r.title orelse entry.app orelse "";
                chosen.title.appendSlice(chosen.alloc, label) catch {};
                chosen.msg.appendSlice(chosen.alloc, r.msg orelse "") catch {};
            }
        };

        const alloc = Application.default().allocator();
        var chosen: Chosen = .{ .alloc = alloc };
        defer chosen.title.deinit(alloc);
        defer chosen.msg.deinit(alloc);
        core_surface.programStatus(&chosen, Chosen.visit);

        const old = priv.program_status;
        priv.program_status = chosen.summary;
        self.syncProgressBar();

        const current = chosen.summary orelse return;
        if (old != null and old.?.state == current.state) return;
        self.notifyProgramStatus(current, chosen.title.items, chosen.msg.items);
    }

    /// Send a desktop notification for a program status that just became
    /// the chosen one, if the configuration asks for it and the user
    /// isn't already looking at this surface.
    fn notifyProgramStatus(
        self: *Self,
        summary: ProgramStatus.Summary,
        label: []const u8,
        msg: []const u8,
    ) void {
        const priv = self.private();
        if (priv.focused) return;

        const config = if (priv.config) |c| c.get() else return;
        const wanted = config.@"program-status-notify";
        switch (summary.state) {
            .blocked => if (!wanted.blocked) return,
            .@"error" => if (!wanted.@"error") return,
            .done => if (!wanted.done) return,
            .idle, .working => return,
        }

        // A program that flips between states mustn't flood the desktop.
        const now = termio.program_status.currentTime();
        if (priv.program_status_notified) |last| {
            if (now - last < program_status_notify_interval_ms) return;
        }
        priv.program_status_notified = now;

        const alloc = Application.default().allocator();
        const title = ProgramStatus.sanitize(
            alloc,
            if (label.len > 0) label else std.mem.span(i18n._("Program Status")),
        ) catch return;
        defer alloc.free(title);

        // The body says which terminal this came from, so a program can't
        // pass itself off as one running somewhere else.
        const text = ProgramStatus.sanitize(
            alloc,
            if (msg.len > 0) msg else std.mem.span(ProgramStatus.describe(summary.state, summary.kind)),
        ) catch return;
        defer alloc.free(text);
        const source = self.getEffectiveTitle() orelse "";
        const body = if (source.len > 0)
            std.fmt.allocPrintSentinel(alloc, "{s}\n{s}", .{ text, source }, 0) catch return
        else
            alloc.dupeSentinel(u8, text, 0) catch return;
        defer alloc.free(body);

        self.sendDesktopNotification(title, body);
    }

    /// Show the progress of the chosen program status record, if it has
    /// any.
    fn syncProgressBar(self: *Self) void {
        const priv = self.private();
        const progress_bar = priv.progress_bar_overlay;

        const show: ?ProgramStatus.Summary = show: {
            if (priv.config) |config| {
                if (!config.get().@"progress-style") break :show null;
            }

            const summary = priv.program_status orelse break :show null;
            break :show switch (summary.state) {
                .working, .blocked, .@"error" => summary,
                .idle, .done => null,
            };
        };

        const summary = show orelse {
            self.stopProgressPulse();
            // Set a value to stop the pulse animation, if there is one.
            progress_bar.setFraction(0);
            progress_bar.as(gtk.Widget).setVisible(@intFromBool(false));
            return;
        };

        if (summary.state == .@"error") {
            progress_bar.as(gtk.Widget).addCssClass("error");
        } else {
            progress_bar.as(gtk.Widget).removeCssClass("error");
        }

        // Paused work is shown in amber.
        if (summary.paused) {
            progress_bar.as(gtk.Widget).addCssClass("pause");
        } else {
            progress_bar.as(gtk.Widget).removeCssClass("pause");
        }

        if (summary.progress) |progress| {
            self.stopProgressPulse();
            progress_bar.setFraction(computeFraction(progress));
        } else if (summary.paused) {
            // Paused work isn't moving, so keep the bar where it was.
            self.stopProgressPulse();
        } else if (summary.state == .@"error") {
            // Failed work has stopped, so don't pulse as if it hadn't.
            self.stopProgressPulse();
            progress_bar.setFraction(1);
        } else {
            // Indeterminate work. Programs don't resend their status to keep
            // the bar moving, so pulse it here.
            progress_bar.pulse();
            if (priv.progress_bar_timer == null) {
                priv.progress_bar_timer = glib.timeoutAdd(
                    progress_pulse_ms,
                    progressBarPulse,
                    self,
                );
            }
        }

        progress_bar.as(gtk.Widget).setVisible(@intFromBool(true));
    }

    fn stopProgressPulse(self: *Self) void {
        const priv = self.private();
        const timer = priv.progress_bar_timer orelse return;
        if (glib.Source.remove(timer) == 0) {
            log.warn("unable to remove progress bar timer", .{});
        }
        priv.progress_bar_timer = null;
    }

    fn progressBarPulse(ud: ?*anyopaque) callconv(.c) c_int {
        const self: *Self = @ptrCast(@alignCast(ud.?));
        self.private().progress_bar_overlay.pulse();
        return @intFromBool(glib.SOURCE_CONTINUE);
    }

    /// Request that this terminal come to the front and become focused.
    /// It is up to the embedding widget to react to this.
    ///
    /// `timestamp` should be the timestamp of the user interaction that
    /// asked for this if we have one, and zero otherwise. Window managers
    /// use it for focus stealing prevention: a request that isn't backed
    /// by a recent enough interaction can be turned into an "is ready"
    /// hint instead of an actual focus change. Requests that originate
    /// inside the app (a keybind, the command palette) don't need one
    /// because we already have the focus, but requests that arrive from
    /// another process do.
    pub fn present(self: *Self, timestamp: c_uint) void {
        signals.@"present-request".impl.emit(
            self,
            null,
            .{timestamp},
            null,
        );
    }

    pub fn commandFinished(self: *Self, value: apprt.Action.Value(.command_finished)) bool {
        const app = Application.default();
        const alloc = app.allocator();
        const priv: *Private = self.private();

        const notify_next_command_finish = notify: {
            const simple_action_group = priv.action_group orelse break :notify false;
            const action_group = simple_action_group.as(gio.ActionGroup);
            const state = action_group.getActionState("notify-on-next-command-finish") orelse break :notify false;
            const bool_variant_type = glib.ext.VariantType.newFor(bool);
            defer bool_variant_type.free();
            if (state.isOfType(bool_variant_type) == 0) break :notify false;
            const notify = state.getBoolean() != 0;
            action_group.changeActionState("notify-on-next-command-finish", glib.Variant.newBoolean(@intFromBool(false)));
            break :notify notify;
        };

        const config = priv.config orelse return false;

        const cfg = config.get();

        if (!notify_next_command_finish) {
            if (cfg.@"notify-on-command-finish" == .never) return true;
            if (cfg.@"notify-on-command-finish" == .unfocused and self.getFocused()) return true;
        }

        if (value.duration.lte(cfg.@"notify-on-command-finish-after")) return true;

        const action = cfg.@"notify-on-command-finish-action";

        if (action.bell) self.setBellRinging(true);

        if (action.notify) notify: {
            const title = std.mem.span(title: {
                const exit_code = value.exit_code orelse break :title i18n._("Command Finished");
                if (exit_code == 0) break :title i18n._("Command Succeeded");
                break :title i18n._("Command Failed");
            });

            var buf: std.Io.Writer.Allocating = .init(alloc);
            defer buf.deinit();
            const writer = &buf.writer;

            writer.writeAll("Command ") catch break :notify;

            if (value.command_line) |command_line| command_line: {
                // Don't bother with a zero length command line.
                if (command_line.len == 0) break :command_line;
                // The defacto standard for "hiding" a command line from being
                // saved in history or other places is to prefix it with a
                // space. Honor that here.
                if (command_line[0] == ' ') {
                    writer.writeAll("«hidden» ") catch break :notify;
                    break :command_line;
                }
                writer.writeAll("“") catch break :notify;
                writer.writeAll(command_line) catch break :notify;
                writer.writeAll("” ") catch break :notify;
            }

            writer.print(
                "took {f}",
                .{value.duration.round(std.time.ns_per_ms)},
            ) catch break :notify;

            if (value.exit_code) |exit_code| {
                writer.print(" and exited with code {d}", .{exit_code}) catch break :notify;
            }

            writer.writeByte('.') catch break :notify;

            const body = buf.toOwnedSliceSentinel(0) catch break :notify;
            defer alloc.free(body);

            self.sendDesktopNotification(title, body);
        }

        return true;
    }

    /// Get the readonly state from the core surface.
    pub fn getReadonly(self: *Self) bool {
        const priv: *Private = self.private();
        const surface = priv.core_surface orelse return false;
        return surface.readonly;
    }

    /// Notify anyone interested that the readonly status has changed.
    pub fn setReadonly(self: *Self, _: apprt.Action.Value(.readonly)) bool {
        self.as(gobject.Object).notifyByPspec(properties.readonly.impl.param_spec);

        return true;
    }

    /// Key press event (press or release).
    ///
    /// At a high level, we want to construct an `input.KeyEvent` and
    /// pass that to `keyCallback`. At a low level, this is more complicated
    /// than it appears because we need to construct all of this information
    /// and its not given to us.
    ///
    /// For all events, we run the GdkEvent through the input method context.
    /// This allows the input method to capture the event and trigger
    /// callbacks such as preedit, commit, etc.
    ///
    /// There are a couple important aspects to the prior paragraph: we must
    /// send ALL events through the input method context. This is because
    /// input methods use both key press and key release events to determine
    /// the state of the input method. For example, fcitx uses key release
    /// events on modifiers (i.e. ctrl+shift) to switch the input method.
    ///
    /// We set some state to note we're in a key event (self.in_keyevent)
    /// because some of the input method callbacks change behavior based on
    /// this state. For example, we don't want to send character events
    /// like "a" via the input "commit" event if we're actively processing
    /// a keypress because we'd lose access to the keycode information.
    /// However, a "commit" event may still happen outside of a keypress
    /// event from e.g. a tablet or on-screen keyboard.
    ///
    /// Finally, we take all of the information in order to determine if we have
    /// a unicode character or if we have to map the keyval to a code to
    /// get the underlying logical key, etc.
    ///
    /// Then we can emit the keyCallback.
    pub fn keyEvent(
        self: *Surface,
        action: input.Action,
        ec_key: *gtk.EventControllerKey,
        keyval: c_uint,
        keycode: c_uint,
        gtk_mods: gdk.ModifierType,
    ) bool {
        //log.warn("keyEvent action={}", .{action});
        const event = ec_key.as(gtk.EventController).getCurrentEvent() orelse return false;
        const key_event = gobject.ext.cast(gdk.KeyEvent, event) orelse return false;
        const priv = self.private();

        // The block below is all related to input method handling. See the function
        // comment for some high level details and then the comments within
        // the block for more specifics.
        {
            // This can trigger an input method so we need to notify the im context
            // where the cursor is so it can render the dropdowns in the correct
            // place.
            self.updateImePosition();

            // We note that we're in a keypress because we want some logic to
            // depend on this. For example, we don't want to send character events
            // like "a" via the input "commit" event if we're actively processing
            // a keypress because we'd lose access to the keycode information.
            //
            // We have to maintain some additional state here of whether we
            // were composing because different input methods call the callbacks
            // in different orders. For example, ibus calls commit THEN preedit
            // end but simple calls preedit end THEN commit.
            priv.in_keyevent = if (action == .release)
                .release
            else if (priv.im_composing)
                .composing
            else
                .not_composing;
            defer priv.in_keyevent = .false;

            // Pass the event through the input method which returns true if handled.
            // Confusingly, not all events handled by the input method result
            // in this returning true so we have to maintain some additional
            // state about whether we were composing or not to determine if
            // we should proceed with key encoding.
            //
            // Cases where the input method does not mark the event as handled:
            //
            // - If we change the input method via keypress while we have preedit
            //   text, the input method will commit the pending text but will not
            //   mark it as handled. We use the `.composing` state to detect
            //   this case.
            //
            // - If we switch input methods (i.e. via ctrl+shift with fcitx),
            //   the input method will handle the key release event but will not
            //   mark it as handled. I don't know any way to detect this case so
            //   it will result in a key event being sent to the key callback.
            //   For Kitty text encoding, this will result in modifiers being
            //   triggered despite being technically consumed. At the time of
            //   writing, both Kitty and Alacritty have the same behavior. I
            //   know of no way to fix this.
            const im_handled = priv.im_context.as(gtk.IMContext).filterKeypress(event) != 0;
            // log.warn("GTKIM: im_handled={} im_len={} im_composing={}", .{
            //     im_handled,
            //     self.im_len,
            //     self.im_composing,
            // });

            // If the input method handled the event, you would think we would
            // never proceed with key encoding for Ghostty but that is not the
            // case. Input methods will handle basic character encoding like
            // typing "a" and we want to associate that with the key event.
            // So we have to check additional state to determine if we exit.
            if (im_handled) {
                // If we are composing then we're in a preedit state and do
                // not want to encode any keys. For example: type a deadkey
                // such as single quote on a US international keyboard layout.
                if (priv.im_composing) return true;

                // If we were composing and now we're not, it means that we committed
                // the text. We also don't want to encode a key event for this.
                // Example: enable Japanese input method, press "konn" and then
                // press enter. The final enter should not be encoded and "konn"
                // (in hiragana) should be written as "こん".
                if (priv.in_keyevent == .composing) return true;

                // Not composing and our input method buffer is empty. This could
                // mean that the input method reacted to this event by activating
                // an onscreen keyboard or something equivalent. We don't know.
                // But the input method handled it and didn't give us text so
                // we will just assume we should not encode this. This handles a
                // real scenario when ibus starts the emoji input method
                // (super+.).
                if (priv.im_len == 0) return true;
            }

            // At this point, for the sake of explanation of internal state:
            // it is possible that im_len > 0 and im_composing == false. This
            // means that we received a commit event from the input method that
            // we want associated with the key event. This is common: its how
            // basic character translation for simple inputs like "a" work.
        }

        // We always reset the length of the im buffer. There's only one scenario
        // we reach this point with im_len > 0 and that's if we received a commit
        // event from the input method. We don't want to keep that state around
        // since we've handled it here.
        defer priv.im_len = 0;

        // Get the keyvals for this event.
        const keyval_unicode = gdk.keyvalToUnicode(keyval);
        const keyval_unicode_unshifted: u21 = gtk_key.keyvalUnicodeUnshifted(
            priv.render_surface.as(gtk.Widget),
            key_event,
            keycode,
        );

        // We want to get the physical unmapped key to process physical keybinds.
        // (These are keybinds explicitly marked as requesting physical mapping).
        const physical_key = keycode: {
            const w3c_key: input.Key = w3c: for (input.keycodes.entries) |entry| {
                if (entry.native == keycode) break :w3c entry.key;
            } else .unidentified;

            break :keycode gtk_key.remapKey(
                w3c_key,
                keyval,
                key_event.isModifier() != 0,
            );
        };

        // Get our modifier for the event
        const mods: input.Mods = gtk_key.eventMods(
            event,
            physical_key,
            gtk_mods,
            action,
            Application.default().winproto(),
        );

        // Get our consumed modifiers
        const consumed_mods: input.Mods = consumed: {
            const T = @typeInfo(gdk.ModifierType);
            std.debug.assert(T.@"struct".layout == .@"packed");
            const I = T.@"struct".backing_integer.?;

            const masked = @as(I, @bitCast(key_event.getConsumedModifiers())) & @as(I, gdk.MODIFIER_MASK);
            break :consumed gtk_key.translateMods(@bitCast(masked));
        };

        // log.debug("key pressed key={} keyval={x} physical_key={} composing={} text_len={} mods={}", .{
        //     key,
        //     keyval,
        //     physical_key,
        //     priv.im_composing,
        //     priv.im_len,
        //     mods,
        // });

        // If we have no UTF-8 text, we try to convert our keyval to
        // a text value. We have to do this because GTK will not process
        // "Ctrl+Shift+1" (on US keyboards) as "Ctrl+!" but instead as "".
        // But the keyval is set correctly so we can at least extract that.
        if (priv.im_len == 0 and keyval_unicode > 0) im: {
            if (std.math.cast(u21, keyval_unicode)) |cp| {
                // We don't want to send control characters as IM
                // text. Control characters are handled already by
                // the encoder directly.
                if (cp < 0x20) break :im;

                if (std.unicode.utf8Encode(cp, &priv.im_buf)) |len| {
                    priv.im_len = len;
                } else |_| {}
            }
        }

        // Invoke the core Ghostty logic to handle this input.
        const surface = priv.core_surface orelse return false;
        const effect = surface.keyCallback(.{
            .action = action,
            .key = physical_key,
            .mods = mods,
            .consumed_mods = consumed_mods,
            .composing = priv.im_composing,
            .utf8 = priv.im_buf[0..priv.im_len],
            .unshifted_codepoint = keyval_unicode_unshifted,
        }) catch |err| {
            log.err("error in key callback err={}", .{err});
            return false;
        };

        switch (effect) {
            .closed => return true,
            .ignored => {},
            .consumed => if (action == .press or action == .repeat) {
                // If we were in the composing state then we reset our context.
                // We do NOT want to reset if we're not in the composing state
                // because there is other IME state that we want to preserve,
                // such as quotation mark ordering for Chinese input.
                if (priv.im_composing) {
                    priv.im_context.as(gtk.IMContext).reset();
                    surface.preeditCallback(null) catch {};
                }

                // Bell stops ringing when any key is pressed that is used by
                // the core in any way.
                self.setBellRinging(false);

                return true;
            },
        }

        return false;
    }

    /// Prompt for a manual title change for the surface.
    pub fn promptTitle(self: *Self) void {
        const priv = self.private();
        const dialog = TitleDialog.new(.surface, priv.title_override orelse priv.title);
        _ = TitleDialog.signals.set.connect(
            dialog,
            *Self,
            titleDialogSet,
            self,
            .{},
        );

        dialog.present(self.as(gtk.Widget));
    }

    /// Scale x/y by the GDK device scale.
    fn scaledCoordinates(
        self: *Self,
        x: f64,
        y: f64,
    ) struct { x: f64, y: f64 } {
        const widget = self.private().render_surface;
        const scale_factor = scale_util.widgetSurfaceScale(widget.as(gtk.Widget));

        return .{
            .x = x * scale_factor,
            .y = y * scale_factor,
        };
    }

    //---------------------------------------------------------------
    // Libghostty Callbacks

    pub fn close(self: *Self) void {
        signals.@"close-request".impl.emit(
            self,
            null,
            .{},
            null,
        );
    }

    pub fn childExited(
        self: *Self,
        data: apprt.surface.Message.ChildExited,
    ) bool {
        // Keep our property up to date for anyone listening.
        const priv = self.private();
        priv.child_exited = true;
        self.as(gobject.Object).notifyByPspec(
            properties.@"child-exited".impl.param_spec,
        );

        priv.child_exited_overlay.setData(&data);
        return true;
    }

    pub fn getContentScale(self: *Self) apprt.ContentScale {
        const priv = self.private();
        const widget = priv.render_surface.as(gtk.Widget);

        const gtk_scale: f32 = scale: {
            const surface_scale = scale_util.widgetSurfaceScale(widget);
            if (surface_scale <= 0) {
                logWarnOnce("widget surface scale was non-positive: {d}", .{surface_scale});
                break :scale 1.0;
            }
            break :scale @floatCast(surface_scale);
        };

        // Also scale using font-specific DPI, which is often exposed to the user
        // via DE accessibility settings (see https://docs.gtk.org/gtk4/class.Settings.html).
        const xft_dpi_scale = xft_scale: {
            // gtk-xft-dpi is font DPI multiplied by 1024. See
            // https://docs.gtk.org/gtk4/property.Settings.gtk-xft-dpi.html
            const gtk_xft_dpi = gsettings.get(.@"gtk-xft-dpi") orelse {
                logWarnOnce("gtk-xft-dpi was not set, using default value", .{});
                break :xft_scale 1.0;
            };

            // Use a value of 1.0 for the XFT DPI scale if the setting is <= 0
            // See:
            // https://gitlab.gnome.org/GNOME/libadwaita/-/commit/a7738a4d269bfdf4d8d5429ca73ccdd9b2450421
            // https://gitlab.gnome.org/GNOME/libadwaita/-/commit/9759d3fd81129608dd78116001928f2aed974ead
            if (gtk_xft_dpi <= 0) {
                // -1 is a valid value which specifies default scale.
                // https://docs.gtk.org/gtk4/property.Settings.gtk-xft-dpi.html
                if (gtk_xft_dpi != -1) {
                    logWarnOnce("gtk-xft-dpi has invalid value ({}), using default", .{gtk_xft_dpi});
                }
                break :xft_scale 1.0;
            }

            // As noted above gtk-xft-dpi is multiplied by 1024, so we divide by
            // 1024, then divide by the default value (96) to derive a scale. Note
            // gtk-xft-dpi can be fractional, so we use floating point math here.
            const xft_dpi: f32 = @as(f32, @floatFromInt(gtk_xft_dpi)) / 1024.0;
            break :xft_scale xft_dpi / 96.0;
        };

        const scale = gtk_scale * xft_dpi_scale;
        return .{ .x = scale, .y = scale };
    }

    pub fn getSize(self: *Self) apprt.SurfaceSize {
        const priv = self.private();
        // By the time this is called, we should be in a widget tree.
        // This should not be called before that. We ensure this by initializing
        // the surface in `renderSurfaceResize`. This is VERY important because
        // it avoids the pty having an incorrect initial size.
        assert(priv.size.width >= 0 and priv.size.height >= 0);
        return priv.size;
    }

    pub fn getCursorPos(self: *Self) apprt.CursorPos {
        return self.private().cursor_pos;
    }

    pub fn defaultTermioEnv(self: *Self) !std.process.Environ.Map {
        const app = Application.default();
        const alloc = app.allocator();
        var env = if (internal_os.isFlatpak())
            std.process.Environ.Map.init(alloc)
        else
            try global.environMap();
        errdefer env.deinit();

        if (app.savedLanguage()) |language| {
            try env.put("LANG", language);
        } else {
            _ = env.orderedRemove("LANG");
        }

        // Don't leak these GTK environment variables to child processes.
        _ = env.orderedRemove("GDK_DEBUG");
        _ = env.orderedRemove("GDK_DISABLE");
        _ = env.orderedRemove("GSK_RENDERER");

        // Remove some environment variables that are set when Ghostty is launched
        // from a `.desktop` file, by D-Bus activation, or systemd.
        _ = env.orderedRemove("GIO_LAUNCHED_DESKTOP_FILE");
        _ = env.orderedRemove("GIO_LAUNCHED_DESKTOP_FILE_PID");
        _ = env.orderedRemove("DBUS_STARTER_ADDRESS");
        _ = env.orderedRemove("DBUS_STARTER_BUS_TYPE");
        _ = env.orderedRemove("INVOCATION_ID");
        _ = env.orderedRemove("JOURNAL_STREAM");
        _ = env.orderedRemove("NOTIFY_SOCKET");

        // Unset environment varies set by snaps if we're running in a snap.
        // This allows Ghostty to further launch additional snaps.
        if (comptime build_config.snap) {
            if (env.get("SNAP") != null) try filterSnapPaths(
                alloc,
                &env,
            );
        }

        // This is a hack because it ties ourselves (optionally) to the
        // Window class. The right solution we should do is emit a signal
        // here where the handler can modify our EnvMap, but boxing the
        // EnvMap is a bit annoying so I'm punting it.
        if (ext.getAncestor(Window, self.as(gtk.Widget))) |window| {
            try window.winproto().addSubprocessEnv(&env);

            if (window.isQuickTerminal()) {
                try env.put("GHOSTTY_QUICK_TERMINAL", "1");
            }
        }

        return env;
    }

    /// Filter out environment variables that start with forbidden prefixes.
    fn filterSnapPaths(gpa: std.mem.Allocator, env_map: *std.process.Environ.Map) !void {
        comptime assert(build_config.snap);

        const snap_vars = [_][]const u8{
            "SNAP",
            "SNAP_USER_COMMON",
            "SNAP_USER_DATA",
            "SNAP_DATA",
            "SNAP_COMMON",
        };

        // Use an arena because everything in this function is temporary.
        var arena = std.heap.ArenaAllocator.init(gpa);
        defer arena.deinit();
        const alloc = arena.allocator();

        var env_to_remove: std.ArrayList([]const u8) = .empty;
        var env_to_update: std.ArrayList(struct {
            key: []const u8,
            value: []const u8,
        }) = .empty;

        var it = env_map.iterator();
        while (it.next()) |entry| {
            const key = entry.key_ptr.*;
            const value = entry.value_ptr.*;

            // Ignore fields we set ourself
            if (std.mem.eql(u8, key, "TERMINFO")) continue;
            if (std.mem.startsWith(u8, key, "GHOSTTY")) continue;

            // Any env var starting with SNAP must be removed
            if (std.mem.startsWith(u8, key, "SNAP_")) {
                try env_to_remove.append(alloc, key);
                continue;
            }

            var filtered_paths: std.ArrayList([]const u8) = .empty;
            var modified = false;
            var paths = std.mem.splitAny(u8, value, ":");
            while (paths.next()) |path| {
                var include = true;
                for (snap_vars) |k| if (env_map.get(k)) |snap_path| {
                    if (snap_path.len == 0) continue;
                    if (std.mem.startsWith(u8, path, snap_path)) {
                        include = false;
                        modified = true;
                        break;
                    }
                };
                if (include) try filtered_paths.append(alloc, path);
            }

            if (modified) {
                if (filtered_paths.items.len > 0) {
                    const new_value = try std.mem.join(alloc, ":", filtered_paths.items);
                    try env_to_update.append(alloc, .{ .key = key, .value = new_value });
                } else {
                    try env_to_remove.append(alloc, key);
                }
            }
        }

        for (env_to_update.items) |item| try env_map.put(
            item.key,
            item.value,
        );
        for (env_to_remove.items) |key| _ = env_map.orderedRemove(key);
    }

    /// A change in drops onto the terminal from the program accepting them.
    pub fn dndDropEvent(self: *Self, ev: *const terminal.dnd.DropEvent) void {
        Dnd.dropEvent(self, ev);
    }

    /// A change in the drag the program offers out of the terminal.
    pub fn dndDragEvent(self: *Self, ev: *const terminal.dnd.DragEvent) void {
        Dnd.dragEvent(self, ev);
    }

    /// Ask the program for the data of an offered MIME type a drop
    /// target wants. False if the program can't be asked.
    pub fn dndDragRequest(self: *Self, index: u32) bool {
        const surface = self.private().core_surface orelse return false;
        surface.dndDragInput(.{ .accepted = index }) catch {};
        surface.dndDragInput(.{ .request_data = index }) catch return false;
        return true;
    }

    pub fn clipboardRequest(
        self: *Self,
        clipboard_type: apprt.Clipboard,
        state: apprt.ClipboardRequest,
    ) !apprt.ClipboardReadResult {
        return try Clipboard.request(
            self,
            clipboard_type,
            state,
        );
    }

    pub fn setClipboard(
        self: *Self,
        clipboard_type: apprt.Clipboard,
        contents: []const apprt.ClipboardContent,
        confirm: bool,
    ) void {
        Clipboard.set(
            self,
            clipboard_type,
            contents,
            confirm,
        );
    }

    /// Focus this surface. This properly focuses the input part of
    /// our surface.
    pub fn grabFocus(self: *Self) void {
        // Focus the surface, not the render surface, since the surface is
        // what screen readers read.
        _ = self.as(gtk.Widget).grabFocus();
    }

    pub fn sendDesktopNotification(self: *Self, title: [:0]const u8, body: [:0]const u8) void {
        const app = Application.default();
        const priv: *Private = self.private();

        if (priv.core_surface == null) {
            log.warn("can't send notification because there is no core surface", .{});
            return;
        }

        priv.desktop_notifications.send(
            app.allocator(),
            priv.focused,
            title,
            body,
        );
    }

    fn clearDesktopNotifications(self: *Self) void {
        const app = Application.default();
        self.private().desktop_notifications.clear(app.allocator());
    }

    pub fn renderDeviceOptions(self: *Self) !renderer.Device.Options {
        switch (build_config.renderer) {
            .opengl => {
                const gtk_native = self.as(gtk.Widget).getNative() orelse return .{};
                const gdk_surface = gtk_native.getSurface() orelse return .{};
                const gdk_display = gdk_surface.getDisplay();

                if (comptime build_options.wayland) {
                    const gdk_wayland = @import("gdk_wayland");
                    if (gobject.ext.cast(gdk_wayland.WaylandDisplay, gdk_display)) |wl| {
                        return .{ .display = @ptrCast(wl.getEglDisplay()) };
                    }
                }
                if (comptime build_options.x11) {
                    const gdk_x11 = @import("gdk_x11");
                    if (gobject.ext.cast(gdk_x11.X11Display, gdk_display)) |x| {
                        return .{ .display = @ptrCast(x.getEglDisplay()) };
                    }
                }
                return .{};
            },
            .metal => comptime unreachable,
        }
    }

    //---------------------------------------------------------------
    // Virtual Methods

    fn init(self: *Self, _: *Class) callconv(.c) void {
        const widget = self.as(gtk.Widget);

        gtk.Widget.initTemplate(widget);

        // Initialize our actions
        self.initActionMap();

        const priv: *Private = self.private();

        // Initialize some private fields so they aren't undefined
        priv.core_surface = null;
        priv.rt_surface = .{ .surface = self };
        priv.precision_scroll = false;
        priv.cursor_pos = .{ .x = 0, .y = 0 };
        priv.mouse_shape = .text;
        priv.mouse_hidden = false;
        priv.focused = true;
        priv.mapped = false;
        priv.size = .{ .width = 0, .height = 0 };
        priv.vadj_signal_group = null;
        priv.desktop_notifications = .{};
        priv.a11y = .{};
        priv.scanner_source = null;
        priv.last_pgrp = 0;
        priv.border_overlay_color = null;

        // If our configuration is null then we get the configuration
        // from the application.
        if (priv.config == null) {
            const app = Application.default();
            priv.config = app.getConfig();
        }

        // Setup our input method state
        priv.in_keyevent = .false;
        priv.im_composing = false;
        priv.im_len = 0;

        // Read GTK primary paste setting
        priv.gtk_enable_primary_paste = gsettings.get(.@"gtk-enable-primary-paste") orelse true;

        // Set up to handle items being dropped on our surface. Files can be dropped
        // from Nautilus and strings can be dropped from many programs. The order
        // of these types matter.
        var drop_target_types = [_]gobject.Type{
            gdk.FileList.getGObjectType(),
            gio.File.getGObjectType(),
            gobject.ext.types.string,
        };
        priv.drop_target.setGtypes(&drop_target_types, drop_target_types.len);

        // Also have to set up the surface drop target to accept other surfaces
        // (in particular, their surface IDs)
        var surface_drop_target_types = [_]gobject.Type{
            gobject.ext.types.uint64,
        };
        priv.surface_drop_target.setGtypes(
            &surface_drop_target_types,
            surface_drop_target_types.len,
        );

        // Setup properties we can't set from our Blueprint file.
        priv.cursor_name = "text";
        priv.render_surface.as(gtk.Widget).setCursorFromName("text");
        priv.drag_handle.setCursorFromName("grab");

        // Initialize our config
        self.propConfig(undefined, null);
    }

    fn initActionMap(self: *Self) void {
        const priv: *Private = self.private();

        const actions = [_]ext.actions.Action(Self){
            .init(
                "prompt-title",
                actionPromptTitle,
                null,
            ),
            .initStateful(
                "notify-on-next-command-finish",
                actionNotifyOnNextCommandFinish,
                null,
                glib.Variant.newBoolean(@intFromBool(false)),
            ),
        };

        priv.action_group = ext.actions.addAsGroup(Self, self, "surface", &actions);
    }

    fn dispose(self: *Self) callconv(.c) void {
        const priv = self.private();

        self.clearDesktopNotifications();
        Dnd.deinit(self);

        if (priv.config) |v| {
            v.unref();
            priv.config = null;
        }

        if (priv.is_split_binding) |binding| {
            binding.unbind();
            binding.unref();
            priv.is_split_binding = null;
        }

        if (priv.vadj_signal_group) |group| {
            group.setTarget(null);
            group.as(gobject.Object).unref();
            priv.vadj_signal_group = null;
        }

        if (priv.hadj) |v| {
            v.as(gobject.Object).unref();
            priv.hadj = null;
        }

        if (priv.vadj) |v| {
            v.as(gobject.Object).unref();
            priv.vadj = null;
        }

        if (priv.progress_bar_timer) |timer| {
            if (glib.Source.remove(timer) == 0) {
                log.warn("unable to remove progress bar timer", .{});
            }
            priv.progress_bar_timer = null;
        }

        if (priv.idle_rechild) |v| {
            if (glib.Source.remove(v) == 0) {
                log.warn("unable to remove idle source", .{});
            }
            priv.idle_rechild = null;
        }

        if (priv.idle_cursor) |v| {
            if (glib.Source.remove(v) == 0) {
                log.warn("unable to remove idle cursor source", .{});
            }
            priv.idle_cursor = null;
        }

        if (priv.pending_horizontal_scroll_reset) |v| {
            if (glib.Source.remove(v) == 0) {
                log.warn("unable to remove pending horizontal scroll reset source", .{});
            }
            priv.pending_horizontal_scroll_reset = null;
        }

        if (priv.scanner_source) |v| {
            if (glib.Source.remove(v) == 0) {
                log.warn("unable to remove idle source", .{});
            }
            priv.scanner_source = null;
        }

        // This works around a GTK double-free bug where if you bind
        // to a top-level template child, it frees twice if the widget is
        // also the root child of the template. By unsetting the child here,
        // we avoid the double-free.
        self.as(adw.Bin).setChild(null);

        gtk.Widget.disposeTemplate(
            self.as(gtk.Widget),
            getGObjectType(),
        );

        gobject.Object.virtual_methods.dispose.call(
            Class.parent,
            self.as(Parent),
        );
    }

    fn finalize(self: *Self) callconv(.c) void {
        const alloc = Application.default().allocator();
        const priv = self.private();
        if (priv.core_surface) |v| {
            // Remove ourselves from the list of known surfaces in the app.
            // We do this before deinit in case a callback triggers
            // searching for this surface.
            Application.default().core().deleteSurface(self.rt());
            Application.default().programStatusSurfaceRemoved(self);

            // NOTE: We must deinit the surface in the finalize call and NOT
            // the dispose call because the inspector widget relies on this
            // behavior with a weakRef to properly deactivate.

            // Deinit the surface
            v.deinit();
            alloc.destroy(v);

            priv.core_surface = null;
        }
        if (priv.mouse_hover_url) |v| {
            glib.free(@ptrCast(@constCast(v)));
            priv.mouse_hover_url = null;
        }
        if (priv.default_size) |v| {
            ext.boxedFree(Size, v);
            priv.default_size = null;
        }
        if (priv.font_size_request) |v| {
            glib.ext.destroy(v);
            priv.font_size_request = null;
        }
        if (priv.min_size) |v| {
            ext.boxedFree(Size, v);
            priv.min_size = null;
        }
        if (priv.pwd) |v| {
            glib.free(@ptrCast(@constCast(v)));
            priv.pwd = null;
        }
        if (priv.title) |v| {
            glib.free(@ptrCast(@constCast(v)));
            priv.title = null;
        }
        if (priv.title_override) |v| {
            glib.free(@ptrCast(@constCast(v)));
            priv.title_override = null;
        }
        if (priv.overrides.command) |c| {
            c.deinit(alloc);
            priv.overrides.command = null;
        }
        if (priv.overrides.working_directory) |wd| {
            alloc.free(wd);
            priv.overrides.working_directory = null;
        }

        // Clean up key sequence and key table state
        for (priv.key_sequence.items) |s| alloc.free(s);
        priv.key_sequence.deinit(alloc);
        for (priv.key_tables.items) |s| alloc.free(s);
        priv.key_tables.deinit(alloc);

        priv.desktop_notifications.deinit(alloc);
        priv.a11y.deinit(alloc);

        gobject.Object.virtual_methods.finalize.call(
            Class.parent,
            self.as(Parent),
        );
    }

    fn snapshot(self: *Self, snap: *gtk.Snapshot) callconv(.c) void {
        const priv = self.private();

        const blur = blur: {
            // Native GTK blur is only available since GTK 4.23.3
            if (gtk_version.runtimeUntil(4, 23, 3)) break :blur null;
            const config = priv.config orelse break :blur null;

            break :blur switch (config.get().@"background-blur") {
                .radius => |v| @as(f32, v),
                .true, .@"macos-glass-regular", .@"macos-glass-clear" => 20.0,
                .false => null,
            };
        };

        if (blur) |b| blur: {
            // pushCopy and appendPaste are only supported since 4.22.
            // These two functions are crucial for the blur function
            // and it cannot be implemented otherwise, so if you compile
            // Ghostty on an older GTK version, you won't get blur.
            // Sorry.
            if (comptime !gtk_version.atLeast(4, 22, 0)) break :blur;

            const width = self.as(gtk.Widget).getWidth();
            const height = self.as(gtk.Widget).getHeight();

            // Push the current render state (background)
            // to be appended below
            snap.pushCopy();
            defer snap.pop();

            // Apply blur to the copied background
            snap.pushBlur(b);
            defer snap.pop();

            snap.appendPaste(&.{
                .f_origin = .{ .f_x = 0, .f_y = 0 },
                .f_size = .{
                    .f_width = @floatFromInt(width),
                    .f_height = @floatFromInt(height),
                },
            }, 0);
        }

        // Draw the children normally
        gtk.Widget.virtual_methods.snapshot.call(
            Class.parent,
            self.as(Parent),
            snap,
        );
    }

    //---------------------------------------------------------------
    // Properties

    /// Returns the title property without a copy.
    pub fn getTitle(self: *Self) ?[:0]const u8 {
        return self.private().title;
    }

    /// Returns the effective title: the user-overridden title if set,
    /// otherwise the terminal-set title.
    pub fn getEffectiveTitle(self: *Self) ?[:0]const u8 {
        const priv = self.private();
        return priv.title_override orelse priv.title;
    }

    /// Copies the effective title to the clipboard.
    pub fn copyTitleToClipboard(self: *Self) bool {
        const title = self.getEffectiveTitle() orelse return false;
        if (title.len == 0) return false;
        self.setClipboard(.standard, &.{.{
            .mime = "text/plain",
            .data = title,
        }}, false);
        return true;
    }

    /// Set the title for this surface, copies the value. This should always
    /// be the title as set by the terminal program, not any manually set
    /// title. For manually set titles see `setTitleOverride`.
    pub fn setTitle(self: *Self, title: ?[:0]const u8) void {
        const priv = self.private();
        if (priv.title) |v| glib.free(@ptrCast(@constCast(v)));
        priv.title = null;
        if (title) |v| priv.title = glib.ext.dupeZ(u8, v);
        self.as(gobject.Object).notifyByPspec(properties.title.impl.param_spec);
    }

    /// Overridden title. This will be generally be shown over the title
    /// unless this is unset (null).
    pub fn setTitleOverride(self: *Self, title: ?[:0]const u8) void {
        const priv = self.private();
        if (priv.title_override) |v| glib.free(@ptrCast(@constCast(v)));
        priv.title_override = null;
        if (title) |v| priv.title_override = glib.ext.dupeZ(u8, v);
        self.as(gobject.Object).notifyByPspec(properties.@"title-override".impl.param_spec);
    }

    /// Returns the pwd property without a copy.
    pub fn getPwd(self: *Self) ?[:0]const u8 {
        return self.private().pwd;
    }

    /// Set the pwd for this surface, copies the value.
    pub fn setPwd(self: *Self, pwd: ?[:0]const u8) void {
        const priv = self.private();
        if (priv.pwd) |v| glib.free(@ptrCast(@constCast(v)));
        priv.pwd = null;
        if (pwd) |v| priv.pwd = glib.ext.dupeZ(u8, v);
        self.as(gobject.Object).notifyByPspec(properties.pwd.impl.param_spec);
    }

    /// Returns the focus state of this surface.
    pub fn getFocused(self: *Self) bool {
        return self.private().focused;
    }

    /// Returns true if the GLArea of this surface is mapped.
    pub fn getMapped(self: *Self) bool {
        return self.private().mapped;
    }

    /// Change the configuration for this surface.
    pub fn setConfig(self: *Self, config: *Config) void {
        const priv = self.private();
        if (priv.config) |c| c.unref();
        priv.config = config.ref();
        self.as(gobject.Object).notifyByPspec(properties.config.impl.param_spec);
    }

    /// Return the default size, if set.
    pub fn getDefaultSize(self: *Self) ?*Size {
        const priv = self.private();
        return priv.default_size;
    }

    /// Set the default size for a window that contains this surface.
    /// This is up to the embedding widget to respect this. Generally, only
    /// the first surface in a window respects this.
    pub fn setDefaultSize(self: *Self, size: Size) void {
        const priv = self.private();
        if (priv.default_size) |v| ext.boxedFree(
            Size,
            v,
        );
        priv.default_size = ext.boxedCopy(
            Size,
            &size,
        );
        self.as(gobject.Object).notifyByPspec(properties.@"default-size".impl.param_spec);
    }

    /// Estimate and set the initial window size from config and font metrics.
    /// This can be called before the core surface exists to set up the window
    /// size before presenting. This is an estimate because it does not take
    /// into account any padding that may need to be added to the window.
    pub fn estimateInitialSize(self: *Self) void {
        const priv: *Private = self.private();
        const config_obj = priv.config orelse return;
        const config = config_obj.get();

        // Both dimensions must be configured
        if (config.@"window-height" <= 0 or config.@"window-width" <= 0) return;

        const app = Application.default();
        const alloc = app.allocator();

        // Get content scale and compute DPI
        const content_scale = self.getContentScale();
        const x_dpi = content_scale.x * font.face.default_dpi;
        const y_dpi = content_scale.y * font.face.default_dpi;

        const font_size: font.face.DesiredSize = .{
            .points = config.@"font-size",
            .xdpi = @intFromFloat(@round(x_dpi)),
            .ydpi = @intFromFloat(@round(y_dpi)),
        };

        // Get font grid for cell metrics
        var derived_config = font.SharedGridSet.DerivedConfig.init(alloc, config) catch return;
        defer derived_config.deinit();

        const font_grid_key, const font_grid = app.core().font_grid_set.ref(
            &derived_config,
            font_size,
        ) catch return;
        defer app.core().font_grid_set.deref(font_grid_key);

        const cell = font_grid.cellSize();

        const width = @max(CoreSurface.min_window_width_cells, config.@"window-width") * cell.width;
        const height = @max(CoreSurface.min_window_height_cells, config.@"window-height") * cell.height;
        const width_f32: f32 = @floatFromInt(width);
        const height_f32: f32 = @floatFromInt(height);

        const final_width: u32 = @intFromFloat(@ceil(width_f32 / content_scale.x));
        const final_height: u32 = @intFromFloat(@ceil(height_f32 / content_scale.y));

        self.setDefaultSize(.{ .width = final_width, .height = final_height });
    }

    /// Get the key sequence list. Full transfer.
    fn getKeySequence(self: *Self) ?*ext.StringList {
        const priv = self.private();
        const alloc = Application.default().allocator();
        return ext.StringList.create(alloc, priv.key_sequence.items) catch null;
    }

    /// Get the key table list. Full transfer.
    fn getKeyTable(self: *Self) ?*ext.StringList {
        const priv = self.private();
        const alloc = Application.default().allocator();
        return ext.StringList.create(alloc, priv.key_tables.items) catch null;
    }

    /// Return the smallest size, in logical pixels, that this surface can
    /// be resized to within a split.
    pub fn getSplitMinSize(self: *Self) Size {
        return self.private().split_min_size;
    }

    /// Set the size of a cell, in pixels. This determines the smallest size
    /// that this surface can be resized to within a split, so that a split
    /// is never so small that none of its terminal is visible.
    pub fn setCellSize(self: *Self, width: u32, height: u32) void {
        self.private().cell_size = .{ .width = width, .height = height };
        self.syncSplitMinSize();
    }

    /// Update the smallest size that this surface can be resized to within
    /// a split, from the cell size and the window padding.
    fn syncSplitMinSize(self: *Self) void {
        const priv = self.private();
        const cell_size = priv.cell_size orelse return;
        const config_obj = priv.config orelse return;
        const config = config_obj.get();

        // The cell size is in pixels but widget sizes are in logical pixels.
        const content_scale = self.getContentScale();
        const width_f32: f32 = @floatFromInt(cell_size.width);
        const height_f32: f32 = @floatFromInt(cell_size.height);
        const cell_width: u32 = @intFromFloat(@ceil(width_f32 / content_scale.x));
        const cell_height: u32 = @intFromFloat(@ceil(height_f32 / content_scale.y));

        // Padding is in points, and is rounded down like scaledPadding in
        // the core surface.
        const padding = struct {
            fn logical(points: u32) u32 {
                const points_f32: f32 = @floatFromInt(points);
                return @intFromFloat(@floor(points_f32 * font.face.default_dpi / 72));
            }
        }.logical;
        const padding_x = config.@"window-padding-x";
        const padding_y = config.@"window-padding-y";

        priv.split_min_size = .{
            .width = cell_width +
                padding(padding_x.top_left) +
                padding(padding_x.bottom_right),
            .height = cell_height +
                padding(padding_y.top_left) +
                padding(padding_y.bottom_right),
        };

        if (ext.getAncestor(
            SurfaceScrolledWindow,
            self.as(gtk.Widget),
        )) |window| window.syncSplitMinSize();
    }

    /// Return the min size, if set.
    pub fn getMinSize(self: *Self) ?*Size {
        const priv = self.private();
        return priv.min_size;
    }

    /// Set the min size for a window that contains this surface.
    /// This is up to the embedding widget to respect this. Generally, only
    /// the first surface in a window respects this.
    pub fn setMinSize(self: *Self, size: Size) void {
        const priv = self.private();
        if (priv.min_size) |v| ext.boxedFree(
            Size,
            v,
        );
        priv.min_size = ext.boxedCopy(
            Size,
            &size,
        );
        self.as(gobject.Object).notifyByPspec(properties.@"min-size".impl.param_spec);
    }

    pub fn getMouseShape(self: *Self) terminal.MouseShape {
        return self.private().mouse_shape;
    }

    pub fn setMouseShape(self: *Self, shape: terminal.MouseShape) void {
        const priv = self.private();
        priv.mouse_shape = shape;
        self.as(gobject.Object).notifyByPspec(properties.@"mouse-shape".impl.param_spec);
    }

    pub fn getMouseHidden(self: *Self) bool {
        return self.private().mouse_hidden;
    }

    pub fn setMouseHidden(self: *Self, hidden: bool) void {
        const priv = self.private();
        priv.mouse_hidden = hidden;
        self.as(gobject.Object).notifyByPspec(properties.@"mouse-hidden".impl.param_spec);
    }

    pub fn setMouseHoverUrl(self: *Self, url: ?[:0]const u8) void {
        const priv = self.private();
        if (priv.mouse_hover_url) |v| glib.free(@ptrCast(@constCast(v)));
        priv.mouse_hover_url = null;
        if (url) |v| priv.mouse_hover_url = glib.ext.dupeZ(u8, v);
        self.as(gobject.Object).notifyByPspec(properties.@"mouse-hover-url".impl.param_spec);
    }

    pub fn getBellRinging(self: *Self) bool {
        return self.private().bell_ringing;
    }

    pub fn setBellRinging(self: *Self, ringing: bool) void {
        // Prevent duplicate change notifications if the signals we emit
        // in this function cause this state to change again.
        self.as(gobject.Object).freezeNotify();
        defer self.as(gobject.Object).thawNotify();

        // Logic around bell reaction happens on every event even if we're
        // already in the ringing state.
        if (ringing) {
            self.ringBell();
            // focus clears ringing state, so we should not change state to
            // ringing if we're already focused
            if (self.getFocused()) return;
        }

        // Property change only happens on actual state change
        const priv: *Private = self.private();
        if (priv.bell_ringing == ringing) return;
        priv.bell_ringing = ringing;
        self.setBorderColor();
        self.as(gobject.Object).notifyByPspec(properties.@"bell-ringing".impl.param_spec);
    }

    pub fn setError(self: *Self, v: bool) void {
        const priv = self.private();
        priv.@"error" = v;
        self.as(gobject.Object).notifyByPspec(properties.@"error".impl.param_spec);
    }

    pub fn setSearchActive(self: *Self, active: bool, needle: [:0]const u8) void {
        const priv = self.private();
        var value = gobject.ext.Value.newFrom(active);
        defer value.unset();
        gobject.Object.setProperty(
            priv.search_overlay.as(gobject.Object),
            SearchOverlay.properties.active.name,
            &value,
        );

        if (!std.mem.eql(u8, needle, "")) {
            priv.search_overlay.setSearchContents(needle);
        }

        if (active) {
            priv.search_overlay.grabFocus();
        }
    }

    pub fn setSearchTotal(self: *Self, total: ?usize) void {
        self.private().search_overlay.setSearchTotal(total);
    }

    pub fn setSearchSelected(self: *Self, selected: ?usize) void {
        self.private().search_overlay.setSearchSelected(selected);
    }

    fn propConfig(
        self: *Self,
        _: *gobject.ParamSpec,
        _: ?*anyopaque,
    ) callconv(.c) void {
        const priv = self.private();
        const config = if (priv.config) |c| c.get() else return;

        // A black offload background would hide content behind transparent terminals.
        priv.graphics_offload.setBlackBackground(@intFromBool(config.@"background-opacity" >= 1));

        // window-padding-x, window-padding-y
        self.syncSplitMinSize();

        // progress-style
        self.syncProgressBar();

        // resize-overlay-duration
        {
            const ms = config.@"resize-overlay-duration".asMilliseconds();
            var value = gobject.ext.Value.newFrom(ms);
            defer value.unset();
            gobject.Object.setProperty(
                priv.resize_overlay.as(gobject.Object),
                "duration",
                &value,
            );
        }

        // resize-overlay-position
        {
            const hv: struct {
                gtk.Align, // halign
                gtk.Align, // valign
            } = switch (config.@"resize-overlay-position") {
                .center => .{ .center, .center },
                .@"top-left" => .{ .start, .start },
                .@"top-right" => .{ .end, .start },
                .@"top-center" => .{ .center, .start },
                .@"bottom-left" => .{ .start, .end },
                .@"bottom-right" => .{ .end, .end },
                .@"bottom-center" => .{ .center, .end },
            };

            var halign = gobject.ext.Value.newFrom(hv[0]);
            defer halign.unset();
            var valign = gobject.ext.Value.newFrom(hv[1]);
            defer valign.unset();
            gobject.Object.setProperty(
                priv.resize_overlay.as(gobject.Object),
                "overlay-halign",
                &halign,
            );
            gobject.Object.setProperty(
                priv.resize_overlay.as(gobject.Object),
                "overlay-valign",
                &valign,
            );
        }
    }

    fn propError(
        self: *Self,
        _: *gobject.ParamSpec,
        _: ?*anyopaque,
    ) callconv(.c) void {
        const priv = self.private();
        if (priv.@"error") {
            // Ensure we have an opaque background. The window will NOT set
            // this if we have transparency set and we need an opaque
            // background for the error message to be readable.
            self.as(gtk.Widget).addCssClass("background");
        } else {
            // Regardless of transparency setting, we remove the background
            // CSS class from this widget. Parent widgets will set it
            // appropriately (see window.zig for example).
            self.as(gtk.Widget).removeCssClass("background");
        }

        // We need to set our child property on an idle tick, because the
        // error property can be triggered by signals that are in the middle
        // of widget mapping and changing our child during that time
        // results in a hard gtk crash.
        if (priv.idle_rechild == null) priv.idle_rechild = glib.idleAdd(
            onIdleRechild,
            self,
        );
    }

    fn onIdleRechild(ud: ?*anyopaque) callconv(.c) c_int {
        const self: *Self = @ptrCast(@alignCast(ud orelse return 0));
        const priv = self.private();
        priv.idle_rechild = null;
        if (priv.@"error") {
            self.as(adw.Bin).setChild(priv.error_page.as(gtk.Widget));
        } else {
            self.as(adw.Bin).setChild(priv.terminal_page.as(gtk.Widget));
        }
        return 0;
    }

    fn propMouseHoverUrl(
        self: *Self,
        _: *gobject.ParamSpec,
        _: ?*anyopaque,
    ) callconv(.c) void {
        const priv = self.private();
        const visible = if (priv.mouse_hover_url) |v| v.len > 0 else false;
        priv.url_left.as(gtk.Widget).setVisible(if (visible) 1 else 0);
    }

    fn propMouseHidden(
        self: *Self,
        _: *gobject.ParamSpec,
        _: ?*anyopaque,
    ) callconv(.c) void {
        self.queueCursorUpdate();
    }

    fn propMouseShape(
        self: *Self,
        _: *gobject.ParamSpec,
        _: ?*anyopaque,
    ) callconv(.c) void {
        self.queueCursorUpdate();
    }

    /// Update the render surface's cursor on the next idle tick.
    ///
    /// Programs can change the mouse shape many times in a single write,
    /// e.g. tmux toggles mouse reporting after every passthrough chunk of
    /// a Kitty graphics image, and every toggle changes the shape. Each
    /// cursor change is a request to the Wayland compositor, so applying
    /// them one by one can fill the socket buffer and GTK exits when it
    /// can't flush the display. Applying only the final shape on idle
    /// collapses a burst into at most one request.
    fn queueCursorUpdate(self: *Self) void {
        const priv = self.private();
        if (priv.idle_cursor == null) priv.idle_cursor = glib.idleAdd(
            onIdleCursor,
            self,
        );
    }

    fn onIdleCursor(ud: ?*anyopaque) callconv(.c) c_int {
        const self: *Self = @ptrCast(@alignCast(ud orelse return 0));
        const priv = self.private();
        priv.idle_cursor = null;

        const name: [:0]const u8 = if (priv.mouse_hidden) "none" else switch (priv.mouse_shape) {
            .default => "default",
            .help => "help",
            .pointer => "pointer",
            .context_menu => "context-menu",
            .progress => "progress",
            .wait => "wait",
            .cell => "cell",
            .crosshair => "crosshair",
            .text => "text",
            .vertical_text => "vertical-text",
            .alias => "alias",
            .copy => "copy",
            .no_drop => "no-drop",
            .move => "move",
            .not_allowed => "not-allowed",
            .grab => "grab",
            .grabbing => "grabbing",
            .all_scroll => "all-scroll",
            .col_resize => "col-resize",
            .row_resize => "row-resize",
            .n_resize => "n-resize",
            .e_resize => "e-resize",
            .s_resize => "s-resize",
            .w_resize => "w-resize",
            .ne_resize => "ne-resize",
            .nw_resize => "nw-resize",
            .se_resize => "se-resize",
            .sw_resize => "sw-resize",
            .ew_resize => "ew-resize",
            .ns_resize => "ns-resize",
            .nesw_resize => "nesw-resize",
            .nwse_resize => "nwse-resize",
            .zoom_in => "zoom-in",
            .zoom_out => "zoom-out",
        };

        // A burst usually ends on the shape it started with, so
        // there's often nothing to change.
        if (priv.cursor_name) |v| if (std.mem.eql(u8, v, name)) return 0;

        priv.cursor_name = name;
        priv.render_surface.as(gtk.Widget).setCursorFromName(name.ptr);
        return 0;
    }

    fn vadjValueChanged(adj: *gtk.Adjustment, self: *Self) callconv(.c) void {
        // This will trigger for every single pixel change in the adjustment,
        // but our core surface handles the noise from this so that identical
        // rows are cheap.
        const core_surface = self.core() orelse return;
        const row: usize = @intFromFloat(@round(adj.getValue()));
        _ = core_surface.performBindingAction(.{ .scroll_to_row = row }) catch |err| {
            log.err("error performing scroll_to_row action err={}", .{err});
        };
    }

    fn propVAdjustment(
        self: *Self,
        _: *gobject.ParamSpec,
        _: ?*anyopaque,
    ) callconv(.c) void {
        const priv = self.private();

        // When vadjustment is first set, we setup the signal group lazily.
        // This makes it so that if we don't use scrollbars, we never
        // pay the memory cost of this.
        const group: *gobject.SignalGroup = priv.vadj_signal_group orelse group: {
            const group = gobject.SignalGroup.new(gtk.Adjustment.getGObjectType());
            group.connect(
                "value-changed",
                @ptrCast(&vadjValueChanged),
                self,
            );

            priv.vadj_signal_group = group;
            break :group group;
        };

        // Setup our signal group target
        group.setTarget(if (priv.vadj) |v| v.as(gobject.Object) else null);
    }

    /// Handle bell features that need to happen every time a BEL is received
    /// Currently this is audio and system but this could change in the future.
    fn ringBell(self: *Self) void {
        // Emit the signal
        signals.bell.impl.emit(
            self,
            null,
            .{},
            null,
        );

        // Activate actions if they exist
        _ = self.as(gtk.Widget).activateAction("tab.ring-bell", null);
        _ = self.as(gtk.Widget).activateAction("win.ring-bell", null);
        _ = self.as(gtk.Widget).activateAction("app.ring-bell", null);
    }

    //---------------------------------------------------------------
    // Gtk.Scrollable interface implementation

    pub fn getHAdjustment(self: *Self) ?*gtk.Adjustment {
        return self.private().hadj;
    }

    pub fn setHAdjustment(self: *Self, adj_: ?*gtk.Adjustment) void {
        self.as(gobject.Object).freezeNotify();
        defer self.as(gobject.Object).thawNotify();
        self.as(gobject.Object).notifyByPspec(properties.hadjustment.impl.param_spec);

        const priv = self.private();
        if (priv.hadj) |old| {
            old.as(gobject.Object).unref();
            priv.hadj = null;
        }

        const adj = adj_ orelse return;
        _ = adj.as(gobject.Object).ref();
        priv.hadj = adj;
    }

    fn getHAdjustmentValue(self: *Self, value: *gobject.Value) void {
        gobject.ext.Value.set(value, self.getHAdjustment());
    }

    fn setHAdjustmentValue(self: *Self, value: *const gobject.Value) void {
        self.setHAdjustment(gobject.ext.Value.get(value, ?*gtk.Adjustment));
    }

    pub fn getVAdjustment(self: *Self) ?*gtk.Adjustment {
        return self.private().vadj;
    }

    pub fn setVAdjustment(self: *Self, adj_: ?*gtk.Adjustment) void {
        self.as(gobject.Object).freezeNotify();
        defer self.as(gobject.Object).thawNotify();
        self.as(gobject.Object).notifyByPspec(properties.vadjustment.impl.param_spec);

        const priv = self.private();

        if (priv.vadj) |old| {
            old.as(gobject.Object).unref();
            priv.vadj = null;
        }

        const adj = adj_ orelse return;
        _ = adj.as(gobject.Object).ref();
        priv.vadj = adj;
    }

    fn getVAdjustmentValue(self: *Self, value: *gobject.Value) void {
        gobject.ext.Value.set(value, self.getVAdjustment());
    }

    fn setVAdjustmentValue(self: *Self, value: *const gobject.Value) void {
        self.setVAdjustment(gobject.ext.Value.get(value, ?*gtk.Adjustment));
    }

    //---------------------------------------------------------------
    // Signal Handlers

    pub fn actionPromptTitle(
        _: *gio.SimpleAction,
        _: ?*glib.Variant,
        self: *Self,
    ) callconv(.c) void {
        const surface = self.core() orelse return;
        _ = surface.performBindingAction(.prompt_surface_title) catch |err| {
            log.warn("unable to perform prompt title action err={}", .{err});
        };
    }

    pub fn actionNotifyOnNextCommandFinish(
        action: *gio.SimpleAction,
        _: ?*glib.Variant,
        _: *Self,
    ) callconv(.c) void {
        const state = action.as(gio.Action).getState() orelse glib.Variant.newBoolean(@intFromBool(false));
        defer state.unref();
        const bool_variant_type = glib.ext.VariantType.newFor(bool);
        defer bool_variant_type.free();
        if (state.isOfType(bool_variant_type) == 0) return;
        const value = state.getBoolean() != 0;
        action.setState(glib.Variant.newBoolean(@intFromBool(!value)));
    }

    fn childExitedClose(
        _: *ChildExited,
        self: *Self,
    ) callconv(.c) void {
        // This closes the surface with no confirmation.
        self.close();
    }

    fn contextMenuClosed(
        _: *gtk.PopoverMenu,
        self: *Self,
    ) callconv(.c) void {
        // When the context menu closes, it moves focus back to the tab
        // bar if there are tabs. That's not correct. We need to grab it
        // on the surface.
        self.grabFocus();
    }

    fn inspectorWeakNotify(
        ud: ?*anyopaque,
        _: *gobject.Object,
    ) callconv(.c) void {
        const self: *Self = @ptrCast(@alignCast(ud orelse return));
        const priv = self.private();
        priv.inspector = null;
    }

    fn dtDrop(
        _: *gtk.DropTarget,
        value: *gobject.Value,
        _: f64,
        _: f64,
        self: *Self,
    ) callconv(.c) c_int {
        const alloc = Application.default().allocator();

        if (ext.gValueHolds(value, gdk.FileList.getGObjectType())) {
            var stream: std.Io.Writer.Allocating = .init(alloc);
            defer stream.deinit();

            var shell_escape_writer: internal_os.ShellEscapeWriter = .init(&stream.writer);
            const writer = &shell_escape_writer.writer;

            const list: ?*glib.SList = list: {
                const unboxed = value.getBoxed() orelse return 0;
                const fl: *gdk.FileList = @ptrCast(@alignCast(unboxed));
                break :list fl.getFiles();
            };
            defer if (list) |v| v.free();

            {
                var current: ?*glib.SList = list;
                while (current) |item| : (current = item.f_next) {
                    const file: *gio.File = @ptrCast(@alignCast(item.f_data orelse continue));
                    const path = file.getPath() orelse continue;
                    const slice = std.mem.span(path);
                    defer glib.free(path);

                    writer.writeAll(slice) catch |err| {
                        log.err("unable to write path to buffer: {}", .{err});
                        continue;
                    };
                    writer.writeAll("\n") catch |err| {
                        log.err("unable to write to buffer: {}", .{err});
                        continue;
                    };
                }
            }

            const string = stream.toOwnedSliceSentinel(0) catch |err| {
                log.err("unable to convert to a slice: {}", .{err});
                return 0;
            };
            defer alloc.free(string);
            Clipboard.paste(self, string);
            return 1;
        }

        if (ext.gValueHolds(value, gio.File.getGObjectType())) {
            const object = value.getObject() orelse return 0;
            const file = gobject.ext.cast(gio.File, object) orelse return 0;
            const path = file.getPath() orelse return 0;
            defer glib.free(path);
            var stream: std.Io.Writer.Allocating = .init(alloc);
            defer stream.deinit();

            var shell_escape_writer: internal_os.ShellEscapeWriter = .init(&stream.writer);
            const writer = &shell_escape_writer.writer;
            writer.writeAll(std.mem.span(path)) catch |err| {
                log.err("unable to write path to buffer: {}", .{err});
                return 0;
            };
            writer.writeAll("\n") catch |err| {
                log.err("unable to write to buffer: {}", .{err});
                return 0;
            };

            const string = stream.toOwnedSliceSentinel(0) catch |err| {
                log.err("unable to convert to a slice: {}", .{err});
                return 0;
            };
            defer alloc.free(string);
            Clipboard.paste(self, string);
            return 1;
        }

        if (ext.gValueHolds(value, gobject.ext.types.string)) {
            if (value.getString()) |string| {
                Clipboard.paste(self, std.mem.span(string));
            }
            return 1;
        }

        return 1;
    }

    fn ecKeyPressed(
        ec_key: *gtk.EventControllerKey,
        keyval: c_uint,
        keycode: c_uint,
        gtk_mods: gdk.ModifierType,
        self: *Self,
    ) callconv(.c) c_int {
        return @intFromBool(self.keyEvent(
            .press,
            ec_key,
            keyval,
            keycode,
            gtk_mods,
        ));
    }

    fn ecKeyReleased(
        ec_key: *gtk.EventControllerKey,
        keyval: c_uint,
        keycode: c_uint,
        state: gdk.ModifierType,
        self: *Self,
    ) callconv(.c) void {
        _ = self.keyEvent(
            .release,
            ec_key,
            keyval,
            keycode,
            state,
        );
    }

    fn ecFocusNotifyIsFocus(
        ec_focus: *gtk.EventControllerFocus,
        _: *gobject.ParamSpec,
        self: *Self,
    ) callconv(.c) void {
        self.updateFocus(ec_focus.isFocus() != 0);
    }

    fn updateFocus(self: *Self, focused: bool) void {
        const priv = self.private();
        priv.focused = focused;

        const ctx = priv.im_context.as(gtk.IMContext);
        if (focused) {
            self.updateImePosition();
            ctx.focusIn();
        } else {
            ctx.focusOut();
        }

        _ = glib.idleAddOnce(idleFocus, self.ref());
        self.as(gobject.Object).notifyByPspec(properties.focused.impl.param_spec);

        // Bell state and desktop notifications clear when we gain focus.
        if (focused) {
            self.setBellRinging(false);
            self.clearDesktopNotifications();
        }
    }

    /// The focus callback must be triggered on an idle loop source because
    /// there are actions within libghostty callbacks (such as showing close
    /// confirmation dialogs) that can trigger focus loss and cause a deadlock
    /// because the lock may be held during the callback.
    ///
    /// Userdata should be a `*Surface`. This will unref once.
    fn idleFocus(ud: ?*anyopaque) callconv(.c) void {
        const self: *Self = @ptrCast(@alignCast(ud orelse return));
        defer self.unref();

        const priv = self.private();
        const surface = priv.core_surface orelse return;
        surface.focusCallback(priv.focused) catch |err| {
            log.warn("error in focus callback err={}", .{err});
        };
    }

    fn gcMouseDown(
        gesture: *gtk.GestureClick,
        _: c_int,
        x: f64,
        y: f64,
        self: *Self,
    ) callconv(.c) void {
        const event = gesture.as(gtk.EventController).getCurrentEvent() orelse return;

        // Bell stops ringing if any mouse button is pressed.
        self.setBellRinging(false);

        // Get our surface. If we don't have one, ignore this.
        const priv = self.private();
        const core_surface = priv.core_surface orelse return;

        // If we don't have focus, grab it.
        const widget = self.as(gtk.Widget);
        const had_focus = widget.hasFocus() != 0;
        if (!had_focus) {
            _ = widget.grabFocus();
        }

        // Report the event
        const button = translateMouseButton(gesture.as(gtk.GestureSingle).getCurrentButton());

        // If this click is only transitioning split focus, suppress it so
        // it doesn't get forwarded to the terminal as a mouse event.
        if (!had_focus and button == .left) {
            priv.suppress_left_mouse_release = true;
            return;
        }

        if (button == .left) Dnd.press(self, gesture, x, y);

        if (button == .middle and
            !priv.gtk_enable_primary_paste and
            !core_surface.mouseReportingActive())
        {
            return;
        }

        const consumed = consumed: {
            const gtk_mods = event.getModifierState();
            const mods = gtk_key.translateMods(gtk_mods);
            break :consumed core_surface.mouseButtonCallback(
                .press,
                button,
                mods,
            ) catch |err| err: {
                log.warn("error in key callback err={}", .{err});
                break :err false;
            };
        };

        // If a right click isn't consumed, mouseButtonCallback selects the hovered
        // word and returns false. We can use this to handle the context menu
        // opening under normal scenarios.
        if (!consumed and button == .right) {
            signals.menu.impl.emit(
                self,
                null,
                .{},
                null,
            );

            const rect: gdk.Rectangle = .{
                .f_x = @intFromFloat(x),
                .f_y = @intFromFloat(y),
                .f_width = 1,
                .f_height = 1,
            };

            const popover = priv.context_menu.as(gtk.Popover);
            popover.setPointingTo(&rect);
            popover.popup();
        }
    }

    fn gcMouseUp(
        gesture: *gtk.GestureClick,
        _: c_int,
        _: f64,
        _: f64,
        self: *Self,
    ) callconv(.c) void {
        const event = gesture.as(gtk.EventController).getCurrentEvent() orelse return;

        const priv = self.private();
        const surface = priv.core_surface orelse return;
        const gtk_mods = event.getModifierState();
        const button = translateMouseButton(gesture.as(gtk.GestureSingle).getCurrentButton());
        if (button == .left) Dnd.release(self);

        if (button == .left and priv.suppress_left_mouse_release) {
            priv.suppress_left_mouse_release = false;
            return;
        }

        if (button == .middle and
            !priv.gtk_enable_primary_paste and
            !surface.mouseReportingActive())
        {
            return;
        }

        const mods = gtk_key.translateMods(gtk_mods);
        const consumed = surface.mouseButtonCallback(
            .release,
            button,
            mods,
        ) catch |err| {
            log.warn("error in key callback err={}", .{err});
            return;
        };

        // Trigger the on-screen keyboard if we have no selection,
        // and that the mouse event hasn't been intercepted by the callback.
        //
        // It's better to do this here rather than within the core callback
        // since we have direct access to the underlying gdk.Event here.
        if (!consumed and button == .left and !surface.hasSelection()) {
            if (!self.showOnScreenKeyboard(event)) {
                log.warn("failed to activate the on-screen keyboard", .{});
            }
        }
    }

    fn ecMouseMotion(
        ec: *gtk.EventControllerMotion,
        x: f64,
        y: f64,
        self: *Self,
    ) callconv(.c) void {
        const event = ec.as(gtk.EventController).getCurrentEvent() orelse return;
        const priv = self.private();

        const scaled = self.scaledCoordinates(x, y);
        const pos: apprt.CursorPos = .{
            .x = @floatCast(scaled.x),
            .y = @floatCast(scaled.y),
        };

        // There seem to be at least two cases where GTK issues a mouse motion
        // event without the cursor actually moving:
        // 1. GLArea is resized under the mouse. This has the unfortunate
        //    side effect of causing focus to potentially change when
        //    `focus-follows-mouse` is enabled.
        // 2. The window title is updated. This can cause the mouse to unhide
        //    incorrectly when hide-mouse-when-typing is enabled.
        // To prevent incorrect behavior, we'll only grab focus and
        // continue with callback logic if the cursor has actually moved.
        const is_cursor_still = @abs(priv.cursor_pos.x - pos.x) < 1 and
            @abs(priv.cursor_pos.y - pos.y) < 1;
        if (is_cursor_still) return;

        // If we don't have focus, and we want it, grab it.
        if (priv.config) |config| {
            const widget = self.as(gtk.Widget);
            if (widget.hasFocus() == 0 and
                config.get().@"focus-follows-mouse")
            {
                _ = widget.grabFocus();
            }
        }

        // Our pos changed, update
        priv.cursor_pos = pos;

        // Notify the callback
        if (priv.core_surface) |surface| {
            const gtk_mods = event.getModifierState();
            const mods = gtk_key.translateMods(gtk_mods);
            surface.cursorPosCallback(priv.cursor_pos, mods) catch |err| {
                log.warn("error in cursor pos callback err={}", .{err});
            };
        }
    }

    fn ecMouseLeave(
        ec_motion: *gtk.EventControllerMotion,
        self: *Self,
    ) callconv(.c) void {
        const event = ec_motion.as(gtk.EventController).getCurrentEvent() orelse return;

        // Get our modifiers
        const priv = self.private();
        if (priv.core_surface) |surface| {
            // If we have a core surface then we can send the cursor pos
            // callback with an invalid position to indicate the mouse left.
            const gtk_mods = event.getModifierState();
            const mods = gtk_key.translateMods(gtk_mods);
            surface.cursorPosCallback(
                .{ .x = -1, .y = -1 },
                mods,
            ) catch |err| {
                log.warn("error in cursor pos callback err={}", .{err});
                return;
            };
        }
    }

    fn ecMouseScrollPrecisionBegin(
        _: *gtk.EventControllerScroll,
        self: *Self,
    ) callconv(.c) void {
        self.private().precision_scroll = true;
    }

    fn ecMouseScrollPrecisionEnd(
        _: *gtk.EventControllerScroll,
        self: *Self,
    ) callconv(.c) void {
        self.private().precision_scroll = false;
    }

    /// One controller takes both axes of a scroll. With one controller
    /// per axis, whichever saw an event first claimed all of it, so a
    /// scroll that was not perfectly straight (a tablet pen panning, say)
    /// lost its vertical part.
    fn ecMouseScroll(
        ec: *gtk.EventControllerScroll,
        x: f64,
        y: f64,
        self: *Self,
    ) callconv(.c) c_int {
        const priv: *Private = self.private();

        // A horizontal touchpad scroll may switch tabs instead of
        // reaching the terminal.
        const tabs = x != 0 and self.scrollTabs(ec, x);
        const xoff = if (tabs) 0 else x;

        const surface = priv.core_surface orelse return @intFromBool(tabs);
        const scaled = self.scaledCoordinates(xoff, y);

        // We invert because we apply natural scrolling to the values.
        // This behavior has existed for years without Linux users
        // complaining but I suspect we'll have to make this configurable
        // in the future or read a system setting.

        if (y != 0) {
            // Multiply precision scrolls by 10 to get a better response
            // from touchpad scrolling
            const multiplier: f64 = if (priv.precision_scroll) 10.0 else 1.0;
            surface.scrollCallback(
                0,
                scaled.y * -1 * multiplier,
                .{ .precision = priv.precision_scroll },
            ) catch |err| {
                log.warn("error in scroll callback err={}", .{err});
                return @intFromBool(tabs);
            };
        }

        // Forward horizontal scroll to the terminal (e.g. for neovim).
        if (xoff != 0) {
            surface.scrollCallback(scaled.x * -1, 0, .{}) catch |err| {
                log.warn("error in scroll callback err={}", .{err});
                return @intFromBool(tabs or y != 0);
            };
        }

        return 1;
    }

    /// Switch tabs on a horizontal touchpad scroll, if that is enabled.
    /// Returns true if the scroll was used for that, and so should not
    /// reach the terminal.
    fn scrollTabs(self: *Self, ec: *gtk.EventControllerScroll, x: f64) bool {
        const priv: *Private = self.private();

        const tab_scroll_enabled = if (priv.config) |config|
            config.get().@"gtk-horizontal-tab-scroll"
        else
            true;
        if (!tab_scroll_enabled or ec.getUnit() != .surface) return false;

        priv.pending_horizontal_scroll += x;

        if (priv.pending_horizontal_scroll_reset) |v| {
            _ = glib.Source.remove(v);
            priv.pending_horizontal_scroll_reset = null;
        }

        if (@abs(priv.pending_horizontal_scroll) < 120) {
            priv.pending_horizontal_scroll_reset = glib.timeoutAdd(500, ecMouseScrollHorizontalReset, self);
            return true;
        }

        _ = self.as(gtk.Widget).activateAction(
            if (priv.pending_horizontal_scroll < 0.0)
                "tab.next-page"
            else
                "tab.previous-page",
            null,
        );
        priv.pending_horizontal_scroll = 0.0;

        return true;
    }

    fn ecMouseScrollHorizontalReset(ud: ?*anyopaque) callconv(.c) c_int {
        const self: *Self = @ptrCast(@alignCast(ud orelse return @intFromBool(glib.SOURCE_REMOVE)));
        const priv: *Private = self.private();
        priv.pending_horizontal_scroll = 0.0;
        priv.pending_horizontal_scroll_reset = null;
        return @intFromBool(glib.SOURCE_REMOVE);
    }

    /// Tell GTK where our cursor is so that the IME can place the candidate
    /// window at the right position.
    fn updateImePosition(self: *Self) void {
        const priv = self.private();
        const surface = priv.core_surface orelse return;

        // GTK wants widget coordinates, so we divide by the surface scale
        // only and leave out the font DPI scale (gtk-xft-dpi).
        const surface_scale: f32 = @floatCast(scale_util.widgetSurfaceScale(
            priv.render_surface.as(gtk.Widget),
        ));
        const ime_point = surface.imePointScaled(.{
            .x = surface_scale,
            .y = surface_scale,
        });

        // Snap outward to whole pixels; an empty rectangle means "unset".
        const top = @floor(ime_point.y - ime_point.height);
        const bottom = @ceil(ime_point.y);
        priv.im_context.as(gtk.IMContext).setCursorLocation(&.{
            .f_x = @intFromFloat(@floor(ime_point.x)),
            .f_y = @intFromFloat(top),
            .f_width = 1,
            .f_height = @intFromFloat(@max(1, bottom - top)),
        });
    }

    fn imPreeditStart(
        _: *gtk.IMMulticontext,
        self: *Self,
    ) callconv(.c) void {
        // log.warn("GTKIM: preedit start", .{});

        // Start our composing state for the input method and reset our
        // input buffer to empty.
        const priv = self.private();
        priv.im_composing = true;
        priv.im_len = 0;

        self.updateImePosition();
    }

    fn imPreeditChanged(
        ctx: *gtk.IMMulticontext,
        self: *Self,
    ) callconv(.c) void {
        const priv = self.private();

        // Any preedit change should mark that we're composing. Its possible this
        // is false using fcitx5-hangul and typing "dkssud<space>" ("안녕"). The
        // second "s" results in a "commit" for "안" which sets composing to false,
        // but then immediately sends a preedit change for the next symbol. With
        // composing set to false we won't commit this text. Therefore, we must
        // ensure it is set here.
        priv.im_composing = true;

        // We can't set our preedit on our surface unless we're realized.
        // We do this now because we want to still keep our input method
        // state coherent.
        const surface = priv.core_surface orelse return;

        // Get our pre-edit string that we'll use to show the user.
        var buf: [*:0]u8 = undefined;
        ctx.as(gtk.IMContext).getPreeditString(
            &buf,
            null,
            null,
        );
        defer glib.free(buf);
        const str = std.mem.sliceTo(buf, 0);

        // Update our preedit state in Ghostty core
        // log.warn("GTKIM: preedit change str={s}", .{str});
        surface.preeditCallback(str) catch |err| {
            log.warn(
                "error in preedit callback err={}",
                .{err},
            );
        };

        self.updateImePosition();
    }

    fn imPreeditEnd(
        _: *gtk.IMMulticontext,
        self: *Self,
    ) callconv(.c) void {
        // log.warn("GTKIM: preedit end", .{});

        // End our composing state for GTK, allowing us to commit the text.
        const priv = self.private();
        priv.im_composing = false;

        // End our preedit state in Ghostty core
        const surface = priv.core_surface orelse return;
        surface.preeditCallback(null) catch |err| {
            log.warn("error in preedit callback err={}", .{err});
        };
    }

    fn imCommit(
        _: *gtk.IMMulticontext,
        bytes: [*:0]u8,
        self: *Self,
    ) callconv(.c) void {
        const priv = self.private();
        const str = std.mem.sliceTo(bytes, 0);

        // log.debug("GTKIM: input commit composing={} keyevent={} str={s}", .{
        //     self.im_composing,
        //     self.in_keyevent,
        //     str,
        // });

        // We need to handle commit specially if we're in a key event.
        // Specifically, GTK will send us a commit event for basic key
        // encodings like "a" (on a US layout keyboard). We don't want
        // to treat this as IME committed text because we want to associate
        // it with a key event (i.e. "a" key press).
        switch (priv.in_keyevent) {
            // If we're not in a key event then this commit is from
            // some other source (i.e. on-screen keyboard, tablet, etc.)
            // and we want to commit the text to the core surface.
            .false => {},

            // If we're in a composing state and in a key event then this
            // key event is resulting in a commit of multiple keypresses
            // and we don't want to encode it alongside the keypress.
            .composing => {},

            // An IME can commit on modifier release (for example, fcitx
            // switching to English with Shift), even without client preedit.
            // Send this text independently of the key: release events don't
            // encode text and would otherwise discard the commit.
            .release => {},

            // If we're not composing then this commit is just a normal
            // key encoding and we want our key event to handle it so
            // that Ghostty can be aware of the key event alongside
            // the text.
            .not_composing => {
                if (str.len > priv.im_buf.len) {
                    log.warn("not enough buffer space for input method commit", .{});
                    return;
                }

                // Copy our committed text to the buffer
                @memcpy(priv.im_buf[0..str.len], str);
                priv.im_len = @intCast(str.len);

                // log.debug("input commit len={}", .{priv.im_len});
                return;
            },
        }

        // If we reach this point from above it means we're composing, handling
        // a key release, or not in a key event. We want to commit the text
        // given to us because that's what GTK is asking us to do. If we're
        // not in a keypress it means that this commit came via a non-keyboard
        // event (i.e. on-screen keyboard, tablet of some kind, etc.).

        // Committing ends composing state
        priv.im_composing = false;

        // We can't set our preedit on our surface unless we're realized.
        // We do this now because we want to still keep our input method
        // state coherent.
        if (priv.core_surface) |surface| {
            // End our preedit state. Well-behaved input methods do this for us
            // by triggering a preedit-end event but some do not (ibus 1.5.29).
            surface.preeditCallback(null) catch |err| {
                log.warn("error in preedit callback err={}", .{err});
            };

            // Send the text to the core surface, associated with no key (an
            // invalid key, which should produce no PTY encoding).
            _ = surface.keyCallback(.{
                .action = .press,
                .key = .unidentified,
                .mods = .{},
                .consumed_mods = .{},
                .composing = false,
                .utf8 = str,
            }) catch |err| {
                log.warn("error in key callback err={}", .{err});
            };
        }
    }

    fn renderSurfaceRealize(
        _: *RenderSurface,
        self: *Self,
    ) callconv(.c) void {
        log.debug("render surface realize", .{});

        // Notify our core surface that it should realize.
        const priv = self.private();
        if (priv.core_surface) |v| {
            v.displayRealized() catch |err| {
                log.warn("core displayRealized failed err={}", .{err});
            };
            self.redraw();
        }

        // Setup our input method. We do this here because this will
        // create a strong reference back to ourself and we want to be
        // able to release that in unrealize.
        priv.im_context.as(gtk.IMContext).setClientWidget(self.as(gtk.Widget));
    }

    fn renderSurfaceUnrealize(
        _: *RenderSurface,
        self: *Self,
    ) callconv(.c) void {
        log.debug("render surface unrealize", .{});

        const priv = self.private();
        if (priv.core_surface) |surface| {
            surface.displayUnrealized();
        }

        // Unset our input method
        priv.im_context.as(gtk.IMContext).setClientWidget(null);
    }

    fn renderSurfaceMap(
        _: *RenderSurface,
        self: *Self,
    ) callconv(.c) void {
        self.updateMapped(true);
        self.updateOcclusion();
    }

    fn renderSurfaceUnmap(
        _: *RenderSurface,
        self: *Self,
    ) callconv(.c) void {
        self.updateMapped(false);
        self.updateOcclusion();
    }

    fn updateMapped(self: *Self, mapped: bool) void {
        const priv = self.private();
        priv.mapped = mapped;
        self.as(gobject.Object).notifyByPspec(properties.mapped.impl.param_spec);
    }

    /// Update the core surface visibility based on both GTK widget and
    /// toplevel state. This is public so the window can call it when its
    /// suspended state changes.
    pub fn updateOcclusion(self: *Self) void {
        const surface = self.core() orelse return;
        surface.occlusionCallback(self.isPainted()) catch |err| {
            log.warn("error in occlusion callback err={}", .{err});
        };
    }

    /// False when the surface is unmapped, such as a background tab, or
    /// its window is suspended, such as minimized.
    pub fn isPainted(self: *Self) bool {
        return self.private().mapped and !self.windowSuspended();
    }

    fn windowSuspended(self: *Self) bool {
        const native = self.as(gtk.Widget).getNative() orelse return false;
        const window = gobject.ext.cast(gtk.Window, native) orelse return false;
        return window.isSuspended() != 0;
    }

    fn renderSurfacePresent(
        _: *RenderSurface,
        self: *Self,
    ) callconv(.c) void {
        self.private().a11y.frameRendered(self);
    }

    fn renderSurfaceResize(
        _: *RenderSurface,
        width: c_int,
        height: c_int,
        self: *Self,
    ) callconv(.c) void {
        // Some debug output to help understand what GTK is telling us.
        {
            const widget = self.private().render_surface.as(gtk.Widget);
            log.debug("gl resize width={} height={} scale={d} scale_factor={}", .{
                width,
                height,
                scale_util.widgetSurfaceScale(widget),
                widget.getScaleFactor(),
            });
        }

        // Store our cached size
        const priv = self.private();

        const new_size: apprt.SurfaceSize = .{
            .width = @intCast(width),
            .height = @intCast(height),
        };
        const changed = !priv.size.eql(&new_size);
        priv.size = new_size;

        // If our surface is initialized, we send callbacks.
        if (priv.core_surface) |surface| {
            // We also update the content scale because there is no signal for
            // content scale change and it seems to trigger a resize event.
            surface.contentScaleCallback(self.getContentScale()) catch |err| {
                log.warn("error in content scale callback err={}", .{err});
            };

            if (changed) {
                surface.sizeCallback(new_size) catch |err| {
                    log.warn("error in size callback err={}", .{err});
                };
                // Setup our resize overlay if configured
                self.resizeOverlaySchedule();
            }
        } else {
            // If we haven't initalized a surface yet, now's the time to
            // do so. We cannot do this any earlier since GTK defers the
            // layouting and size allocation until after widget initialization.
            // Note that initialization is different from realization:
            // `initSurface` will start the core surface in an unrealized
            // state and wait for the `realize` signal, unless the widget
            // is somehow realized before the first resize signal ever fires.
            self.initSurface() catch |err| {
                log.warn("surface failed to initialize err={}", .{err});
            };
        }
    }

    const InitError = Allocator.Error || error{
        SurfaceError,
    };

    fn initSurface(self: *Self) InitError!void {
        const priv: *Private = self.private();
        assert(priv.core_surface == null);

        const app = Application.default();
        const alloc = app.allocator();

        // Make our pointer to store our surface
        const surface = try alloc.create(CoreSurface);
        errdefer alloc.destroy(surface);

        // Add ourselves to the list of surfaces on the app.
        try app.core().addSurface(self.rt());
        errdefer app.core().deleteSurface(self.rt());

        if (priv.config == null) {
            priv.config = Application.default().getConfig();
        }

        // Initialize our surface configuration.
        var config = try apprt.surface.newConfig(
            app.core(),
            priv.config.?.get(),
            priv.context,
        );
        defer config.deinit();

        try applyCommandOverrides(
            &config,
            priv.overrides.command,
            priv.overrides.shell_integration,
        );
        if (priv.overrides.working_directory) |wd| {
            const config_alloc = config.arenaAlloc();
            var wd_val: configpkg.WorkingDirectory = .{ .path = try config_alloc.dupe(u8, wd) };
            try wd_val.finalize(config_alloc);
            config.@"working-directory" = wd_val;
        }

        // Properties that can impact surface init
        if (priv.font_size_request) |size| config.@"font-size" = size.points;
        if (priv.pwd) |pwd| {
            const config_alloc = config.arenaAlloc();
            var wd_val: configpkg.WorkingDirectory = .{ .path = try config_alloc.dupe(u8, pwd) };
            try wd_val.finalize(config_alloc);
            config.@"working-directory" = wd_val;
        }

        const content_scale = self.getContentScale();
        log.info("surface content scale: x={d} y={d} dpi={}x{} font_size={}", .{
            content_scale.x,
            content_scale.y,
            @round(content_scale.x * font.face.default_dpi),
            @round(content_scale.y * font.face.default_dpi),
            config.@"font-size",
        });

        // Initialize the surface
        surface.init(
            alloc,
            &config,
            app.core(),
            app.rt(),
            &priv.rt_surface,
        ) catch |err| {
            log.warn("failed to initialize surface err={}", .{err});
            return error.SurfaceError;
        };
        errdefer surface.deinit();

        // Store it!
        priv.core_surface = surface;
        priv.desktop_notifications = .init(surface.id);

        // Give the render surface a pointer to the core surface so it
        // can pull presents from the renderer in its snapshot handler.
        priv.render_surface.setCoreSurface(surface);

        // If the widget isn't realized yet, start the renderer in an
        // unrealized state so it waits for `displayRealized` (called from
        // `renderSurfaceRealize`) before building GPU resources.
        if (priv.render_surface.as(gtk.Widget).getRealized() == 0) {
            surface.displayUnrealized();
        }

        // Emit the signal that we initialized the surface.
        Surface.signals.init.impl.emit(
            self,
            null,
            .{},
            null,
        );

        self.updateFocus(priv.focused);

        priv.scanner_source = switch (comptime builtin.os.tag) {
            .linux => glib.timeoutAdd(250, ProcessScannerLinux.scanner, self),
            else => null,
        };
    }

    /// Determine if process overlay should be shown.
    fn propShowBorderOverlay(self: *Self, value: *gobject.Value) void {
        const priv: *Private = self.private();
        value.setBoolean(@intFromBool(priv.bell_ringing or priv.border_overlay_color != null));
    }

    fn setBorderColor(
        self: *Self,
    ) void {
        const priv: *Private = self.private();

        var buf: [32]u8 = undefined;
        const new_class_ = new_class: {
            if (priv.bell_ringing) break :new_class "bell-ringing";
            const color = priv.border_overlay_color orelse break :new_class null;
            break :new_class std.mem.printSentinel(
                &buf,
                "border-color-{f}",
                .{color.short()},
                0,
            ) catch null;
        };

        const object = self.as(gobject.Object);
        if (new_class_) |new_class| {
            // Only remove the old border color classes if we are adding
            // a new one. This will prevent the border from flashing
            // white while the revealer transitions.
            const widget = priv.border_overlay.as(gtk.Widget);
            const classes: [*:null]?[*:0]u8 = @ptrCast(widget.getCssClasses());
            defer glib.strfreev(classes);
            var i: usize = 0;
            while (classes[i] != null) : (i += 1) {
                const class_ = classes[i] orelse unreachable;
                const class = std.mem.span(class_);
                if (std.mem.startsWith(u8, class, "border-color-")) {
                    widget.removeCssClass(class_);
                }
                if (std.mem.eql(u8, class, "bell-ringing")) {
                    widget.removeCssClass("bell-ringing");
                }
            }

            widget.addCssClass(new_class);
        }
        object.notifyByPspec(properties.@"show-border-overlay".impl.param_spec);
    }

    pub const ProcessScannerLinux = struct {
        const CONTINUE = @intFromBool(glib.SOURCE_CONTINUE);

        /// Runs periodically and gets some properties of the process that
        /// controls the terminal. Use those properties to determine if a
        /// colored border should be applied to the surface.
        pub fn scanner(ud: ?*anyopaque) callconv(.c) c_int {
            const io = global.io();

            const self: *Surface = @ptrCast(@alignCast(ud orelse return CONTINUE));
            const priv: *Private = self.private();

            const surface = priv.core_surface orelse return CONTINUE;
            if (surface.io.backend != .exec) return CONTINUE;
            const exec = surface.io.backend.exec;
            const pty = exec.subprocess.pty orelse return CONTINUE;

            const config = priv.config orelse return CONTINUE;
            const cfg = config.get();

            if (cfg.@"border-overlay".empty()) return CONTINUE;

            const pgrp: i32 = pgrp: {
                var pgrp: i32 = undefined;
                const rc = std.os.linux.tcgetpgrp(pty.master, &pgrp);
                switch (std.os.linux.errno(rc)) {
                    .SUCCESS => break :pgrp pgrp,
                    else => return CONTINUE,
                }
            };

            // if the pgrp has not changed, don't go any further.
            if (pgrp == priv.last_pgrp) return CONTINUE;
            priv.last_pgrp = pgrp;

            priv.border_overlay_color = color: {
                euid: {
                    // Skip if privileged is turned off.
                    if (!cfg.@"border-overlay".privileged) break :euid;

                    var path_buf: [128]u8 = undefined;
                    const path = std.mem.print(&path_buf, "/proc/{d}/status", .{pgrp}) catch break :euid;

                    const file = std.Io.Dir.openFileAbsolute(io, path, .{}) catch break :euid;
                    defer file.close(io);

                    var data_buf: [2048]u8 = undefined;
                    const data_len = file.readPositionalAll(io, &data_buf, 0) catch break :euid;
                    const data = data_buf[0..data_len];

                    break :color parseStatus(data, cfg.@"border-overlay-privileged-color") orelse break :euid;
                }

                command: {
                    // Skip if processes are turned off.
                    if (!cfg.@"border-overlay".processes) break :command;

                    var path_buf: [128]u8 = undefined;
                    const path = std.mem.print(&path_buf, "/proc/{d}/cmdline", .{pgrp}) catch break :command;

                    const file = std.Io.Dir.openFileAbsolute(io, path, .{}) catch break :command;
                    defer file.close(io);

                    var data_buf: [2048]u8 = undefined;
                    const data_len = file.readPositionalAll(io, &data_buf, 0) catch break :command;
                    const data = data_buf[0..data_len];

                    break :color parseCommandLine(data, &cfg.@"border-overlay-process-color-map".map);
                }

                break :color null;
            };

            self.setBorderColor();

            return CONTINUE;
        }

        /// Parse /proc/<pid>/status to see if the process has an effective UID
        /// of 0. If yes, we should apply a colored border to the surface.
        fn parseStatus(value: []const u8, color: Color) ?Color {
            var lines = std.mem.splitScalar(u8, value, '\n');
            while (lines.next()) |line| {
                if (!std.mem.startsWith(u8, line, "Uid:")) continue;
                var fields = std.mem.tokenizeScalar(u8, line[5..], std.ascii.control_code.ht);
                _ = fields.next() orelse return null;
                const raw = fields.next() orelse return null;
                const euid = std.fmt.parseUnsigned(std.os.linux.pid_t, raw, 10) catch return null;
                if (euid == 0) return color;
                return null;
            }
            return null;
        }

        /// Parse the contents of /proc/<pid>/cmdline to see if we should apply
        /// a colored border to the surface.
        fn parseCommandLine(
            value: []const u8,
            map: *const CoreConfig.RepeatableColorMap.Map,
        ) ?Color {
            const end = std.mem.indexOfScalar(u8, value, 0) orelse return null;
            const start = start: {
                const start = std.mem.lastIndexOfScalar(u8, value[0..end], '/') orelse break :start 0;
                break :start start + 1;
            };
            return map.get(value[start..end :0]) orelse null;
        }
    };

    fn resizeOverlaySchedule(self: *Self) void {
        const priv = self.private();
        const surface = priv.core_surface orelse return;

        // Only show the resize overlay if its enabled
        const config = if (priv.config) |c| c.get() else return;
        switch (config.@"resize-overlay") {
            .always, .@"after-first" => {},
            .never => return,
        }

        // If we have resize overlays enabled, setup an idler
        // to show that. We do this in an idle tick because doing it
        // during the resize results in flickering.
        var buf: [32]u8 = undefined;
        priv.resize_overlay.setLabel(text: {
            const grid_size = surface.size.grid();
            break :text std.mem.printSentinel(
                &buf,
                "{d} x {d}",
                .{
                    grid_size.columns,
                    grid_size.rows,
                },
                0,
            ) catch |err| err: {
                log.warn("unable to format text: {}", .{err});
                break :err "";
            };
        });
        priv.resize_overlay.schedule();
    }

    fn ecUrlMouseEnter(
        _: *gtk.EventControllerMotion,
        _: f64,
        _: f64,
        self: *Self,
    ) callconv(.c) void {
        const priv = self.private();
        const right = priv.url_right.as(gtk.Widget);
        right.setVisible(1);
    }

    fn ecUrlMouseLeave(
        _: *gtk.EventControllerMotion,
        self: *Self,
    ) callconv(.c) void {
        const priv = self.private();
        const right = priv.url_right.as(gtk.Widget);
        right.setVisible(0);
    }

    fn titleDialogSet(
        _: *TitleDialog,
        title_ptr: [*:0]const u8,
        self: *Self,
    ) callconv(.c) void {
        const title = std.mem.span(title_ptr);
        self.setTitleOverride(if (title.len == 0) null else title);
    }

    fn searchStop(_: *SearchOverlay, self: *Self) callconv(.c) void {
        const surface = self.core() orelse return;
        _ = surface.performBindingAction(.end_search) catch |err| {
            log.warn("unable to perform end_search action err={}", .{err});
        };
        _ = self.as(gtk.Widget).grabFocus();
    }

    fn searchChanged(_: *SearchOverlay, needle: ?[*:0]const u8, self: *Self) callconv(.c) void {
        const surface = self.core() orelse return;
        _ = surface.performBindingAction(.{ .search = std.mem.sliceTo(needle orelse "", 0) }) catch |err| {
            log.warn("unable to perform search action err={}", .{err});
        };
    }

    fn searchNextMatch(_: *SearchOverlay, self: *Self) callconv(.c) void {
        const surface = self.core() orelse return;
        _ = surface.performBindingAction(.{ .navigate_search = .next }) catch |err| {
            log.warn("unable to perform navigate_search action err={}", .{err});
        };
    }

    fn searchPreviousMatch(_: *SearchOverlay, self: *Self) callconv(.c) void {
        const surface = self.core() orelse return;
        _ = surface.performBindingAction(.{ .navigate_search = .previous }) catch |err| {
            log.warn("unable to perform navigate_search action err={}", .{err});
        };
    }

    fn closureShouldDragHandleBeShown(
        _: *Self,
        config_: ?*Config,
        is_split: c_int,
    ) callconv(.c) c_int {
        const config = config_ orelse return @intFromBool(false);

        const shown = switch (config.get().@"drag-handle") {
            .always => true,
            .auto => is_split != 0,
            .never => false,
        };
        return @intFromBool(shown);
    }

    fn surfaceDragPrepare(
        src: *gtk.DragSource,
        x: f64,
        y: f64,
        self: *Self,
    ) callconv(.c) *gdk.ContentProvider {
        // TODO: Use a static content provider once we make `self.core()`
        // available immediately when constructing the surface widget
        _ = src;
        _ = x;
        _ = y;
        var val = gobject.ext.Value.newFrom(self.core().?.id);
        return gdk.ContentProvider.newForValue(&val);
    }

    fn surfaceDragBegin(
        src: *gtk.DragSource,
        _: *gdk.Drag,
        self: *Self,
    ) callconv(.c) void {
        // The scale of the preview
        const preview_scale: f32 = 0.2;

        // Snapshot the entire surface widget as the icon preview
        const paintable = gtk.WidgetPaintable.new(self.as(gtk.Widget));
        defer paintable.unref();

        // Center the preview
        const width = self.as(gtk.Widget).getWidth();
        const height = self.as(gtk.Widget).getHeight();
        const mid_x = @as(f32, @floatFromInt(width)) / 2;
        const mid_y = @as(f32, @floatFromInt(height)) / 2;

        // Create a snapshot to render the scaled paintable
        const snap = gtk.Snapshot.new();
        snap.scale(preview_scale, preview_scale);
        paintable.as(gdk.Paintable).snapshot(
            snap.as(gdk.Snapshot),
            @floatFromInt(width),
            @floatFromInt(height),
        );

        if (snap.freeToPaintable(null)) |scaled| {
            defer scaled.unref();
            src.setIcon(
                scaled,
                @intFromFloat(mid_x * preview_scale),
                @intFromFloat(mid_y * preview_scale),
            );
        } else {
            // The scaling process somehow failed.
            // Use the original paintable as a fail-safe
            log.warn("preview scaling failed - falling back to original paintable", .{});
            src.setIcon(
                paintable.as(gdk.Paintable),
                @intFromFloat(mid_x),
                @intFromFloat(mid_y),
            );
        }
    }

    fn surfaceDrop(
        _: *gtk.DropTarget,
        v: *const gobject.Value,
        x: f64,
        y: f64,
        self: *Self,
    ) callconv(.c) c_int {
        // Clean up overlay state
        defer self.setDropOverlayDirection(null);

        const dropped_id = v.getUint64();
        const dropped = self.core().?.app.findSurfaceByID(dropped_id) orelse return 0;
        const from = dropped.rt_surface.gobj();

        const st = ext.getAncestor(
            SplitTree,
            self.as(gtk.Widget),
        ) orelse {
            log.warn("surface is not placed in a split tree", .{});
            return 0;
        };

        const dir = self.calcDropDirection(x, y);

        // The only error that could happen here is an OOM,
        // and in that case we're already milliseconds away from crashing, so...
        st.moveSplit(from, self, dir) catch return 0;
        return 1;
    }

    fn surfaceDropLeave(
        _: *gtk.DropTarget,
        self: *Self,
    ) callconv(.c) void {
        // Hide overlay
        self.setDropOverlayDirection(null);
    }

    fn surfaceDropMotion(
        _: *gtk.DropTarget,
        x: f64,
        y: f64,
        self: *Self,
    ) callconv(.c) gdk.DragAction {
        // Recalculate the drop region
        const dir = self.calcDropDirection(x, y);
        self.setDropOverlayDirection(dir);
        return .{ .move = true };
    }

    fn propDropValue(
        tgt: *gtk.DropTarget,
        _: *gobject.ParamSpec,
        self: *Self,
    ) callconv(.c) void {
        // Reject the drop if we're dropping a surface onto itself.
        // Note that we cannot implement this via the `accept` signal,
        // since the decision of whether to accept or deny a drop is dependent
        // on the payload (i.e. the surface being dropped). This is
        // well-documented in GTK docs.

        const core_surface = self.core() orelse return;
        const value = tgt.getValue() orelse return;
        const surface_id = value.getUint64();
        if (core_surface.id == surface_id) tgt.reject();
    }

    fn setDropOverlayDirection(self: *Self, dir: ?Tree.Split.Direction) void {
        const priv = self.private();
        inline for (&.{ "drop-top", "drop-left", "drop-right", "drop-bottom" }) |c| {
            priv.drop_overlay.removeCssClass(c);
        }

        if (dir) |d| priv.drop_overlay.addCssClass(switch (d) {
            .up => "drop-top",
            .left => "drop-left",
            .right => "drop-right",
            .down => "drop-bottom",
        });
    }

    fn calcDropDirection(self: *Self, x: f64, y: f64) Tree.Split.Direction {
        const width: f64 = @floatFromInt(self.as(gtk.Widget).getWidth());
        const height: f64 = @floatFromInt(self.as(gtk.Widget).getHeight());

        const l_dist = x / width;
        const t_dist = y / height;
        const r_dist = 1 - l_dist;
        const b_dist = 1 - t_dist;
        const min = @min(l_dist, t_dist, r_dist, b_dist);

        if (min == l_dist) return .left;
        if (min == r_dist) return .right;
        if (min == t_dist) return .up;
        return .down;
    }

    const C = Common(Self, Private);
    pub const as = C.as;
    pub const ref = C.ref;
    pub const refSink = C.refSink;
    pub const unref = C.unref;
    const private = C.private;

    pub const Class = extern struct {
        parent_class: Parent.Class,
        var parent: *Parent.Class = undefined;
        pub const Instance = Self;

        fn init(class: *Class) callconv(.c) void {
            gobject.ext.ensureType(ResizeOverlay);
            gobject.ext.ensureType(SearchOverlay);
            gobject.ext.ensureType(KeyStateOverlay);
            gobject.ext.ensureType(ChildExited);

            gtk.WidgetClass.setAccessibleRole(class.as(gtk.Widget.Class), .terminal);

            gtk.Widget.Class.setTemplateFromResource(
                class.as(gtk.Widget.Class),
                comptime gresource.blueprint(.{
                    .major = 1,
                    .minor = 0,
                    .name = "surface",
                }),
            );

            // Bindings
            class.bindTemplateChildPrivate("render_surface", .{});
            class.bindTemplateChildPrivate("graphics_offload", .{});
            class.bindTemplateChildPrivate("url_left", .{});
            class.bindTemplateChildPrivate("url_right", .{});
            class.bindTemplateChildPrivate("child_exited_overlay", .{});
            class.bindTemplateChildPrivate("context_menu", .{});
            class.bindTemplateChildPrivate("error_page", .{});
            class.bindTemplateChildPrivate("progress_bar_overlay", .{});
            class.bindTemplateChildPrivate("resize_overlay", .{});
            class.bindTemplateChildPrivate("search_overlay", .{});
            class.bindTemplateChildPrivate("key_state_overlay", .{});
            class.bindTemplateChildPrivate("terminal_page", .{});
            class.bindTemplateChildPrivate("drop_target", .{});
            class.bindTemplateChildPrivate("dnd_drop_target", .{});
            class.bindTemplateChildPrivate("surface_drop_target", .{});
            class.bindTemplateChildPrivate("drag_handle", .{});
            class.bindTemplateChildPrivate("drop_overlay", .{});
            class.bindTemplateChildPrivate("im_context", .{});
            class.bindTemplateChildPrivate("border_overlay", .{});

            // Template Callbacks
            class.bindTemplateCallback("notify_is_focus", &ecFocusNotifyIsFocus);
            class.bindTemplateCallback("key_pressed", &ecKeyPressed);
            class.bindTemplateCallback("key_released", &ecKeyReleased);
            class.bindTemplateCallback("mouse_down", &gcMouseDown);
            class.bindTemplateCallback("mouse_up", &gcMouseUp);
            class.bindTemplateCallback("mouse_motion", &ecMouseMotion);
            class.bindTemplateCallback("mouse_leave", &ecMouseLeave);
            class.bindTemplateCallback("scroll", &ecMouseScroll);
            class.bindTemplateCallback("scroll_begin", &ecMouseScrollPrecisionBegin);
            class.bindTemplateCallback("scroll_end", &ecMouseScrollPrecisionEnd);
            class.bindTemplateCallback("drop", &dtDrop);
            class.bindTemplateCallback("dnd_accept", &Dnd.accept);
            class.bindTemplateCallback("dnd_drag_enter", &Dnd.dragMotion);
            class.bindTemplateCallback("dnd_drag_motion", &Dnd.dragMotion);
            class.bindTemplateCallback("dnd_drag_leave", &Dnd.dragLeave);
            class.bindTemplateCallback("dnd_drop", &Dnd.drop);
            class.bindTemplateCallback("render_surface_realize", &renderSurfaceRealize);
            class.bindTemplateCallback("render_surface_unrealize", &renderSurfaceUnrealize);
            class.bindTemplateCallback("render_surface_map", &renderSurfaceMap);
            class.bindTemplateCallback("render_surface_unmap", &renderSurfaceUnmap);
            class.bindTemplateCallback("render_surface_resize", &renderSurfaceResize);
            class.bindTemplateCallback("render_surface_present", &renderSurfacePresent);
            class.bindTemplateCallback("im_preedit_start", &imPreeditStart);
            class.bindTemplateCallback("im_preedit_changed", &imPreeditChanged);
            class.bindTemplateCallback("im_preedit_end", &imPreeditEnd);
            class.bindTemplateCallback("im_commit", &imCommit);
            class.bindTemplateCallback("url_mouse_enter", &ecUrlMouseEnter);
            class.bindTemplateCallback("url_mouse_leave", &ecUrlMouseLeave);
            class.bindTemplateCallback("child_exited_close", &childExitedClose);
            class.bindTemplateCallback("context_menu_closed", &contextMenuClosed);
            class.bindTemplateCallback("notify_config", &propConfig);
            class.bindTemplateCallback("notify_error", &propError);
            class.bindTemplateCallback("notify_mouse_hover_url", &propMouseHoverUrl);
            class.bindTemplateCallback("notify_mouse_hidden", &propMouseHidden);
            class.bindTemplateCallback("notify_mouse_shape", &propMouseShape);
            class.bindTemplateCallback("notify_vadjustment", &propVAdjustment);
            class.bindTemplateCallback("should_border_overlay_be_shown", &closureShouldBorderOverlayBeShown);
            class.bindTemplateCallback("should_unfocused_split_be_shown", &closureShouldUnfocusedSplitBeShown);
            class.bindTemplateCallback("search_stop", &searchStop);
            class.bindTemplateCallback("search_changed", &searchChanged);
            class.bindTemplateCallback("search_next_match", &searchNextMatch);
            class.bindTemplateCallback("search_previous_match", &searchPreviousMatch);
            class.bindTemplateCallback("should_drag_handle_be_shown", &closureShouldDragHandleBeShown);
            class.bindTemplateCallback("surface_drag_prepare", &surfaceDragPrepare);
            class.bindTemplateCallback("surface_drag_begin", &surfaceDragBegin);
            class.bindTemplateCallback("surface_drop", &surfaceDrop);
            class.bindTemplateCallback("surface_drop_leave", &surfaceDropLeave);
            class.bindTemplateCallback("surface_drop_motion", &surfaceDropMotion);
            class.bindTemplateCallback("notify_drop_value", &propDropValue);

            // Properties
            gobject.ext.registerProperties(class, &.{
                properties.@"bell-ringing".impl,
                properties.config.impl,
                properties.@"child-exited".impl,
                properties.@"default-size".impl,
                properties.@"error".impl,
                properties.@"font-size-request".impl,
                properties.focused.impl,
                properties.mapped.impl,
                properties.@"key-sequence".impl,
                properties.@"key-table".impl,
                properties.@"min-size".impl,
                properties.@"mouse-shape".impl,
                properties.@"mouse-hidden".impl,
                properties.@"mouse-hover-url".impl,
                properties.pwd.impl,
                properties.title.impl,
                properties.@"title-override".impl,
                properties.zoom.impl,
                properties.@"is-split".impl,
                properties.readonly.impl,
                properties.@"show-border-overlay".impl,

                // For Gtk.Scrollable
                properties.hadjustment.impl,
                properties.vadjustment.impl,
                properties.@"hscroll-policy".impl,
                properties.@"vscroll-policy".impl,
            });

            // Signals
            signals.bell.impl.register(.{});
            signals.@"close-request".impl.register(.{});
            signals.@"clipboard-read".impl.register(.{});
            signals.@"clipboard-write".impl.register(.{});
            signals.init.impl.register(.{});
            signals.menu.impl.register(.{});
            signals.@"present-request".impl.register(.{});
            signals.@"toggle-fullscreen".impl.register(.{});
            signals.@"toggle-maximize".impl.register(.{});

            // Virtual methods
            gobject.Object.virtual_methods.dispose.implement(class, &dispose);
            gobject.Object.virtual_methods.finalize.implement(class, &finalize);
            gtk.Widget.virtual_methods.snapshot.implement(class, &snapshot);
        }

        pub const as = C.Class.as;
        pub const bindTemplateChildPrivate = C.Class.bindTemplateChildPrivate;
        pub const bindTemplateCallback = C.Class.bindTemplateCallback;
    };

    /// Simple dimensions struct for the surface used by various properties.
    pub const Size = extern struct {
        width: u32,
        height: u32,

        pub const getGObjectType = gobject.ext.defineBoxed(
            Size,
            .{ .name = "GhosttySurfaceSize" },
        );
    };
};

/// Logs a warning once-ish for the given format string and argument types. It may log duplicates if called from
/// multiple threads but will eventually stop.
fn logWarnOnce(comptime format: []const u8, args: anytype) void {
    const Static = struct {
        /// key forces the compiler to instantiate this container per (format, argument type) i.e. roughly per call
        /// site.
        const key = .{ format, @TypeOf(args) };
        var flag = false;
    };
    if (Static.flag) return else {
        @branchHint(.unlikely);
        // Don't care about load/store orders here. A few duplicates aren't critical.
        Static.flag = true;
    }
    log.warn(format, args);
}

/// The state of the key event while we're doing IM composition.
/// See Surface.keyEvent for detailed descriptions.
pub const IMKeyEvent = enum {
    /// Not in a key event.
    false,

    /// In a key release. Commits must be sent as independent text even if
    /// client preedit is disabled and we never entered the composing state.
    release,

    /// In a key event but im_composing was either true or false
    /// prior to the calling IME processing. This is important to
    /// work around different input methods calling commit and
    /// preedit end in a different order.
    composing,
    not_composing,
};

fn translateMouseButton(button: c_uint) input.MouseButton {
    return switch (button) {
        1 => .left,
        2 => .middle,
        3 => .right,
        4 => .four,
        5 => .five,
        6 => .six,
        7 => .seven,
        8 => .eight,
        9 => .nine,
        10 => .ten,
        11 => .eleven,
        else => .unknown,
    };
}

/// The Kitty drag and drop protocol (OSC 72) on a surface: drops onto the
/// terminal for a program accepting them, read lazily from the native
/// drop, and drags out of the terminal that a program offers.
const Dnd = struct {
    /// Whether the program accepts drops. While it does, the async drop
    /// target takes drops instead of the pasting one.
    accepting: bool = false,

    /// The program's answer for the drag over the terminal, for the OS
    /// drag feedback. Null until it answers.
    accepted: ?terminal.dnd.Operation = null,

    /// The native drag over the terminal, for immediate feedback when
    /// the program answers.
    hover: ?*gdk.Drop = null,

    /// The native drop, kept open while the program reads it, until the
    /// program concludes it.
    dropped: ?*gdk.Drop = null,

    /// The device and position of the left press that may become a drag
    /// the program offers, until the press is released.
    press_device: ?*gdk.Device = null,
    press_x: f64 = 0,
    press_y: f64 = 0,

    /// The native drag the program started, its content, and its images
    /// (copied at the start, since later changes refer to them by index).
    drag: ?*gdk.Drag = null,
    content: ?*DragContent = null,
    images: std.ArrayList(?*gdk.Texture) = .empty,

    /// For a drag from a program on another machine: the index of its
    /// text/uri-list, and where its files are written. The copies outlive
    /// the drag, since the drop target may still be reading them, until
    /// the next drag starts, the drag is canceled, the program stops
    /// offering drags, or the surface goes away.
    remote_uri_item: ?u32 = null,
    spool: ?*Spool = null,

    /// How much to read from the native drop at a time.
    const read_size = 64 * 1024;

    fn deinit(self: *Surface) void {
        const dnd = &self.private().dnd;
        setHover(dnd, null);
        if (dnd.dropped) |d| {
            d.finish(.{});
            d.unref();
            dnd.dropped = null;
        }
        endDrag(self, false);
        clearSpool(dnd);
        dnd.images.deinit(Application.default().allocator());
    }

    //---------------------------------------------------------------
    // Drops

    fn dropEvent(self: *Surface, ev: *const terminal.dnd.DropEvent) void {
        const priv = self.private();
        const dnd = &priv.dnd;
        switch (ev.*) {
            .registration => |r| {
                dnd.accepting = r.accepting;
                priv.dnd_drop_target.as(gtk.EventController).setPropagationPhase(
                    if (r.accepting) .bubble else .none,
                );
                priv.drop_target.as(gtk.EventController).setPropagationPhase(
                    if (r.accepting) .none else .bubble,
                );

                // A drop it held was concluded before it stopped.
                if (!r.accepting) {
                    setHover(dnd, null);
                    dnd.accepted = null;
                }
            },

            .acceptance => |a| {
                dnd.accepted = a.operation;
                if (dnd.hover) |hover| hover.status(
                    hover.getActions(),
                    preferredAction(hover, a.operation),
                );
            },

            .data_request => |r| startRead(self, r),

            .concluded => |op| {
                const d = dnd.dropped orelse return;
                d.finish(dragAction(op));
                d.unref();
                dnd.dropped = null;
            },
        }
    }

    fn accept(
        _: *gtk.DropTargetAsync,
        _: *gdk.Drop,
        self: *Surface,
    ) callconv(.c) c_int {
        return @intFromBool(self.private().dnd.accepting);
    }

    fn dragMotion(
        _: *gtk.DropTargetAsync,
        drop_: *gdk.Drop,
        x: f64,
        y: f64,
        self: *Surface,
    ) callconv(.c) gdk.DragAction {
        const dnd = &self.private().dnd;
        setHover(dnd, drop_);
        motion(self, drop_, x, y, false) catch return .{};

        // Like kitty, the drag isn't accepted until the program says so.
        return preferredAction(drop_, dnd.accepted orelse .none);
    }

    fn dragLeave(
        _: *gtk.DropTargetAsync,
        _: *gdk.Drop,
        self: *Surface,
    ) callconv(.c) void {
        const priv = self.private();
        setHover(&priv.dnd, null);
        priv.dnd.accepted = null;
        const surface = priv.core_surface orelse return;
        surface.dndDropInput(.leave) catch {};
    }

    fn drop(
        _: *gtk.DropTargetAsync,
        drop_: *gdk.Drop,
        x: f64,
        y: f64,
        self: *Surface,
    ) callconv(.c) c_int {
        const priv = self.private();
        const dnd = &priv.dnd;
        setHover(dnd, null);

        // A drop the program hasn't accepted is refused, as kitty does:
        // the program wouldn't read or conclude it (e.g. a drag it
        // started itself), so the native drag would never finish.
        const accepted = dnd.accepted orelse .none;
        dnd.accepted = null;
        if (accepted == .none) {
            if (priv.core_surface) |surface| surface.dndDropInput(.leave) catch {};
            return 0;
        }

        // A drop the program never concluded is concluded (and released)
        // while reporting this one, so this one is only kept afterwards.
        motion(self, drop_, x, y, true) catch return 0;
        if (dnd.dropped) |old| {
            old.finish(.{});
            old.unref();
        }

        // Kept open for the program to read until it concludes the drop.
        dnd.dropped = drop_;
        drop_.ref();
        return 1;
    }

    /// Report a native drag over, or dropping onto, the terminal.
    fn motion(self: *Surface, drop_: *gdk.Drop, x: f64, y: f64, is_drop: bool) !void {
        const surface = self.private().core_surface orelse return error.Inactive;

        var mimes_buf: [64][]const u8 = undefined;
        var n: usize = 0;
        if (drop_.getFormats().getMimeTypes(null)) |mimes| {
            var i: usize = 0;
            while (mimes[i]) |mime| : (i += 1) {
                if (n == mimes_buf.len) break;
                mimes_buf[n] = std.mem.span(mime);
                n += 1;
            }
        }

        const actions = drop_.getActions();
        const scaled = self.scaledCoordinates(x, y);
        const m: CoreSurface.DndDropInput.Motion = .{
            .pos = .{ .x = @floatCast(scaled.x), .y = @floatCast(scaled.y) },
            .operations = .{ .copy = actions.copy, .move = actions.move },
            .mimes = mimes_buf[0..n],
        };
        try surface.dndDropInput(if (is_drop) .{ .drop = m } else .{ .move = m });
    }

    fn setHover(dnd: *Dnd, hover: ?*gdk.Drop) void {
        if (dnd.hover == hover) return;
        if (dnd.hover) |old| old.unref();
        if (hover) |new| new.ref();
        dnd.hover = hover;
    }

    /// A read of one data request: a MIME type from the native drop, or
    /// a file for a program on another machine.
    const Read = struct {
        self: *Surface,
        source: union(enum) { drop: *gdk.Drop, file: *gio.File },
        id: u32,
        stream: ?*gio.InputStream = null,

        /// A directory's entries, NUL-terminated names, while listed.
        enumerator: ?*gio.FileEnumerator = null,
        listing: std.ArrayList(u8) = .empty,

        fn destroy(read: *Read) void {
            const alloc = Application.default().allocator();
            if (read.stream) |stream| stream.unref();
            if (read.enumerator) |enumerator| enumerator.unref();
            read.listing.deinit(alloc);
            switch (read.source) {
                .drop => |d| d.unref(),
                .file => |f| f.unref(),
            }
            read.self.unref();
            alloc.destroy(read);
        }

        /// Answer the program; false if it no longer wants the data.
        fn answer(read: *Read, native: CoreSurface.DndDropInput) bool {
            const surface = read.self.private().core_surface orelse return false;
            surface.dndDropInput(native) catch return false;
            return true;
        }

        fn fail(read: *Read, reason: terminal.dnd.DropInput.Error) void {
            _ = read.answer(.{ .fail = .{ .id = read.id, .reason = reason } });
            read.destroy();
        }

        /// Fail with the error a GIO call reported.
        fn failWith(read: *Read, err: *glib.Error) void {
            defer err.free();
            log.warn("error reading drop err={s}", .{err.f_message orelse "(no message)"});
            const reason: terminal.dnd.DropInput.Error = if (err.f_domain == gio.ioErrorQuark())
                switch (@as(gio.IOErrorEnum, @fromBackingInt(err.f_code))) {
                    .not_found => .not_found,
                    .permission_denied => .denied,
                    else => .io,
                }
            else
                .io;
            read.fail(reason);
        }
    };

    fn startRead(self: *Surface, req: terminal.dnd.DropEvent.DataRequest) void {
        const alloc = Application.default().allocator();
        const priv = self.private();
        const surface = priv.core_surface orelse return;
        const fail: CoreSurface.DndDropInput = .{ .fail = .{ .id = req.id, .reason = .io } };

        if (req.path) |path| return startFileRead(self, req.id, path);

        const d = priv.dnd.dropped orelse {
            surface.dndDropInput(fail) catch {};
            return;
        };

        const mime = alloc.dupeSentinel(u8, req.mime, 0) catch {
            surface.dndDropInput(fail) catch {};
            return;
        };
        defer alloc.free(mime);
        const read = alloc.create(Read) catch {
            surface.dndDropInput(fail) catch {};
            return;
        };
        read.* = .{ .self = self.ref(), .source = .{ .drop = d }, .id = req.id };
        d.ref();

        var mimes = [_:null]?[*:0]const u8{mime.ptr};
        d.readAsync(@ptrCast(&mimes), glib.PRIORITY_DEFAULT, null, readReady, read);
    }

    fn readReady(
        _: ?*gobject.Object,
        result: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const read: *Read = @ptrCast(@alignCast(ud orelse return));
        var mime: [*:0]const u8 = undefined;
        var gerr: ?*glib.Error = null;
        const stream = read.source.drop.readFinish(result, &mime, &gerr);
        if (gerr) |err| return read.failWith(err);
        read.stream = stream orelse return read.fail(.io);
        readNext(read);
    }

    /// Serve a file request for a program on another machine: report
    /// what the file is, without following symbolic links, then send a
    /// file's contents, a link's target, or a directory's entries.
    fn startFileRead(self: *Surface, id: u32, path: []const u8) void {
        const alloc = Application.default().allocator();
        const surface = self.private().core_surface orelse return;
        const path_z = alloc.dupeSentinel(u8, path, 0) catch {
            surface.dndDropInput(.{ .fail = .{ .id = id, .reason = .out_of_memory } }) catch {};
            return;
        };
        defer alloc.free(path_z);
        const read = alloc.create(Read) catch {
            surface.dndDropInput(.{ .fail = .{ .id = id, .reason = .out_of_memory } }) catch {};
            return;
        };
        const file = gio.File.newForPath(path_z);
        read.* = .{ .self = self.ref(), .source = .{ .file = file }, .id = id };
        file.queryInfoAsync(
            "standard::type,standard::symlink-target",
            .{ .nofollow_symlinks = true },
            glib.PRIORITY_DEFAULT,
            null,
            fileInfoReady,
            read,
        );
    }

    fn fileInfoReady(
        _: ?*gobject.Object,
        result: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const read: *Read = @ptrCast(@alignCast(ud orelse return));
        const file = read.source.file;
        var gerr: ?*glib.Error = null;
        const info = file.queryInfoFinish(result, &gerr);
        if (gerr) |err| return read.failWith(err);
        defer info.?.unref();

        switch (info.?.getFileType()) {
            .symbolic_link => {
                const target = std.mem.span(info.?.getSymlinkTarget() orelse "");
                _ = read.answer(.{ .kind = .{ .id = read.id, .kind = .symlink } }) and
                    read.answer(.{ .data = .{ .id = read.id, .bytes = target } }) and
                    read.answer(.{ .end = read.id });
                read.destroy();
            },
            .regular => {
                const stream = openNoFollow(file) catch |err| {
                    log.warn("error opening dropped file err={}", .{err});
                    return read.fail(switch (err) {
                        error.FileNotFound => .not_found,
                        error.AccessDenied, error.PermissionDenied => .denied,
                        error.NotRegular, error.SymLinkLoop => .unsupported,
                        else => .io,
                    });
                };
                read.stream = stream;
                if (!read.answer(.{ .kind = .{ .id = read.id, .kind = .file } })) return read.destroy();
                readNext(read);
            },
            .directory => {
                if (!read.answer(.{ .kind = .{ .id = read.id, .kind = .directory } })) return read.destroy();
                file.enumerateChildrenAsync(
                    "standard::name,standard::type",
                    .{ .nofollow_symlinks = true },
                    glib.PRIORITY_DEFAULT,
                    null,
                    dirOpened,
                    read,
                );
            },
            else => read.fail(.unsupported),
        }
    }

    /// Open a regular file for reading without following a symbolic
    /// link, and without blocking on a FIFO, either of which may have
    /// replaced it since its type was checked.
    fn openNoFollow(file: *gio.File) !*gio.InputStream {
        const path = file.getPath() orelse return error.FileNotFound;
        defer glib.free(path);
        const fd = try std.posix.openatZ(std.posix.AT.FDCWD, path, .{
            .ACCMODE = .RDONLY,
            .NOFOLLOW = true,
            .NONBLOCK = true,
            .CLOEXEC = true,
        }, 0);
        const handle: std.Io.File = .{ .handle = fd, .flags = .{ .nonblocking = true } };
        errdefer handle.close(global.io());
        const stat = try handle.stat(global.io());
        if (stat.kind != .file) return error.NotRegular;
        return giounix.InputStream.new(fd, 1).as(gio.InputStream);
    }

    fn dirOpened(
        _: ?*gobject.Object,
        result: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const read: *Read = @ptrCast(@alignCast(ud orelse return));
        var gerr: ?*glib.Error = null;
        const enumerator = read.source.file.enumerateChildrenFinish(result, &gerr);
        if (gerr) |err| return read.failWith(err);
        read.enumerator = enumerator orelse return read.fail(.io);
        dirNext(read);
    }

    fn dirNext(read: *Read) void {
        read.enumerator.?.nextFilesAsync(64, glib.PRIORITY_DEFAULT, null, dirFiles, read);
    }

    fn dirFiles(
        _: ?*gobject.Object,
        result: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const read: *Read = @ptrCast(@alignCast(ud orelse return));
        var gerr: ?*glib.Error = null;
        const list = read.enumerator.?.nextFilesFinish(result, &gerr);
        if (gerr) |err| return read.failWith(err);

        // The end of the directory: send the names.
        const first = list orelse {
            if (read.listing.items.len > 0) {
                if (!read.answer(.{ .data = .{ .id = read.id, .bytes = read.listing.items } })) {
                    return read.destroy();
                }
            }
            _ = read.answer(.{ .end = read.id });
            return read.destroy();
        };
        defer first.free();

        // Only regular files, directories and symbolic links are sent.
        // Every info is released, even after running out of memory.
        const alloc = Application.default().allocator();
        var oom = false;
        var node: ?*glib.List = first;
        while (node) |n| : (node = n.f_next) {
            const info: *gio.FileInfo = @ptrCast(@alignCast(n.f_data orelse continue));
            defer info.unref();
            if (oom) continue;
            switch (info.getFileType()) {
                .regular, .directory, .symbolic_link => {
                    read.listing.appendSlice(alloc, std.mem.span(info.getName())) catch {
                        oom = true;
                        continue;
                    };
                    read.listing.append(alloc, 0) catch {
                        oom = true;
                    };
                },
                else => {},
            }
        }
        if (oom) return read.fail(.out_of_memory);
        dirNext(read);
    }

    fn readNext(read: *Read) void {
        read.stream.?.readBytesAsync(read_size, glib.PRIORITY_DEFAULT, null, readBytes, read);
    }

    fn readBytes(
        _: ?*gobject.Object,
        result: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const read: *Read = @ptrCast(@alignCast(ud orelse return));
        var gerr: ?*glib.Error = null;
        const bytes = read.stream.?.readBytesFinish(result, &gerr);
        if (gerr) |err| return read.failWith(err);
        const b = bytes orelse return read.fail(.io);
        defer b.unref();

        var len: usize = 0;
        const data = b.getData(&len);
        if (len == 0) {
            _ = read.answer(.{ .end = read.id });
            return read.destroy();
        }

        // The data is sent as it arrives; stop if the program moved on.
        const ptr: [*]const u8 = @ptrCast(data.?);
        if (!read.answer(.{ .data = .{ .id = read.id, .bytes = ptr[0..len] } })) {
            return read.destroy();
        }
        readNext(read);
    }

    //---------------------------------------------------------------
    // Drags

    /// A left press that may become a drag the program offers.
    fn press(self: *Surface, gesture: *gtk.GestureClick, x: f64, y: f64) void {
        const dnd = &self.private().dnd;
        dnd.press_device = gesture.as(gtk.EventController).getCurrentEventDevice();
        dnd.press_x = x;
        dnd.press_y = y;
    }

    fn release(self: *Surface) void {
        self.private().dnd.press_device = null;
    }

    fn dragEvent(self: *Surface, ev: *const terminal.dnd.DragEvent) void {
        const dnd = &self.private().dnd;
        switch (ev.*) {
            // The core reports the drag gesture while the program offers
            // drags; there is nothing for the GUI to do but let go of a
            // remote drag's files when it stops.
            .offers => |enabled| if (!enabled) clearSpool(dnd),

            .start => |*offer| {
                const result = startDrag(self, offer);
                const surface = self.private().core_surface orelse return;
                surface.dndDragInput(.{ .start_result = result }) catch |err| {
                    log.warn("error reporting drag start err={}", .{err});
                };
                if (result != .started) return endDrag(self, false);

                // The native drag takes the pointer, so the press's release
                // may never reach us: the press is over now.
                dnd.press_device = null;
                _ = surface.mouseButtonCallback(.release, .left, .{}) catch |err| {
                    log.warn("error releasing the drag's press err={}", .{err});
                };
            },

            .image => |index| {
                const drag = dnd.drag orelse return;
                setIcon(dnd, drag, index);
            },

            .data => |*data| {
                const content = dnd.content orelse return;
                if (dnd.remote_uri_item != data.index or data.status != .complete) {
                    return content.feed(data);
                }

                // A remote program's list names its files, which are
                // written here: it names the copies instead, once they
                // are all written.
                const spool = dnd.spool orelse return deliverUriList(self, data);
                if (!spool.busy and spool.queue.items.len == 0) return deliverUriList(self, data);
                const bytes = Application.default().allocator().dupe(u8, data.bytes) catch
                    return remoteDragFailed(self);
                spool.list = .{ .index = data.index, .bytes = bytes, .status = data.status };
            },

            .cancel => {
                endDrag(self, false);
                clearSpool(dnd);
            },

            .remote_file => |*file| queueRemoteFile(self, file) catch |err| {
                log.warn("error writing remote drag file err={}", .{err});
                remoteDragFailed(self);
            },
        }
    }

    fn startDrag(
        self: *Surface,
        offer: *const terminal.dnd.DragEvent.Offer,
    ) terminal.dnd.DragInput.StartResult {
        const priv = self.private();
        const dnd = &priv.dnd;

        // The user let go before the program asked to start.
        const device = dnd.press_device orelse return .denied;
        endDrag(self, false);
        clearSpool(dnd);
        dnd.remote_uri_item = if (offer.remote) for (offer.items, 0..) |item, i| {
            if (std.mem.eql(u8, item.mime, "text/uri-list")) break @intCast(i);
        } else null else null;

        const widget = priv.render_surface.as(gtk.Widget);
        const native = widget.getNative() orelse return .failed;
        const gsurface = native.getSurface() orelse return .failed;

        // The press position in the native surface's coordinates.
        var point: graphene.Point = undefined;
        if (widget.computePoint(
            native.as(gtk.Widget),
            &graphene.Point{ .f_x = @floatCast(dnd.press_x), .f_y = @floatCast(dnd.press_y) },
            &point,
        ) == 0) return .failed;
        var tx: f64 = 0;
        var ty: f64 = 0;
        native.getSurfaceTransform(&tx, &ty);

        const content = DragContent.new(self, offer) catch return .failed;
        const drag = gdk.Drag.begin(
            gsurface,
            device,
            content.as(gdk.ContentProvider),
            .{ .copy = offer.operations.copy, .move = offer.operations.move },
            point.f_x + tx,
            point.f_y + ty,
        ) orelse {
            content.end();
            content.unref();
            return .failed;
        };
        dnd.drag = drag;
        dnd.content = content;

        // Later image changes refer to the offer's images by index.
        const alloc = Application.default().allocator();
        for (offer.images) |*image| {
            dnd.images.append(alloc, texture(image)) catch break;
        }
        if (offer.image) |index| setIcon(dnd, drag, index);

        _ = gdk.Drag.signals.drop_performed.connect(drag, *Surface, dragDropPerformed, self, .{});
        _ = gdk.Drag.signals.dnd_finished.connect(drag, *Surface, dragFinished, self, .{});
        _ = gdk.Drag.signals.cancel.connect(drag, *Surface, dragCancel, self, .{});
        _ = gobject.Object.signals.notify.connect(drag, *Surface, dragSelectedAction, self, .{
            .detail = "selected-action",
        });
        return .started;
    }

    /// End the native drag, if any, reporting `success` to the OS.
    fn endDrag(self: *Surface, success: bool) void {
        const dnd = &self.private().dnd;
        if (dnd.drag) |drag| {
            _ = gobject.signalHandlersDisconnectMatched(
                drag.as(gobject.Object),
                .{ .data = true },
                0,
                0,
                null,
                null,
                self,
            );
            drag.dropDone(@intFromBool(success));
            drag.unref();
            dnd.drag = null;
        }
        if (dnd.content) |content| {
            content.end();
            content.unref();
            dnd.content = null;
        }
        for (dnd.images.items) |tex| if (tex) |t| t.unref();
        dnd.images.clearRetainingCapacity();
    }

    fn dragDropPerformed(_: *gdk.Drag, self: *Surface) callconv(.c) void {
        const surface = self.private().core_surface orelse return;
        surface.dndDragInput(.dropped) catch {};
    }

    fn dragFinished(_: *gdk.Drag, self: *Surface) callconv(.c) void {
        if (self.private().core_surface) |surface| {
            surface.dndDragInput(.{ .finished = false }) catch {};
        }
        endDrag(self, true);
    }

    fn dragCancel(_: *gdk.Drag, _: gdk.DragCancelReason, self: *Surface) callconv(.c) void {
        if (self.private().core_surface) |surface| {
            surface.dndDragInput(.{ .finished = true }) catch {};
        }
        endDrag(self, false);
        clearSpool(&self.private().dnd);
    }

    /// Where the files of a drag from a program on another machine are
    /// written: a temporary directory only this user can read, each file
    /// the list names under a directory for its index. Files are written
    /// on a worker thread, a batch at a time so they stay in order, so a
    /// large drag doesn't stall the GUI.
    const Spool = struct {
        tmp: internal_os.TempDir,

        /// The directory's absolute path.
        path: []u8,

        /// Files still arriving, by relative path. Touched only by the
        /// batch being written.
        files: std.StringHashMapUnmanaged(std.Io.File) = .empty,

        /// The relative path of each file the list names, by index.
        /// Written by batches, read once none is being written.
        entries: std.AutoHashMapUnmanaged(u32, []u8) = .empty,

        /// Writes waiting for the next batch.
        queue: std.ArrayList(Job) = .empty,

        /// True while a batch is being written.
        busy: bool = false,

        /// Set by a batch that failed, read once it finished.
        failed: bool = false,

        /// The list, held until the writes before it finished.
        list: ?terminal.dnd.DragEvent.Data = null,

        /// Let go of while a batch was being written: freed when it is.
        closing: bool = false,

        const Job = struct {
            entry: u32,
            path: []u8,
            kind: terminal.dnd.FileKind,
            bytes: []u8,
            status: terminal.dnd.DragEvent.Data.Status,

            fn deinit(job: *Job, alloc: Allocator) void {
                alloc.free(job.path);
                alloc.free(job.bytes);
            }
        };

        const Batch = struct {
            spool: *Spool,
            jobs: []Job,
        };

        fn create() !*Spool {
            const alloc = Application.default().allocator();
            const spool = try alloc.create(Spool);
            errdefer alloc.destroy(spool);
            spool.* = .{ .tmp = try .initWith(.fromMode(0o700)), .path = undefined };
            errdefer spool.tmp.deinit();
            const tmp_dir = try internal_os.allocTmpDir(alloc, global.environ());
            defer internal_os.freeTmpDir(alloc, tmp_dir);
            spool.path = try std.fs.path.join(alloc, &.{ tmp_dir, spool.tmp.name() });
            return spool;
        }

        fn destroy(spool: *Spool) void {
            assert(!spool.busy);
            const alloc = Application.default().allocator();
            for (spool.queue.items) |*job| job.deinit(alloc);
            spool.queue.deinit(alloc);
            if (spool.list) |list| alloc.free(list.bytes);
            var files = spool.files.iterator();
            while (files.next()) |entry| {
                entry.value_ptr.close(global.io());
                alloc.free(entry.key_ptr.*);
            }
            spool.files.deinit(alloc);
            var entries = spool.entries.valueIterator();
            while (entries.next()) |path| alloc.free(path.*);
            spool.entries.deinit(alloc);
            alloc.free(spool.path);
            spool.tmp.deinit();
            alloc.destroy(spool);
        }

        /// Write one file, on the worker thread. Each is created
        /// exclusively, inside directories this spool created, so nothing
        /// the program sends can write outside it.
        fn write(spool: *Spool, job: *const Job) !void {
            const alloc = Application.default().allocator();
            const io = global.io();
            const dir = spool.tmp.dir;
            const private_dir: std.Io.File.Permissions = .fromMode(0o700);

            // A file the list names goes in a directory for its index.
            if (std.mem.indexOfScalar(u8, job.path, '/')) |slash| {
                if (std.mem.indexOfScalarPos(u8, job.path, slash + 1, '/') == null) {
                    dir.createDir(io, job.path[0..slash], private_dir) catch |err| switch (err) {
                        error.PathAlreadyExists => {},
                        else => return err,
                    };
                    const gop = try spool.entries.getOrPut(alloc, job.entry);
                    if (!gop.found_existing) gop.value_ptr.* = try alloc.dupe(u8, job.path);
                }
            }

            switch (job.kind) {
                .directory => try dir.createDir(io, job.path, private_dir),
                .symlink => try dir.symLink(io, job.bytes, job.path, .{}),
                .file => {
                    const gop = try spool.files.getOrPut(alloc, job.path);
                    if (!gop.found_existing) {
                        gop.key_ptr.* = alloc.dupe(u8, job.path) catch |err| {
                            spool.files.removeByPtr(gop.key_ptr);
                            return err;
                        };
                        gop.value_ptr.* = dir.createFile(io, job.path, .{
                            .exclusive = true,
                            .permissions = .fromMode(0o600),
                        }) catch |err| {
                            alloc.free(gop.key_ptr.*);
                            spool.files.removeByPtr(gop.key_ptr);
                            return err;
                        };
                    }
                    try gop.value_ptr.writeStreamingAll(io, job.bytes);
                    if (job.status != .pending) {
                        gop.value_ptr.close(io);
                        const key = gop.key_ptr.*;
                        spool.files.removeByPtr(gop.key_ptr);
                        alloc.free(key);
                    }
                },
            }
        }
    };

    fn clearSpool(dnd: *Dnd) void {
        const spool = dnd.spool orelse return;
        dnd.spool = null;
        if (spool.busy) spool.closing = true else spool.destroy();
    }

    /// Queue a file of a remote drag to be written.
    fn queueRemoteFile(self: *Surface, file: *const terminal.dnd.DragEvent.RemoteFile) !void {
        const alloc = Application.default().allocator();
        const dnd = &self.private().dnd;
        if (dnd.spool == null) dnd.spool = try Spool.create();
        const spool = dnd.spool.?;

        const path = try alloc.dupe(u8, file.path);
        errdefer alloc.free(path);
        const bytes = try alloc.dupe(u8, file.bytes);
        errdefer alloc.free(bytes);
        try spool.queue.append(alloc, .{
            .entry = file.entry,
            .path = path,
            .kind = file.kind,
            .bytes = bytes,
            .status = file.status,
        });
        try startBatch(self, spool);
    }

    /// Write the queued files on a worker thread, unless a batch is
    /// already being written.
    fn startBatch(self: *Surface, spool: *Spool) !void {
        if (spool.busy or spool.queue.items.len == 0) return;
        const alloc = Application.default().allocator();
        const batch = try alloc.create(Spool.Batch);
        errdefer alloc.destroy(batch);
        batch.* = .{ .spool = spool, .jobs = try spool.queue.toOwnedSlice(alloc) };
        spool.busy = true;

        // The task holds the surface while the batch is written.
        const task = gio.Task.new(self.as(gobject.Object), null, batchDone, batch);
        defer task.unref();
        task.setTaskData(batch, null);
        task.runInThread(writeBatch);
    }

    fn writeBatch(
        task: *gio.Task,
        _: *gobject.Object,
        data: ?*anyopaque,
        _: ?*gio.Cancellable,
    ) callconv(.c) void {
        const batch: *Spool.Batch = @ptrCast(@alignCast(data orelse return));
        for (batch.jobs) |*job| batch.spool.write(job) catch |err| {
            log.warn("error writing remote drag file err={}", .{err});
            batch.spool.failed = true;
            break;
        };
        task.returnBoolean(1);
    }

    fn batchDone(
        source: ?*gobject.Object,
        _: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const alloc = Application.default().allocator();
        const batch: *Spool.Batch = @ptrCast(@alignCast(ud orelse return));
        const spool = batch.spool;
        for (batch.jobs) |*job| job.deinit(alloc);
        alloc.free(batch.jobs);
        alloc.destroy(batch);
        spool.busy = false;

        if (spool.closing) return spool.destroy();
        const self = gobject.ext.cast(Surface, source orelse return) orelse return;
        if (spool.failed) return remoteDragFailed(self);
        if (spool.queue.items.len > 0) return startBatch(self, spool) catch remoteDragFailed(self);

        // Every write before the list finished.
        if (spool.list) |list| {
            spool.list = null;
            defer alloc.free(list.bytes);
            deliverUriList(self, &list);
        }
    }

    /// The drop target won't get a remote drag's files, so the drag is
    /// over; the program hears it was canceled.
    fn remoteDragFailed(self: *Surface) void {
        if (self.private().core_surface) |surface| {
            surface.dndDragInput(.{ .finished = true }) catch {};
        }
        endDrag(self, false);
        clearSpool(&self.private().dnd);
    }

    /// Give the drop target a remote drag's list, naming the copies.
    fn deliverUriList(self: *Surface, data: *const terminal.dnd.DragEvent.Data) void {
        const dnd = &self.private().dnd;
        const content = dnd.content orelse return;
        var copy = data.*;
        const list = rewriteUriList(dnd, data.bytes) catch |err| list: {
            log.warn("error rewriting remote drag uri list err={}", .{err});
            copy.status = .failed;
            break :list null;
        };
        defer if (list) |l| Application.default().allocator().free(l);
        if (list) |l| copy.bytes = l;
        content.feed(&copy);
    }

    /// A remote drag's text/uri-list with the files it names replaced by
    /// their copies in the spool.
    fn rewriteUriList(dnd: *Dnd, list: []const u8) ![]u8 {
        const alloc = Application.default().allocator();
        var out: std.Io.Writer.Allocating = .init(alloc);
        errdefer out.deinit();

        // URIs are counted the way the terminal counts them.
        var index: u32 = 0;
        var lines: terminal.kitty.dnd.UriList = .init(list);
        while (lines.nextLine()) |line| {
            const uri = line.uri orelse {
                try out.writer.print("{s}\r\n", .{line.text});
                continue;
            };
            defer index += 1;

            const spool = dnd.spool orelse {
                try out.writer.print("{s}\r\n", .{uri});
                continue;
            };
            const rel = spool.entries.get(index) orelse {
                try out.writer.print("{s}\r\n", .{uri});
                continue;
            };
            const path = try std.fs.path.joinZ(alloc, &.{ spool.path, rel });
            defer alloc.free(path);
            const copy = gio.File.newForPath(path);
            defer copy.unref();
            const copy_uri = copy.getUri();
            defer glib.free(copy_uri);
            try out.writer.print("{s}\r\n", .{std.mem.span(copy_uri)});
        }
        return try out.toOwnedSlice();
    }

    fn dragSelectedAction(drag: *gdk.Drag, _: *gobject.ParamSpec, self: *Surface) callconv(.c) void {
        const surface = self.private().core_surface orelse return;
        const action = drag.getSelectedAction();
        surface.dndDragInput(.{ .operation = if (action.move)
            .move
        else if (action.copy)
            .copy
        else
            .none }) catch {};
    }

    fn setIcon(dnd: *Dnd, drag: *gdk.Drag, index: ?u32) void {
        const i = index orelse return;
        if (i >= dnd.images.items.len) return;
        const tex = dnd.images.items[i] orelse return;
        gtk.DragIcon.setFromPaintable(drag, tex.as(gdk.Paintable), 0, 0);
    }

    /// A texture for a drag image, or null for text images, which are
    /// not rendered.
    fn texture(image: *const terminal.dnd.Image) ?*gdk.Texture {
        const bytes = glib.Bytes.new(image.data.ptr, image.data.len);
        defer bytes.unref();
        return switch (image.format) {
            .rgba => gdk.MemoryTexture.new(
                @intCast(image.width),
                @intCast(image.height),
                .r8g8b8a8,
                bytes,
                @as(usize, image.width) * 4,
            ).as(gdk.Texture),
            .png => png: {
                var gerr: ?*glib.Error = null;
                const tex = gdk.Texture.newFromBytes(bytes, &gerr);
                if (gerr) |err| {
                    defer err.free();
                    log.warn("error decoding drag image err={s}", .{err.f_message orelse "(no message)"});
                }
                break :png tex;
            },
            .text => null,
        };
    }

    //---------------------------------------------------------------

    fn dragAction(op: terminal.dnd.Operation) gdk.DragAction {
        return switch (op) {
            .none => .{},
            .copy => .{ .copy = true },
            .move => .{ .move = true },
        };
    }

    /// The action to show for `op`, limited to what the drag allows.
    fn preferredAction(drop_: *gdk.Drop, op: terminal.dnd.Operation) gdk.DragAction {
        const allowed = drop_.getActions();
        return switch (op) {
            .none => .{},
            .copy => if (allowed.copy) .{ .copy = true } else .{},
            .move => if (allowed.move) .{ .move = true } else .{},
        };
    }
};

/// A namespace for our clipboard-related functions so Surface isn't SO large.
const Clipboard = struct {
    /// Set the clipboard contents.
    pub fn set(
        self: *Surface,
        clipboard_type: apprt.Clipboard,
        contents: []const apprt.ClipboardContent,
        confirm: bool,
    ) void {
        const priv = self.private();

        // Grab our plaintext content for use in confirmation dialogs
        // and signals. Kitty clipboard protocol writes may carry no
        // text representation at all.
        const text: [:0]const u8 = for (contents) |content| {
            if (terminal.clipboard.isTextMime(content.mime)) {
                break content.data;
            }
        } else "";

        // If no confirmation is necessary, set the clipboard.
        if (!confirm) {
            const clipboard = get(
                priv.render_surface.as(gtk.Widget),
                clipboard_type,
            ) orelse return;

            const alloc = Application.default().allocator();
            if (alloc.alloc(*gdk.ContentProvider, contents.len)) |providers| {
                // Note: we don't need to unref the individual providers
                // because new_union takes ownership of them.
                defer alloc.free(providers);

                for (contents, 0..) |content, i| {
                    const bytes = glib.Bytes.new(content.data.ptr, content.data.len);
                    defer bytes.unref();
                    if (std.mem.eql(u8, content.mime, "text/plain")) {
                        // Add an explicit UTF-8 encoding parameter to the
                        // text/plain type. The default charset when there is
                        // none is ASCII, and lots of things look for UTF-8
                        // specifically.
                        // The specs are not clear about the order here, but
                        // some clients apparently pick the first match in the
                        // order we set here then garble up bare 'text/plain'
                        // with non-ASCII UTF-8 content, so offer UTF-8 first.
                        //
                        // Note that under X11, GTK automatically adds the
                        // UTF8_STRING atom when this is present.
                        const text_provider_atoms = [_][:0]const u8{
                            "text/plain;charset=utf-8",
                            "text/plain",
                        };
                        var text_providers: [text_provider_atoms.len]*gdk.ContentProvider = undefined;
                        for (text_provider_atoms, 0..) |atom, j| {
                            const provider = gdk.ContentProvider.newForBytes(atom, bytes);
                            text_providers[j] = provider;
                        }
                        const text_union = gdk.ContentProvider.newUnion(
                            &text_providers,
                            text_providers.len,
                        );
                        providers[i] = text_union;
                    } else {
                        const provider = gdk.ContentProvider.newForBytes(content.mime, bytes);
                        providers[i] = provider;
                    }
                }

                const all = gdk.ContentProvider.newUnion(providers.ptr, providers.len);
                defer all.unref();
                _ = clipboard.setContent(all);
            } else |_| {
                // If we fail to alloc, we can at least set the text content.
                clipboard.setText(text);
            }

            // A write that carries no non-empty representation clears
            // the clipboard.
            const cleared = for (contents) |content| {
                if (content.data.len > 0) break false;
            } else true;

            Surface.signals.@"clipboard-write".impl.emit(
                self,
                null,
                .{ clipboard_type, text.ptr, cleared },
                null,
            );

            return;
        }

        showClipboardConfirmation(
            self,
            .{ .osc_52_write = clipboard_type },
            &[_]terminal.clipboard.Content{.{ .mime = "text/plain", .data = text }},
        );
    }

    /// Request data from the clipboard (read the clipboard). A started
    /// request completes asynchronously and will call the
    /// `completeClipboardRequest` core surface API when done.
    pub fn request(
        self: *Surface,
        clipboard_type: apprt.Clipboard,
        state: apprt.ClipboardRequest,
    ) Allocator.Error!apprt.ClipboardReadResult {
        // Get our requested clipboard
        const clipboard = get(
            self.private().render_surface.as(gtk.Widget),
            clipboard_type,
        ) orelse return .unsupported;

        switch (state) {
            // Kitty clipboard protocol writes carry their own committed
            // contents and read nothing from the clipboard, so the
            // request completes immediately. A completion that requires
            // confirmation diverts into the confirmation dialog flow.
            .kitty_write => {
                completeKittyWrite(self, state);
                return .started;
            },

            // A mode 5522 paste event only needs the listing of
            // available MIME types, which the advertised content
            // formats provide synchronously.
            .list => {
                completeList(self, clipboard, state);
                return .started;
            },

            // Kitty clipboard protocol reads gather each requested
            // representation from the clipboard asynchronously.
            .kitty_read => return try kittyReadStart(
                self,
                clipboard,
                state,
                false,
                false,
            ),

            .paste, .osc_52_read, .osc_52_write => {},
        }

        // For paste requests, check if clipboard has text format available.
        // This is a synchronous check that allows performable keybinds to
        // pass through when the clipboard contains non-text content (e.g., images).
        if (state == .paste) {
            const formats = clipboard.getFormats();
            if (formats.containGtype(gobject.ext.types.string) == 0) {
                log.debug("clipboard has no text format, not starting paste request", .{});
                return .unavailable;
            }
        }

        // Allocate our userdata
        const alloc = Application.default().allocator();
        const ud = try alloc.create(Request);
        errdefer alloc.destroy(ud);
        ud.* = .{
            // Important: we ref self here so that we can't free memory
            // while we have an outstanding clipboard read.
            .self = self.ref(),
            .state = state,
        };
        errdefer self.unref();

        // Read
        clipboard.readTextAsync(
            null,
            clipboardReadText,
            ud,
        );

        return .started;
    }

    /// Complete a MIME type listing request (a mode 5522 paste event).
    /// The listing reads no clipboard data; it only reports the types
    /// the clipboard advertises.
    fn completeList(
        self: *Surface,
        clipboard: *gdk.Clipboard,
        state: apprt.ClipboardRequest,
    ) void {
        const surface = self.private().core_surface orelse return;

        var buf: [terminal.kitty.clipboard.max_listing_mimes][]const u8 = undefined;
        surface.completeClipboardRequest(state, .{
            .available = availableMimes(clipboard, &buf),
        }) catch |err| {
            log.warn("failed to complete clipboard request err={}", .{err});
        };
    }

    /// Complete a committed Kitty clipboard protocol write. The
    /// authoritative contents live in the request itself so the apprt
    /// contributes nothing, but a completion that requires confirmation
    /// diverts into the confirmation dialog flow, which keeps the
    /// request state alive for the asynchronous prompt.
    fn completeKittyWrite(
        self: *Surface,
        state: apprt.ClipboardRequest,
    ) void {
        const kitty = state.kitty_write;
        const surface = self.private().core_surface orelse {
            kitty.destroy();
            return;
        };

        surface.completeClipboardRequest(state, .{}) catch |err| switch (err) {
            error.UnauthorizedPaste => showClipboardConfirmation(
                self,
                state,
                kitty.contents,
            ),

            else => log.warn(
                "failed to complete clipboard request err={}",
                .{err},
            ),
        };
    }

    /// Collect the MIME types the clipboard advertises into `buf`,
    /// returning the filled portion. The returned strings are owned by
    /// the clipboard's current content formats.
    fn availableMimes(
        clipboard: *gdk.Clipboard,
        buf: [][]const u8,
    ) []const []const u8 {
        var n: usize = 0;
        const mimes = clipboard.getFormats().getMimeTypes(&n) orelse
            return buf[0..0];
        const len = @min(n, buf.len);
        for (mimes[0..len], buf[0..len]) |mime, *dst| {
            dst.* = std.mem.sliceTo(mime.?, 0);
        }
        return buf[0..len];
    }

    /// State for one in-flight Kitty clipboard protocol read against
    /// the GDK clipboard. The requested representations are read one
    /// at a time; representations the clipboard can't serve are
    /// skipped, which is how the protocol reports an unavailable
    /// representation.
    const KittyReadOp = struct {
        /// The allocator this operation was created with, used by
        /// destroy to free it.
        alloc: Allocator,

        /// Reffed so the surface can't be disposed mid-operation.
        self: *Surface,

        /// The clipboard being read. Owned by the GDK display, which
        /// outlives the operation.
        clipboard: *gdk.Clipboard,

        /// The request being served. Always `.kitty_read`.
        state: apprt.ClipboardRequest,

        /// Holds the representation data read so far.
        arena: std.heap.ArenaAllocator,

        /// The representations read so far. Bounded by the request's
        /// MIME types, which the sender capped at max_read_mimes.
        contents: [terminal.kitty.clipboard.max_read_mimes]terminal.clipboard.Content,
        contents_len: usize,

        /// Index of the requested MIME type currently being read.
        idx: usize,

        /// Confirmation state forwarded to the completion. Set when the
        /// read is rerun after the user confirmed the request.
        confirmed: bool,
        remember: bool,

        fn destroy(op: *KittyReadOp) void {
            const alloc = op.alloc;
            op.self.unref();
            op.arena.deinit();
            alloc.destroy(op);
        }
    };

    /// Start a Kitty clipboard protocol read. The operation owns a
    /// surface reference until it completes.
    fn kittyReadStart(
        self: *Surface,
        clipboard: *gdk.Clipboard,
        state: apprt.ClipboardRequest,
        confirmed: bool,
        remember: bool,
    ) Allocator.Error!apprt.ClipboardReadResult {
        const alloc = Application.default().allocator();
        const op = try alloc.create(KittyReadOp);
        op.* = .{
            .alloc = alloc,
            .self = self.ref(),
            .clipboard = clipboard,
            .state = state,
            .arena = .init(alloc),
            .contents = undefined,
            .contents_len = 0,
            .idx = 0,
            .confirmed = confirmed,
            .remember = remember,
        };
        kittyReadNext(op);
        return .started;
    }

    /// Start reading the next requested representation, or complete
    /// the request once they have all been read.
    fn kittyReadNext(op: *KittyReadOp) void {
        const kitty = op.state.kitty_read;
        if (op.idx >= kitty.mimes.len) {
            kittyReadFinish(op);
            return;
        }

        const mime = kitty.mimes[op.idx];

        // Text-like types are served through GDK's text reading so
        // they pick up the same conversions ordinary pastes use.
        if (terminal.clipboard.isTextMime(mime)) {
            op.clipboard.readTextAsync(null, kittyReadText, op);
            return;
        }

        // GDK copies the type list into content formats before
        // returning, so the stack lifetime is fine.
        var mime_types = [_:null]?[*:0]const u8{mime.ptr};
        op.clipboard.readAsync(
            @ptrCast(&mime_types),
            glib.PRIORITY_DEFAULT,
            null,
            kittyReadStream,
            op,
        );
    }

    /// Record data for the representation currently being read, under
    /// the MIME type the program requested.
    fn kittyReadStore(op: *KittyReadOp, data: []const u8) void {
        const kitty = op.state.kitty_read;
        const copy = op.arena.allocator().dupe(u8, data) catch |err| {
            log.warn("failed to store clipboard contents err={}", .{err});
            return;
        };
        op.contents[op.contents_len] = .{
            .mime = kitty.mimes[op.idx],
            .data = copy,
        };
        op.contents_len += 1;
    }

    fn kittyReadText(
        source: ?*gobject.Object,
        res: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const op: *KittyReadOp = @ptrCast(@alignCast(ud orelse return));
        read: {
            const clipboard = gobject.ext.cast(
                gdk.Clipboard,
                source orelse break :read,
            ) orelse break :read;

            var gerr: ?*glib.Error = null;
            const cstr_ = clipboard.readTextFinish(res, &gerr);
            if (gerr) |err| {
                defer err.free();
                // An unavailable representation is expected: it is
                // simply never served.
                log.debug(
                    "failed to read clipboard text err={s}",
                    .{err.f_message orelse "(no message)"},
                );
                break :read;
            }
            const cstr = cstr_ orelse break :read;
            defer glib.free(cstr);
            kittyReadStore(op, std.mem.sliceTo(cstr, 0));
        }

        op.idx += 1;
        kittyReadNext(op);
    }

    fn kittyReadStream(
        source: ?*gobject.Object,
        res: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const op: *KittyReadOp = @ptrCast(@alignCast(ud orelse return));
        read: {
            const clipboard = gobject.ext.cast(
                gdk.Clipboard,
                source orelse break :read,
            ) orelse break :read;

            var gerr: ?*glib.Error = null;
            const stream_ = clipboard.readFinish(res, null, &gerr);
            if (gerr) |err| {
                defer err.free();
                // An unavailable representation is expected: it is
                // simply never served.
                log.debug(
                    "failed to read clipboard representation err={s}",
                    .{err.f_message orelse "(no message)"},
                );
                break :read;
            }
            const stream = stream_ orelse break :read;
            defer stream.unref();

            // Splice the representation into memory. The splice holds
            // its own reference on the source stream; ours is released
            // above. Our reference on the output stream is released by
            // the splice callback.
            const output = gio.MemoryOutputStream.newResizable();
            output.as(gio.OutputStream).spliceAsync(
                stream,
                .{ .close_source = true, .close_target = true },
                glib.PRIORITY_DEFAULT,
                null,
                kittyReadSplice,
                op,
            );
            return;
        }

        op.idx += 1;
        kittyReadNext(op);
    }

    fn kittyReadSplice(
        source: ?*gobject.Object,
        res: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const op: *KittyReadOp = @ptrCast(@alignCast(ud orelse return));
        read: {
            const output = gobject.ext.cast(
                gio.MemoryOutputStream,
                source orelse break :read,
            ) orelse break :read;
            defer output.unref();

            var gerr: ?*glib.Error = null;
            _ = output.as(gio.OutputStream).spliceFinish(res, &gerr);
            if (gerr) |err| {
                defer err.free();
                log.debug(
                    "failed to read clipboard representation err={s}",
                    .{err.f_message orelse "(no message)"},
                );
                break :read;
            }

            // The splice closed the stream, so the bytes are complete.
            const bytes = output.stealAsBytes();
            defer bytes.unref();
            var size: usize = 0;
            const data = bytes.getData(&size);
            kittyReadStore(op, if (data) |v| v[0..size] else "");
        }

        op.idx += 1;
        kittyReadNext(op);
    }

    /// Complete the read request with everything gathered. A completion
    /// that requires confirmation keeps the request state alive and
    /// diverts into the confirmation dialog flow; the read is rerun
    /// with the confirmation attached if the user allows it.
    fn kittyReadFinish(op: *KittyReadOp) void {
        defer op.destroy();
        const self = op.self;
        const kitty = op.state.kitty_read;

        const surface = self.private().core_surface orelse {
            kitty.destroy();
            return;
        };

        // Gather the available type listing when it was requested. The
        // listing is available synchronously from the advertised
        // content formats.
        var available_buf: [terminal.kitty.clipboard.max_listing_mimes][]const u8 = undefined;
        const available: []const []const u8 = if (kitty.list)
            availableMimes(op.clipboard, &available_buf)
        else
            &.{};

        surface.completeClipboardRequest(op.state, .{
            .contents = op.contents[0..op.contents_len],
            .available = available,
            .confirmed = op.confirmed,
            .remember = op.remember,
        }) catch |err| switch (err) {
            error.UnauthorizedPaste => {
                showClipboardConfirmation(
                    self,
                    op.state,
                    op.contents[0..op.contents_len],
                );
                return;
            },

            else => {
                log.warn(
                    "failed to complete clipboard request err={}",
                    .{err},
                );
                return;
            },
        };

        Surface.signals.@"clipboard-read".impl.emit(
            self,
            null,
            .{},
            null,
        );
    }

    /// Paste explicit text directly into the surface, regardless of the
    /// actual clipboard contents.
    pub fn paste(
        self: *Surface,
        text: [:0]const u8,
    ) void {
        if (text.len == 0) return;

        const surface = self.private().core_surface orelse return;
        surface.completeClipboardRequest(
            .{ .paste = .standard },
            .{ .contents = &.{.{ .mime = "text/plain", .data = text }} },
        ) catch |err| switch (err) {
            error.UnsafePaste,
            error.UnauthorizedPaste,
            => {
                showClipboardConfirmation(
                    self,
                    .{ .paste = .standard },
                    &[_]terminal.clipboard.Content{.{ .mime = "text/plain", .data = text }},
                );
                return;
            },

            else => {
                log.warn(
                    "failed to complete clipboard request err={}",
                    .{err},
                );
                return;
            },
        };
    }

    /// Get the specific type of clipboard for a widget.
    fn get(
        widget: *gtk.Widget,
        clipboard: apprt.Clipboard,
    ) ?*gdk.Clipboard {
        return switch (clipboard) {
            .standard => widget.getClipboard(),
            .selection, .primary => widget.getPrimaryClipboard(),
        };
    }

    /// Prompt for a clipboard request, previewing every representation
    /// it carries.
    ///
    /// The contents are anytype because the callers hold different
    /// element types with the same field shape; see
    /// `ClipboardConfirmationDialog.setParts`.
    fn showClipboardConfirmation(
        self: *Surface,
        req: apprt.ClipboardRequest,
        contents: anytype,
    ) void {
        const dialog = gobject.ext.newInstance(
            ClipboardConfirmationDialog,
            .{
                .request = &req,
                .@"can-remember" = switch (req) {
                    .osc_52_read, .osc_52_write => true,

                    // Kitty clipboard protocol requests can only be
                    // remembered as a session grant, which requires a
                    // session password.
                    inline .kitty_read, .kitty_write => |kitty| kitty.pw.len > 0,

                    .paste, .list => false,
                },
            },
        );

        dialog.setParts(contents);

        _ = ClipboardConfirmationDialog.signals.confirm.connect(
            dialog,
            *Surface,
            clipboardConfirmationConfirm,
            self,
            .{},
        );
        _ = ClipboardConfirmationDialog.signals.deny.connect(
            dialog,
            *Surface,
            clipboardConfirmationDeny,
            self,
            .{},
        );

        dialog.present(self.as(gtk.Widget));
    }

    fn clipboardConfirmationConfirm(
        dialog: *ClipboardConfirmationDialog,
        remember: bool,
        self: *Surface,
    ) callconv(.c) void {
        const priv = self.private();
        const surface = priv.core_surface orelse return;
        const req = dialog.getRequest() orelse return;

        // Handle remember. OSC 52 remembers by changing the configured
        // policy; Kitty clipboard protocol requests remember via a
        // session grant recorded by the completion below.
        if (remember) switch (req.*) {
            .osc_52_read => surface.config.clipboard_read = .allow,
            .osc_52_write => surface.config.clipboard_write = .allow,
            .paste, .list, .kitty_read, .kitty_write => {},
        };

        switch (req.*) {
            // A confirmed Kitty read must serve the actual requested
            // representations rather than the text preview shown in
            // the dialog, so the read is rerun with the confirmation
            // attached.
            .kitty_read => |kitty| {
                const clipboard = get(
                    self.private().render_surface.as(gtk.Widget),
                    kitty.location,
                ) orelse {
                    surface.denyClipboardRequest(req.*);
                    return;
                };
                _ = kittyReadStart(
                    self,
                    clipboard,
                    req.*,
                    true,
                    remember,
                ) catch |err| {
                    log.warn("failed to restart clipboard read err={}", .{err});
                    surface.denyClipboardRequest(req.*);
                };
                return;
            },

            // A confirmed Kitty write carries its committed contents
            // in the request itself.
            .kitty_write => {
                surface.completeClipboardRequest(req.*, .{
                    .confirmed = true,
                    .remember = remember,
                }) catch |err| {
                    log.warn(
                        "failed to complete clipboard request err={}",
                        .{err},
                    );
                };
                return;
            },

            .paste, .osc_52_read, .osc_52_write, .list => {},
        }

        // Get our text
        const text_buf = dialog.getClipboardContents() orelse return;
        var text_val = gobject.ext.Value.new(?[:0]const u8);
        defer text_val.unset();
        gobject.Object.getProperty(
            text_buf.as(gobject.Object),
            "text",
            &text_val,
        );
        const text = gobject.ext.Value.get(
            &text_val,
            ?[:0]const u8,
        ) orelse return;

        surface.completeClipboardRequest(req.*, .{
            .contents = &.{.{ .mime = "text/plain", .data = text }},
            .confirmed = true,
        }) catch |err| {
            log.warn("failed to complete clipboard request: {}", .{err});
        };
    }

    fn clipboardConfirmationDeny(
        dialog: *ClipboardConfirmationDialog,
        remember: bool,
        self: *Surface,
    ) callconv(.c) void {
        const priv = self.private();
        const surface = priv.core_surface orelse return;
        const req = dialog.getRequest() orelse return;

        // The denial consumes the request, and protocols whose client
        // waits on a reply are answered: an OSC 52 read replies with
        // empty contents and the Kitty clipboard protocol reports
        // EPERM. The other request types simply don't happen.
        //
        // This has to happen before the policy is changed below, because
        // the OSC 52 reply is written by the same path that serves an
        // allowed read, and that path asserts reads aren't denied.
        surface.denyClipboardRequest(req.*);

        // Handle remember. Kitty clipboard protocol session grants only
        // record allowed requests, so a denied request is never
        // remembered.
        if (remember) switch (req.*) {
            .osc_52_read => surface.config.clipboard_read = .deny,
            .osc_52_write => surface.config.clipboard_write = .deny,
            .kitty_read, .kitty_write => {},
            .paste, .list => @panic("request should not be able to be remembered"),
        };
    }

    fn clipboardReadText(
        source: ?*gobject.Object,
        res: *gio.AsyncResult,
        ud: ?*anyopaque,
    ) callconv(.c) void {
        const clipboard = gobject.ext.cast(
            gdk.Clipboard,
            source orelse return,
        ) orelse return;
        const req: *Request = @ptrCast(@alignCast(ud orelse return));

        const alloc = Application.default().allocator();
        defer alloc.destroy(req);

        const self = req.self;
        defer self.unref();

        var gerr: ?*glib.Error = null;
        const cstr_ = clipboard.readTextFinish(res, &gerr);
        if (gerr) |err| {
            defer err.free();
            log.warn(
                "failed to read clipboard err={s}",
                .{err.f_message orelse "(no message)"},
            );

            // The requester may be waiting on a reply, e.g. an OSC 52
            // read of a clipboard with no text representation. Denying
            // the request answers the protocols that expect one.
            if (self.private().core_surface) |surface| {
                surface.denyClipboardRequest(req.state);
            }
            return;
        }
        const cstr = cstr_ orelse return;
        defer glib.free(cstr);
        const str = std.mem.sliceTo(cstr, 0);

        const surface = self.private().core_surface orelse return;
        surface.completeClipboardRequest(
            req.state,
            .{ .contents = &.{.{ .mime = "text/plain", .data = str }} },
        ) catch |err| switch (err) {
            error.UnsafePaste,
            error.UnauthorizedPaste,
            => {
                showClipboardConfirmation(
                    self,
                    req.state,
                    &[_]terminal.clipboard.Content{.{ .mime = "text/plain", .data = str }},
                );
                return;
            },

            else => {
                log.warn(
                    "failed to complete clipboard request err={}",
                    .{err},
                );
                return;
            },
        };

        Surface.signals.@"clipboard-read".impl.emit(
            self,
            null,
            .{},
            null,
        );
    }

    /// The request we send as userdata to the clipboard read.
    const Request = struct {
        /// "Self" is reffed so we can't dispose it until the clipboard
        /// read is complete. Callers must unref when done.
        self: *Surface,
        state: apprt.ClipboardRequest,
    };
};

/// Compute a fraction [0.0, 1.0] from the supplied progress, which is clamped
/// to [0, 100].
/// How often the progress bar moves while work is indeterminate.
const progress_pulse_ms = 200;

/// The least time between two program status notifications from one
/// surface.
const program_status_notify_interval_ms = 5 * std.time.ms_per_s;

fn computeFraction(progress: u8) f64 {
    return @as(f64, @floatFromInt(std.math.clamp(progress, 0, 100))) / 100.0;
}

test "computeFraction" {
    try std.testing.expectEqual(1.0, computeFraction(100));
    try std.testing.expectEqual(1.0, computeFraction(255));
    try std.testing.expectEqual(0.0, computeFraction(0));
    try std.testing.expectEqual(0.5, computeFraction(50));
}

/// Apply command and shell integration overrides received from the CLI.
/// Explicit commands should only receive shell integration when their
/// executable can be detected as a supported shell. An explicit shell
/// integration override is also valid without a command.
fn applyCommandOverrides(
    config: *configpkg.Config,
    command: ?configpkg.Command,
    shell_integration: ?configpkg.Config.ShellIntegration,
) Allocator.Error!void {
    if (command) |value| {
        config.command = try value.clone(config.arenaAlloc());

        if (shell_integration) |integration| {
            config.@"shell-integration" = integration;
        } else if (config.@"shell-integration" != .none) {
            config.@"shell-integration" = .detect;
        }
    } else if (shell_integration) |value| {
        config.@"shell-integration" = value;
    }
}

test "command and shell integration overrides" {
    const testing = std.testing;

    var config = try configpkg.Config.default(testing.allocator);
    defer config.deinit();

    config.@"shell-integration" = .nushell;
    try applyCommandOverrides(&config, .{ .shell = "vim" }, null);
    try testing.expectEqual(.detect, config.@"shell-integration");

    config.@"shell-integration" = .none;
    try applyCommandOverrides(&config, .{ .shell = "vim" }, null);
    try testing.expectEqual(.none, config.@"shell-integration");

    try applyCommandOverrides(&config, .{ .shell = "nu" }, .nushell);
    try testing.expectEqual(.nushell, config.@"shell-integration");

    try applyCommandOverrides(&config, .{ .shell = "vim" }, .none);
    try testing.expectEqual(.none, config.@"shell-integration");

    config.@"shell-integration" = .nushell;
    try applyCommandOverrides(&config, null, null);
    try testing.expectEqual(.nushell, config.@"shell-integration");

    config.@"shell-integration" = .none;
    try applyCommandOverrides(&config, null, .nushell);
    try testing.expectEqual(.nushell, config.@"shell-integration");

    try applyCommandOverrides(&config, null, .none);
    try testing.expectEqual(.none, config.@"shell-integration");
}
