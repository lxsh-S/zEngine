const std = @import("std");
const ze = @import("zEngine_runtime");
const c = ze.c;

const GameScene = @import("game_scene.zig").GameScene;
const Application = ze.Application;
const VertexArray = ze.VertexArray;
const Shader = ze.Shader;
const Input = ze.Input;
const Window = ze.Window;

pub const std_options = ze.recommended_std_options;

pub fn main() void {
    std.log.info("startin zEngine...", .{});

    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();

    const allocator = gpa.allocator();

    const app = Application.init(allocator, .{
        .title = "zEngine",
        .width = null,
        .height = null,
    }) catch |err| {
        std.log.err("engine init failed: {}", .{err});
        return;
    };

    defer app.deinit();

    app.pushScene(GameScene, true);
    app.run();
}
