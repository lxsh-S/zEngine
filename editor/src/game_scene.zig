const ze = @import("zEngine_runtime");
const std = @import("std");
const c = ze.c;

const VertexArray = ze.VertexArray;
const Shader = ze.Shader;
const Input = ze.Input;
const gl = ze.gl;

const vertices = [_]f32{
    0.5,  0.5,  0.0,
    0.5,  -0.5, 0.0,
    -0.5, -0.5, 0.0,
    -0.5, 0.5,  0.0,
};

const indices = [_]u32{
    0, 1, 3,
    1, 2, 3,
};

const speed: f32 = 2.0;

const vs_src: [*c]const u8 = @embedFile("assets/shaders/vertex.glsl");
const fs_src: [*c]const u8 = @embedFile("assets/shaders/fragment.glsl");

pub const GameScene = struct {
    allocator: std.mem.Allocator,
    shader: Shader,
    vao: VertexArray,
    offset_x: f32,
    offset_y: f32,

    pub fn onStartup(self: *GameScene, allocator: std.mem.Allocator) void {
        std.log.info("Starting the game scene", .{});

        self.offset_x = 0;
        self.offset_y = 0;
        self.allocator = allocator;
        self.vao = VertexArray.init(&vertices, &indices);
        self.shader = ze.Shader.init(vs_src, fs_src) catch |err| {
            std.log.err("error creating the shader: {}\n", .{err});
            return;
        };

        self.vao.bind();
        c.glVertexAttribPointer(0, 3, c.GL_FLOAT, c.GL_FALSE, 3 * @sizeOf(f32), @ptrFromInt(0));
        c.glEnableVertexAttribArray(0);
    }

    pub fn onUpdate(self: *GameScene, delta_time: f32) void {
        const offset_loc = c.glGetUniformLocation(self.shader.id, "u_offset");

        if (Input.IsKeyHeld(.A)) {
            self.offset_x -= speed * delta_time;
        }

        if (Input.IsKeyHeld(.D)) {
            self.offset_x += speed * delta_time;
        }

        if (Input.IsKeyHeld(.W)) {
            self.offset_y += speed * delta_time;
        }

        if (Input.IsKeyHeld(.S)) {
            self.offset_y -= speed * delta_time;
        }

        c.glClearColor(0.4, 0.4, 0.4, 1);
        c.glClear(c.GL_COLOR_BUFFER_BIT);

        self.shader.bind();
        c.glUniform2f(offset_loc, self.offset_x, self.offset_y);
        self.vao.bind();
        c.glDrawElements(c.GL_TRIANGLES, 6, c.GL_UNSIGNED_INT, @ptrFromInt(0));
    }

    pub fn onEvent(self: *GameScene, e: ze.ZEvent) void {
        _ = self;
        _ = e;
    }

    pub fn onCleanup(self: *GameScene, allocator: std.mem.Allocator) void {
        _ = self;
        _ = allocator;

        std.log.info("Game Scene is cleaning up.....", .{});
    }
};
