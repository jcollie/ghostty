//! Installs the Nautilus extension's translations.
//!
//! Ghostty's own translations are Fluent catalogs embedded in the binary;
//! see `I18nCatalog.zig`. The Nautilus extension is Python run by Nautilus,
//! which has no Fluent, so its one string keeps gettext: each
//! `dist/linux/po/<locale>.po` is compiled by `msgfmt` and installed where
//! `ghostty_nautilus.py` looks for it.
const GhosttyI18n = @This();

const std = @import("std");
const Config = @import("Config.zig");

/// The gettext domain of the Nautilus extension's catalogs.
const domain = "com.mitchellh.ghostty.nautilus";

/// The directory, relative to the build root, holding them.
const dir = "dist/linux/po";

owner: *std.Build,
steps: []*std.Build.Step,

pub fn init(b: *std.Build, cfg: *const Config) !GhosttyI18n {
    _ = cfg;

    var steps: std.ArrayList(*std.Build.Step) = .empty;
    defer steps.deinit(b.allocator);

    var d = try b.root.openDir(b.graph.io, dir, .{ .iterate = true });
    defer d.close(b.graph.io);
    var it = d.iterate();
    while (try it.next(b.graph.io)) |entry| {
        if (entry.kind != .file) continue;
        if (!std.mem.endsWith(u8, entry.name, ".po")) continue;
        const locale = entry.name[0 .. entry.name.len - ".po".len];

        const msgfmt = b.addSystemCommand(&.{ "msgfmt", "-o", "-" });
        msgfmt.addFileArg(b.path(b.pathJoin(&.{ dir, entry.name })));

        try steps.append(b.allocator, &b.addInstallFile(
            msgfmt.captureStdOut(.{}),
            b.fmt("share/locale/{s}/LC_MESSAGES/{s}.mo", .{ locale, domain }),
        ).step);
    }

    return .{
        .owner = b,
        .steps = try steps.toOwnedSlice(b.allocator),
    };
}

pub fn install(self: *const GhosttyI18n) void {
    for (self.steps) |step| self.owner.getInstallStep().dependOn(step);
}
