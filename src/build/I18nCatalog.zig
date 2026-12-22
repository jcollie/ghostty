//! The translations, embedded in the binary as the `i18n_catalog` module.
//!
//! Every `i18n/*.ftl` file is copied beside a generated `catalog.zig` that
//! `@embedFile`s it, so a translation cannot fail to be found at run time and
//! nothing has to be installed. `i18n/en-US.ftl` is the source catalog: the
//! other translations fall back to it, and `Id` is generated from it by
//! `src/build/i18n_ids.zig`. With `-Di18n=false` only the source catalog is
//! embedded.
//!
//! The module exports:
//!
//!   - `Id`, `variables` and `source_text`, from the generated `ids.zig`
//!   - `source`, the source catalog as a `Translation`
//!   - `translations`, every other catalog
const I18nCatalog = @This();

const std = @import("std");
const Config = @import("Config.zig");

/// The locale the source catalog is written in.
pub const source_locale = "en-US";

/// The directory, relative to the build root, that holds the catalogs.
pub const dir = "i18n";

/// The generated `catalog.zig`.
output: std.Build.LazyPath,

/// Checks the catalogs and the generator: every catalog is parsed and
/// checked by zig-fluent's `fluent` tool, and every translation compared
/// against the source catalog. Untranslated messages are fine; an unknown
/// variable, a message or attribute the source catalog does not have, or
/// anything that does not parse, is not.
test_step: *std.Build.Step,

/// Reports how complete each translation is.
status_step: *std.Build.Step,

/// Null when the `fluent` dependency has not been fetched yet; the build
/// runner fetches it and runs the configure phase again.
pub fn init(b: *std.Build, cfg: *const Config) !?I18nCatalog {
    const fluent = b.lazyDependency("fluent", .{
        .target = b.graph.host,
        .optimize = .Debug,
    }) orelse return null;

    const exe = b.addExecutable(.{
        .name = "i18n-ids",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/build/i18n_ids.zig"),
            .target = b.graph.host,
            .optimize = .Debug,
            .imports = &.{.{ .name = "fluent", .module = fluent.module("fluent") }},
        }),
    });
    const run = b.addRunArtifact(exe);
    run.addFileArg(b.path(dir ++ "/" ++ source_locale ++ ".ftl"));

    const tags = try translationTags(b);
    const source_path = b.path(dir ++ "/" ++ source_locale ++ ".ftl");
    const cli = fluent.artifact("fluent");

    const test_step = b.step("test-i18n", "Check the translations in i18n/");
    {
        // --strict, so that a warning -- an obsolete message, a comment that
        // is really text -- fails the check too.
        const check = b.addRunArtifact(cli);
        check.setName("fluent check");
        check.addArgs(&.{ "check", "--strict" });
        check.addFileArg(source_path);
        test_step.dependOn(&check.step);

        // One run per translation: given several files, `compare` reads
        // them as one bundle.
        for (tags) |tag| {
            const compare = b.addRunArtifact(cli);
            compare.setName(b.fmt("fluent compare {s}", .{tag}));
            compare.addArgs(&.{
                "compare",
                "--strict",
                "--ignore",
                "missing-message",
                "--ignore",
                "missing-attribute",
                "--ignore",
                "missing-value",
                "--reference",
            });
            compare.addFileArg(source_path);
            compare.addFileArg(b.path(b.fmt("{s}/{s}.ftl", .{ dir, tag })));
            test_step.dependOn(&compare.step);
        }

        const ids_test = b.addTest(.{ .name = "i18n-ids-test", .root_module = exe.root_module });
        test_step.dependOn(&b.addRunArtifact(ids_test).step);

        // The macOS app's use of the catalog, checked on every platform
        // because the app itself builds only on macOS. Skipped where the
        // app's sources are not present, as in the libghostty-vt tarball.
        const macos_sources = "macos/Sources";
        if (b.root.access(b.graph.io, macos_sources, .{})) |_| {
            const macos_exe = b.addExecutable(.{
                .name = "macos-i18n-check",
                .root_module = b.createModule(.{
                    .root_source_file = b.path("src/build/macos_i18n_check.zig"),
                    .target = b.graph.host,
                    .optimize = .Debug,
                    .imports = &.{.{ .name = "fluent", .module = fluent.module("fluent") }},
                }),
            });
            const macos_check = b.addRunArtifact(macos_exe);
            macos_check.setName("macos i18n check");
            macos_check.addFileArg(source_path);
            macos_check.addDirectoryArg(b.path(macos_sources));
            macos_check.addFileArg(b.path("macos/Ghostty-Info.plist"));
            macos_check.addArg(source_locale);
            macos_check.addArgs(tags);
            test_step.dependOn(&macos_check.step);

            const macos_test = b.addTest(.{ .name = "macos-i18n-check-test", .root_module = macos_exe.root_module });
            test_step.dependOn(&b.addRunArtifact(macos_test).step);
        } else |_| {}
    }

    const status_step = b.step("i18n-status", "Report how complete each translation is");
    {
        const stats = b.addRunArtifact(cli);
        stats.setName("fluent stats");
        stats.addArgs(&.{ "stats", "--reference" });
        stats.addFileArg(source_path);
        for (tags) |tag| stats.addFileArg(b.path(b.fmt("{s}/{s}.ftl", .{ dir, tag })));
        // It prints a report to be read, so it has to reach the terminal
        // and run every time.
        stats.stdio = .inherit;
        stats.has_side_effects = true;
        status_step.dependOn(&stats.step);
    }

    const wf = b.addWriteFiles();
    _ = wf.addCopyFile(run.captureStdOut(.{}), "ids.zig");
    _ = wf.addCopyFile(
        b.path(dir ++ "/" ++ source_locale ++ ".ftl"),
        source_locale ++ ".ftl",
    );

    var catalog: std.Io.Writer.Allocating = .init(b.allocator);
    defer catalog.deinit();
    const w = &catalog.writer;
    try w.writeAll(
        \\// THIS FILE IS AUTO GENERATED by src/build/I18nCatalog.zig.
        \\
        \\const ids = @import("ids.zig");
        \\pub const Id = ids.Id;
        \\pub const variables = ids.variables;
        \\pub const source_text = ids.source_text;
        \\
        \\pub const Translation = struct {
        \\    /// The BCP 47 tag the file is named by.
        \\    tag: []const u8,
        \\    /// The contents of the `.ftl` file.
        \\    text: []const u8,
        \\};
        \\
        \\pub const source: Translation = .{ .tag = "
    ++ source_locale ++
        \\", .text = @embedFile("
    ++ source_locale ++
        \\.ftl") };
        \\
        \\pub const translations = [_]Translation{
        \\
    );

    if (cfg.i18n) {
        for (tags) |tag| {
            const file = b.fmt("{s}.ftl", .{tag});
            _ = wf.addCopyFile(b.path(b.pathJoin(&.{ dir, file })), file);
            try w.print(
                "    .{{ .tag = \"{s}\", .text = @embedFile(\"{s}\") }},\n",
                .{ tag, file },
            );
        }
    }
    try w.writeAll("};\n");

    return .{
        .output = wf.add("catalog.zig", try catalog.toOwnedSlice()),
        .test_step = test_step,
        .status_step = status_step,
    };
}

/// Add the "i18n_catalog" import.
pub fn addImport(self: *const I18nCatalog, step: *std.Build.Step.Compile) void {
    self.output.addStepDependencies(&step.step);
    step.root_module.addAnonymousImport("i18n_catalog", .{
        .root_source_file = self.output,
    });
}

/// The tag of every catalog other than the source, sorted so that the
/// generated file does not depend on the order the directory is read in.
pub fn translationTags(b: *std.Build) ![]const []const u8 {
    var tags: std.ArrayList([]const u8) = .empty;

    var d = try b.root.openDir(b.graph.io, dir, .{ .iterate = true });
    defer d.close(b.graph.io);
    var it = d.iterate();
    while (try it.next(b.graph.io)) |entry| {
        if (entry.kind != .file) continue;
        if (!std.mem.endsWith(u8, entry.name, ".ftl")) continue;
        const tag = entry.name[0 .. entry.name.len - ".ftl".len];
        if (std.mem.eql(u8, tag, source_locale)) continue;
        try tags.append(b.allocator, b.dupe(tag));
    }

    std.mem.sort([]const u8, tags.items, {}, struct {
        fn lt(_: void, lhs: []const u8, rhs: []const u8) bool {
            return std.mem.order(u8, lhs, rhs) == .lt;
        }
    }.lt);
    return tags.items;
}
