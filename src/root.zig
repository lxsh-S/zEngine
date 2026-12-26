const std = @import("std");
pub const c = @import("c");

pub const ZEvent = @import("core/event.zig").ZEvent;
pub const Input = @import("core/input.zig").InputManager;
pub const Application = @import("core/application.zig").Application;
pub const Shader = @import("graphics/opengl/shader.zig").Shader;
pub const VertexArray = @import("graphics/opengl/vertex_array.zig").VertexArray;
pub const buffer = @import("../src/graphics/opengl/buffer.zig");
pub const Window = @import("core/window.zig").Window;

pub const recommended_std_options: std.Options = .{
    .logFn = @import("core/log.zig").log,
};
