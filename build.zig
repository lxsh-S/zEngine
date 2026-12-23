const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // glad and glfw dependency
    const glfw_dep = b.dependency("glfw", .{ .target = target, .optimize = optimize });
    const glad_dep = b.dependency("zig_glad", .{ .target = target, .optimize = optimize });

    const glfw_lib = glfw_dep.artifact("glfw");
    const glad_lib = glad_dep.artifact("glad");

    const translate_c = b.addTranslateC(.{
        .root_source_file = b.path("src/c.h"),
        .target = target,
        .optimize = optimize,
    });

    translate_c.addIncludePath(glfw_lib.getEmittedIncludeTree());
    translate_c.addIncludePath(glad_lib.getEmittedIncludeTree());

    const c_mod = translate_c.createModule();

    const mod = b.addModule("zEngine", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
    });

    mod.addImport("c", c_mod);

    // link the library
    mod.linkLibrary(glfw_dep.artifact("glfw"));
    mod.linkLibrary(glad_dep.artifact("glad"));

    const check = b.step("check", "check if the lib compiles");
    const lib_check = b.createModule(.{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    lib_check.linkLibrary(glfw_dep.artifact("glfw"));
    lib_check.linkLibrary(glad_dep.artifact("glad"));

    const check_compile = b.addObject(.{
        .name = "zephyr_runtime_check",
        .root_module = lib_check,
    });

    check.dependOn(&check_compile.step);
}
