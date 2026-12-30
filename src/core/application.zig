const std = @import("std");

const SceneManager = @import("../scene/manager.zig").SceneManager;
const Time = @import("time.zig").Time;
const Input = @import("input.zig").InputManager;
const win = @import("window.zig");
const WindowParams = win.WindowParams;
const Window = win.Window;
const event = @import("event.zig");

pub const ApplicationError = error{
    WindowError,
    OutOfMemory,
};

pub const Application = struct {
    scene_manager: *SceneManager,
    window: *Window,
    allocator: std.mem.Allocator,
    time: Time,

    pub fn init(allocator: std.mem.Allocator, params: WindowParams) ApplicationError!*Application {
        const window = Window.init(allocator, params) catch |err| {
            std.log.err("Failed to initialize window: {}", .{err});
            return ApplicationError.WindowError;
        };

        const app = try allocator.create(Application);
        app.* = Application{
            .scene_manager = try .init(allocator),
            .allocator = allocator,
            .window = window,
            // init time
            .time = Time.init(),
        };
        window.setEventCallback(app, eventCallback);

        return app;
    }

    pub fn run(app: *Application) void {
        app.scene_manager.initScene();

        while (!app.window.shouldCloseWindow()) {
            const current_time = Window.GetTime();
            app.time.update(@floatCast(current_time));

            app.window.HandleInput();

            app.scene_manager.updateScene(app.time.delta_time);
            app.window.swapBuffers();

            Input.Clear();
        }

        app.window.HandleInput();
    }

    pub fn eventCallback(self: *Application, ev: event.ZEvent) void {
        Input.Update(ev);
        self.scene_manager.handleEvent(ev);
    }

    pub fn deinit(self: *Application) void {
        self.scene_manager.deinit();
        self.window.deinit(self.allocator);
        self.allocator.destroy(self);
    }

    pub fn pushScene(self: *Application, comptime scene: type, is_active: bool) void {
        self.scene_manager.addScene(scene, is_active) catch |err| {
            std.log.err("failed to push the scene my boiii: {}\n", .{err});
            return;
        };
    }
};
