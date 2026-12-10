const std = @import("std");
const c = @import("c");

const buffer = @import("../src/graphics/opengl/buffer.zig");

pub fn run() !void {
    // initing glfw
    if (c.glfwInit() == 0) {
        std.debug.print("zEngine failed to init glfw", .{});
        return;
    }
    defer c.glfwTerminate();

    c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MAJOR, 3);
    c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MINOR, 3);
    c.glfwWindowHint(c.GLFW_OPENGL_PROFILE, c.GLFW_OPENGL_CORE_PROFILE);

    // creating the window handle
    const window = c.glfwCreateWindow(1920, 1080, "zEngine", null, null);

    if (window == null) {
        std.debug.print("zEngine failed to init glfw window :(", .{});
        return;
    }
    defer c.glfwDestroyWindow(window);

    c.glfwMakeContextCurrent(window);
    // v-sync
    c.glfwSwapInterval(1);

    const loader: c.GLADloadproc = @ptrCast(&c.glfwGetProcAddress);
    if (c.gladLoadGLLoader(loader) == 0) {
        std.debug.print("zEngine failed to load glad", .{});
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

    var vao: u32 = 0;
    c.glGenVertexArrays(1, &vao);

    var vbo: u32 = 0;
    c.glGenBuffers(1, &vbo);

    var ebo: u32 = 0;
    c.glGenBuffers(1, &ebo);

    // VERTEX SHADER
    // getting the source data
    // - embedding the file (fastt!!)
    const vs_src: [*c]const u8 = @embedFile("assets/shaders/vertex.glsl");
    const vs: u32 = c.glCreateShader(c.GL_VERTEX_SHADER);
    c.glShaderSource(vs, 1, &vs_src, null);
    c.glCompileShader(vs);

    // FRAGMENT SHADER
    // same for fragment shader
    const fs_src: [*c]const u8 = @embedFile("assets/shaders/fragment.glsl");
    const fs: u32 = c.glCreateShader(c.GL_FRAGMENT_SHADER);
    c.glShaderSource(fs, 1, &fs_src, null);
    c.glCompileShader(fs);

    // making the shader program
    const program = c.glCreateProgram();
    c.glAttachShader(program, vs);
    c.glAttachShader(program, fs);

    // linkign
    c.glLinkProgram(program);

    // deleting the old ones
    c.glDeleteShader(vs);
    c.glDeleteShader(fs);

    c.glBindVertexArray(vao);
    c.glBindBuffer(c.GL_ARRAY_BUFFER, vbo);
    c.glBufferData(c.GL_ARRAY_BUFFER, @sizeOf(f32) * 18, &vertices, c.GL_STATIC_DRAW);

    c.glBindBuffer(c.GL_ELEMENT_ARRAY_BUFFER, ebo);
    c.glBufferData(c.GL_ELEMENT_ARRAY_BUFFER, @sizeOf(f32) * 6, &indices, c.GL_STATIC_DRAW);

    c.glVertexAttribPointer(0, 3, c.GL_FLOAT, c.GL_FALSE, 3 * @sizeOf(f32), @ptrFromInt(0));
    c.glEnableVertexAttribArray(0);

    // so as 0, while window not close
    while (c.glfwWindowShouldClose(window) == 0) {
        c.glfwPollEvents();

        c.glad_glClearColor.?(0.4, 0.4, 0.4, 1);
        c.glad_glClear.?(c.GL_COLOR_BUFFER_BIT);

        c.glUseProgram(program);
        c.glBindVertexArray(vao);
        c.glDrawElements(c.GL_TRIANGLES, 6, c.GL_UNSIGNED_INT, @ptrFromInt(0));
        c.glfwSwapBuffers(window);
    }
}
