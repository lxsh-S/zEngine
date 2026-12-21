const std = @import("std");
const c = @import("c");

const Input = @import("core/input.zig").InputManager;
const Application = @import("core/application.zig").Application;
const Shader = @import("graphics/opengl/shader.zig").Shader;
const VertexArray = @import("graphics/opengl/vertex_array.zig").VertexArray;
const buffer = @import("../src/graphics/opengl/buffer.zig");
const Window = @import("core/window.zig").Window;

pub const recommended_std_options: std.Options = .{
    .logFn = @import("core/log.zig").log,
};

pub fn run() void {
    std.log.info("Beating the shit out of your computer, GL! :)\n", .{});
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const app = Application.init(allocator, .{
        .title = "zEngine",
        .width = null,
        .height = null,
    }) catch |err| {
        std.log.err("Application init failed: '{t}'", .{err});
        return;
    };

    defer app.deinit();

    const vertices = [_]f32{
        0.5,  0.5,  0.0,
        0.5,  -0.5, 0.0,
        -0.5, -0.5, 0.0,
        -0.5, 0.5,  0.0,
    };

    const indices = [_]u32{
        0, 1, 3, //first triangle
        1, 2, 3, //second
    };

    var vao = VertexArray.init(&vertices, &indices);

    // VERTEX SHADER
    const vs_src: [*c]const u8 = @embedFile("assets/shaders/vertex.glsl");

    // FRAGMENT SHADER
    const fs_src: [*c]const u8 = @embedFile("assets/shaders/fragment.glsl");

    const shader = Shader.init(vs_src, fs_src) catch |err| {
        std.log.err("error creating the shader.. : {t}\n", .{err});
        return;
    };

    vao.bind();

    c.glVertexAttribPointer(0, 3, c.GL_FLOAT, c.GL_FALSE, 3 * @sizeOf(f32), @ptrFromInt(0));
    c.glEnableVertexAttribArray(0);

    const speed: f32 = 2;
    const offset_loc = c.glGetUniformLocation(shader.id, "u_offset");

    var offset_x: f32 = 0.0;
    var offset_y: f32 = 0.0;

    // so as 0, while window not close
    while (!app.window.shouldCloseWindow()) {
        app.window.HandleInput();

        // update time
        const current_time = Window.GetTime();
        app.time.update(@floatCast(current_time));

        // input
        if (Input.IsKeyHeld(.A)) {
            // using time now so no vsync issues :) !
            offset_x -= speed * app.time.delta_time;
        }

        if (Input.IsKeyHeld(.D)) {
            offset_x += speed * app.time.delta_time;
        }

        if (Input.IsKeyHeld(.W)) {
            offset_y += speed * app.time.delta_time;
        }

        if (Input.IsKeyHeld(.S)) {
            offset_y -= speed * app.time.delta_time;
        }

        c.glad_glClearColor.?(0.4, 0.4, 0.4, 1);
        c.glad_glClear.?(c.GL_COLOR_BUFFER_BIT);

        shader.bind();
        c.glUniform2f(offset_loc, offset_x, offset_y);
        vao.bind();
        c.glDrawElements(c.GL_TRIANGLES, 6, c.GL_UNSIGNED_INT, @ptrFromInt(0));

        app.window.swapBuffers();
        Input.Clear();
    }

    app.window.HandleInput();

    std.log.info("You saved it today, but will be destroyed someday soon -_-\n", .{});
}
