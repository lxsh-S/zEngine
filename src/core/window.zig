const std = @import("std");
const event = @import("event.zig");

const c = @import("c");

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
    window: *c.GLFWwindow,
    data: WindowData,

    event_fn: *const fn (*anyopaque, event.ZEvent) void = undefined,
    event_ctx: *anyopaque = undefined,

    pub fn init(allocator: std.mem.Allocator, params: WindowParams) WindowError!*Window {
        if (c.glfwInit() == 0) {
            std.log.err("Failed to initialize glfw!\n", .{});
            return WindowError.InitializeFailed;
        }
        errdefer c.glfwTerminate();

        c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MAJOR, 3);
        c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MINOR, 3);
        c.glfwWindowHint(c.GLFW_OPENGL_PROFILE, c.GLFW_OPENGL_CORE_PROFILE);

        const title = allocator.dupeSentinel(u8, params.title, 0) catch |err| {
            std.log.err("failed to duplicate window title: .{}", .{err});
            return WindowError.MemoryError;
        };

        defer allocator.free(title);

        const width = if (params.width) |w| w else getDefaultWidth();
        const height = if (params.height) |h| h else getDefaultHeight();

        const window = c.glfwCreateWindow(@intCast(width), @intCast(height), title, null, null) orelse {
            std.log.err("failed to init a glfw window!", .{});
            return WindowError.InitializeFailed;
        };
        errdefer c.glfwDestroyWindow(window);

        c.glfwMakeContextCurrent(window);
        Window.SetVsync(false);

        const loader: c.GLADloadproc = @ptrCast(&c.glfwGetProcAddress);
        if (c.gladLoadGLLoader(loader) == 0) {
            std.log.err("failed to load glad\n", .{});
            return WindowError.ContextLoadFailed;
        }

        const win = allocator.create(Window) catch |err| {
            std.log.err("failed to allocate window!: .{t}", .{err});
            return WindowError.MemoryError;
        };

        win.* = Window{ .window = window, .data = WindowData{
            .width = width,
            .height = height,
        } };

        var fb_width: c_int = undefined;
        var fb_height: c_int = undefined;
        c.glfwGetFramebufferSize(window, &fb_width, &fb_height);
        c.glViewport(0, 0, fb_width, fb_height);

        return win;
    }

    pub fn setEventCallback(self: *Window, context: anytype, comptime callback: fn (@TypeOf(context), event.ZEvent) void) void {
        const Ctx = @TypeOf(context);
        self.event_fn = struct {
            fn dispatch(ctx: *anyopaque, ev: event.ZEvent) void {
                callback(@as(Ctx, @ptrCast(@alignCast(ctx))), ev);
            }
        }.dispatch;
        self.event_ctx = @ptrCast(context);

        c.glfwSetWindowUserPointer(self.window, @ptrCast(self));

        c.glfwSetWindowUserPointer(self.window, @ptrCast(self));
        _ = c.glfwSetMouseButtonCallback(self.window, event.mouseButtonCallback);
        _ = c.glfwSetKeyCallback(self.window, event.keyButtonCallback);
        _ = c.glfwSetCharCallback(self.window, event.charCallback);
        _ = c.glfwSetWindowSizeCallback(self.window, event.windowResizeCallback);
        _ = c.glfwSetFramebufferSizeCallback(self.window, event.framebufferSizeCallback);
        _ = c.glfwSetWindowContentScaleCallback(self.window, event.contentScaleCallback);
        _ = c.glfwSetWindowCloseCallback(self.window, event.windowCloseCallback);
        _ = c.glfwSetCursorPosCallback(self.window, event.cursorPosCallback);
        _ = c.glfwSetScrollCallback(self.window, event.cursorScrollCallback);
    }

    pub fn SetVsync(value: bool) void {
        c.glfwSwapInterval(@intFromBool(value));
    }

    pub fn setSize(self: *Window, width: u32, height: u32) void {
        self.data.width = width;
        self.data.height = height;
    }

    pub fn HandleInput(_: *const Window) void {
        c.glfwPollEvents();
    }

    pub fn swapBuffers(self: *const Window) void {
        c.glfwSwapBuffers(self.window);
    }

    pub fn shouldCloseWindow(self: *const Window) bool {
        return c.glfwWindowShouldClose(self.window) != 0;
    }

    pub fn deinit(self: *Window, allocator: std.mem.Allocator) void {
        c.glfwTerminate();
        c.glfwDestroyWindow(self.window);
        allocator.destroy(self);
    }

    pub fn dispatchEvent(self: *Window, ev: event.ZEvent) void {
        self.event_fn(self.event_ctx, ev);
    }

    // get time from glfw for
    // delta time
    pub fn GetTime() f64 {
        return c.glfwGetTime();
    }
};
