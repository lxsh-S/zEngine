const std = @import("std");
const c = @import("c");

const Shader = @import("graphics/opengl/shader.zig").Shader;
const VertexArray = @import("graphics/opengl/vertex_array.zig").VertexArray;
const buffer = @import("../src/graphics/opengl/buffer.zig");

pub const recommended_std_options: std.Options = .{
    .logFn = @import("core/log.zig").log,
};

pub fn run() void {
    std.log.info("Beating the shit out of your computer, GL! :)\n", .{});

    // initing glfw
    if (c.glfwInit() == 0) {
        std.log.err("zEngine failed to init glfw", .{});
        return;
    }
    defer c.glfwTerminate();

    c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MAJOR, 3);
    c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MINOR, 3);
    c.glfwWindowHint(c.GLFW_OPENGL_PROFILE, c.GLFW_OPENGL_CORE_PROFILE);

    // creating the window handle
    const window = c.glfwCreateWindow(1920, 1080, "zEngine", null, null);

    if (window == null) {
        std.log.err("zEngine failed to init glfw window :(", .{});
        return;
    }
    defer c.glfwDestroyWindow(window);

    c.glfwMakeContextCurrent(window);
    // v-sync
    c.glfwSwapInterval(1);

    const loader: c.GLADloadproc = @ptrCast(&c.glfwGetProcAddress);
    if (c.gladLoadGLLoader(loader) == 0) {
        std.log.err("zEngine failed to load glad", .{});
        return;
    }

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
        std.log.err("error creating the shader..\n", .{err});
        return;
    };

    vao.bind();

    c.glVertexAttribPointer(0, 3, c.GL_FLOAT, c.GL_FALSE, 3 * @sizeOf(f32), @ptrFromInt(0));
    c.glEnableVertexAttribArray(0);

    // so as 0, while window not close
    while (c.glfwWindowShouldClose(window) == 0) {
        c.glfwPollEvents();

        c.glad_glClearColor.?(0.4, 0.4, 0.4, 1);
        c.glad_glClear.?(c.GL_COLOR_BUFFER_BIT);

        shader.bind();
        vao.bind();
        c.glDrawElements(c.GL_TRIANGLES, 6, c.GL_UNSIGNED_INT, @ptrFromInt(0));

        c.glfwSwapBuffers(window);
    }

    std.log.info("You saved it today, but will be destroyed someday soon -_-\n", .{});
}
