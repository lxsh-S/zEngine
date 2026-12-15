const std = @import("std");

const win = @import("window.zig");
const WindowParams = win.WindowParams;
const Window = win.Window;
const event = @import("event.zig");

pub const ApplicationError = error{
    WindowError,
    OutOfMemory,
};

pub const Application = struct {
    window: *Window,
    allocator: std.mem.Allocator,

    pub fn init(allocator: std.mem.Allocator, params: WindowParams) ApplicationError!*Application {
        const window = Window.init(allocator, params) catch |err| {
            std.log.err("Failed to initialize window: {}", .{err});
            return ApplicationError.WindowError;
        };

        const app = try allocator.create(Application);
        app.* = Application{
            .allocator = allocator,
            .window = window,
        };
        window.setEventCallback(app, eventCallback);

        return app;
    }

    pub fn eventCallback(self: *Application, ev: event.ZEvent) void {
        _ = self;
        switch (ev) {
            .KeyPressed, .KeyReleased => |k| std.log.info("Event: {s} ({t})", .{ @tagName(ev), k }),
            .MousePressed, .MouseReleased => |b| std.log.info("Event: {s} ({t})", .{ @tagName(ev), b }),
            else => std.log.info("Event: {s}", .{@tagName(ev)}),
        }
    }

    pub fn deinit(self: *Application) void {
        self.window.deinit(self.allocator);
        self.allocator.destroy(self);
    }
};
