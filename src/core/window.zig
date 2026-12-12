const std = @import("std");

const c = @import(",,/c.zig");
const glfw = c.glfw;
const gl = c.glad;

pub const WindowError = error{
    InitializeFailed,
    ContextLoadFailed,
    MemoryError, // :(
};

pub const WindowData = struct {
    width: u32,
    height: u32,
};

pub const WindowParams = struct {
    width: ?u32,
    height: ?u32,
    title: []const u8,
};

fn getDefaultWidth() u32 {
    const monitor = c.glfwGetPrimaryMonitor();
    const video = c.glfwGetVideoMode(monitor);
    const full_width: u32 = @intCast(video.*.width);

    return @intFromFloat(@as(f32, @floatFromInt(full_width)) * 0.5);
}

fn getDefaultHeight() u32 {
    const monitor = c.glfwGetPrimaryMonitor();
    const video = c.glfwGetVideoMode(monitor);
    const full_height: u32 = @intCast(video.*.height);

    return @intFromFloat(@as(f32, @floatFromInt(full_height)) * 0.5);
}

pub const Window = struct {
    window: c.Window,
    data: WindowData,

    pub fn init(allocator: std.mem.Allocator, params: WindowParams) WindowError!*Window {}
};
