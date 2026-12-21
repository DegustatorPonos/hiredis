const std = @import("std");

const src_files = &[_][]const u8 {
    "alloc.c",
    "async.c",
    "hiredis.c",
    "net.c",
    "read.c",
    "sds.c",
    "sockcompat.c",
};

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    var mod = b.addModule("libhiredis", .{
        .optimize = optimize,
        .target = target,
        .link_libcpp = true,
    });

    mod.addCSourceFiles(.{
        .files = src_files,
        .language = .c,
    });

    const lib = b.addLibrary(.{
        .name = "hiredis",
        .linkage = .static,
        .root_module = mod,
    });

    lib.installHeadersDirectory(b.path("."), "hiredis", .{
        .include_extensions = &.{".h"},
    });

    b.installArtifact(lib);
}
