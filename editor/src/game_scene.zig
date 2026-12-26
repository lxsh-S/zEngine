const zp = @import("zEngine_runtime");

const VertexArray = zp.VertexArray;
const Shader = zp.Shader;
const Input = zp.Input;
const gl = zp.gl;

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

const vs_src: [*c]const u8 = @embedFile("assets/shaders/vertex.glsl");
const fs_src: [*c]const u8 = @embedFile("assets/shaders/fragment.glsl");
