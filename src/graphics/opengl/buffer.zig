const c = @import("c");

pub const VertexBuffer = struct {
    id: u32,

    pub fn init(vertices: []const f32) VertexBuffer {
        var vbo = VertexBuffer{ .id = 0 };

        c.glGenBuffers(1, &vbo.id);
        c.glBindBuffer(c.GL_ARRAY_BUFFER, vbo.id);
        c.glBufferData(
            c.GL_ARRAY_BUFFER,
            @intCast(@sizeOf(f32) * vertices.len),
            vertices.ptr,
            c.GL_STATIC_DRAW,
        );

        return vbo;
    }

    pub fn bind(self: VertexBuffer) void {
        c.glBindBuffer(c.GL_ARRAY_BUFFER, self.id);
    }

    pub fn unbind(self: VertexBuffer) void {
        _ = self;
        c.glBundBuffer(c.GL_ARRAY_BUFFER, 0);
    }
};

pub const IndexBuffer = struct {
    id: u32,
    count: usize,

    pub fn init(indices: []const u32) IndexBuffer {
        var ebo = IndexBuffer{ .id = 0, .count = indices.len };

        c.glGenBuffers(1, &ebo.id);
        c.glBindBuffer(c.GL_ELEMENT_ARRAY_BUFFER, ebo.id);
        c.glBufferData(c.GL_ELEMENT_ARRAY_BUFFER, @intCast(@sizeOf(u32) * indices.len), indices.ptr, c.GL_STATIC_DRAW);

        return ebo;
    }

    pub fn bind(self: IndexBuffer) void {
        c.glBindBuffer(c.GL_ELEMENT_ARRAY_BUFFER, self.id);
    }

    pub fn unbind(self: IndexBuffer) void {
        _ = self;
        c.glBindBuffer(c.GL_ELEMENT_ARRAY_BUFFER, 0);
    }
};
