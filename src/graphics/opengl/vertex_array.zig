const c = @import("c");
const buffer = @import("buffer.zig");

pub const VertexArray = struct {
    id: u32,
    vbo: buffer.VertexBuffer,
    ebo: buffer.IndexBuffer,

    pub fn init(vertices: []const f32, indices: []const u32) VertexArray {
        var vao: u32 = 0;

        c.glGenVertexArrays(1, &vao);
        c.glBindVertexArray(vao);

        return .{
            .id = vao,
            .vbo = buffer.VertexBuffer.init(vertices),
            .ebo = buffer.IndexBuffer.init(indices),
        };
    }

    pub fn bind(self: VertexArray) void {
        c.glBindVertexArray(self.id);
    }

    pub fn unbind(self: VertexArray) void {
        _ = self;
        c.glBindVertexArray(0);
    }

    pub fn indexCount(self: VertexArray) usize {
        self.ebo.count;
    }
};
