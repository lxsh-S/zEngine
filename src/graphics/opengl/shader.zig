const c = @import("c");

pub const Shader = struct {
    id: u32,

    pub fn init(vs_src: [*c]const u8, fs_src: [*c]const u8) Shader {
        const vs: u32 = c.glCreateShader(c.GL_VERTEX_SHADER);
        c.glShaderSource(vs, 1, &vs_src, null);
        c.glCompileShader(vs);

        const fs: u32 = c.glCreateShader(c.GL_FRAGMENT_SHADER);
        c.glShaderSource(fs, 1, &fs_src, null);
        c.glCompileShader(fs);

        const program = c.glCreateProgram();
        c.glAttachShader(program, vs);
        c.glAttachShader(program, fs);
        c.glLinkProgram(program);

        c.glDeleteShader(vs);
        c.glDeleteShader(fs);

        return .{
            .id = program,
        };
    }

    pub fn bind(self: Shader) void {
        c.glUseProgram(self.id);
    }

    pub fn unbind(self: Shader) void {
        _ = self;
        c.glUseProgram(0);
    }
};
