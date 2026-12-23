const std = @import("std");
const ze = @import("zEngine_runtime");

const Application = ze.Application;
const VertexArray = ze.VertexArray;
const Shader = ze.Shader;
const Input = ze.Input;
const Window = ze.Window;

pub const std_options = ze.recommended_std_options;

pub const vertices = [_]f32{
    0.5,  0.5,  0.0,
    0.5,  -0.5, 0.0,
    -0.5, -0.5, 0.0,
    -0.5, 0.5,  0.0,
};

pub const indices = [_]u32{
    0, 1, 3, // first trianglr
    1, 2, 3, //second one
};

// vertex shader
const vs_src: [*c]const u8 = @embedFile("../assets/shaders/vertex.glsl");

// fragment shader
const fs_src: [*c]const u8 = @embedFile("../assets/shaders/fragment.glsl");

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

    var vao = VertexArray.init(&vertices, &indices);

    const shader = Shader.init(vs_src, fs_src) catch |err| {
        std.log.err("error creating shader....: {t}\n", .{err});
        return;
    };

    vao.bind();

    ze.glVertexAttribPointer(0, 3, ze.GL_FLOAT, ze.GL_FALSE, 3 * @sizeOf(f32), @ptrFromInt(0));
    ze.glEnableVertexAttribArray(0);

    const speed: f32 = 2;
    const offset_loc = ze.glGetUniformLocation(shader.id, "u_offset");

    var offset_x: f32 = 0.0;
    var offset_y: f32 = 0.0;

    while (!app.window.shouldCloseWindow()) {
        app.window.HandleInput();

        //update time
        const current_time = Window.GetTime();
        app.time.update(@floatCast(current_time));

        // input for the input system
        // will use delta time to prevent speed issues when vsync is off
        if (Input.IsKeyHeld(.A)) {
            offset_x -= speed * app.time.delta_time;
        }

        if (Input.IsKeyHeld(.D)) {
            offset_x += speed * app.time.delta_time;
        }

        if (Input.IsKeyHeld(.S)) {
            offset_y -= speed * app.time.delta_time;
        }

        if (Input.IsKeyHeld(.W)) {
            offset_y += speed * app.time.delta_time;
        }

        ze.glad_glClearColor.?(0.4, 0.4, 0.4, 1);
        ze.glad_glClear.?(ze.GL_COLOR_BUFFER_BIT);

        shader.bind();
        ze.glUniform2f(offset_loc, offset_x, offset_y);
        vao.bind();
        ze.glDrawElements(ze.GL_TRIANGLES, 6, ze.GL_UNSIGNED_INT, @ptrFromInt(0));

        app.window.swapBuffers();
        Input.Clear();
    }

    app.window.HandleInput();

    std.log.info("shutting down!...\n", .{});
}
