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

    const exe = b.addExecutable(.{
        .name = "zEngine",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "zEngine", .module = mod },
            },
        }),
    });

    exe.root_module.addImport("c", c_mod);

    exe.root_module.linkLibrary(glfw_dep.artifact("glfw"));
    exe.root_module.linkLibrary(glad_dep.artifact("glad"));

    b.installArtifact(exe);

    const run_step = b.step("run", "Run the app");

    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);

    run_cmd.step.dependOn(b.getInstallStep());

    run_cmd.addPassthruArgs();

    const mod_tests = b.addTest(.{
        .root_module = mod,
    });

    const run_mod_tests = b.addRunArtifact(mod_tests);

    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });

    const run_exe_tests = b.addRunArtifact(exe_tests);
    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_mod_tests.step);
    test_step.dependOn(&run_exe_tests.step);
}
