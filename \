const std = @import("std");
const c = @import("c");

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

    // so as 0, while window not close
    while (c.glfwWindowShouldClose(window) == 0) {
        c.glfwPollEvents();

        c.glad_glClearColor.?(0.4, 0.4, 0.4, 1);
        c.glad_glClear.?(c.GL_COLOR_BUFFER_BIT);

        c.glfwSwapBuffers(window);
    }
}
