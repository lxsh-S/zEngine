const std = @import("std");
const c = @import("c");
const Window = @import("window.zig").Window;

pub const MouseButton = enum(u8) {
    Left = 0,
    Right = 1,
    Middle = 2,
    Button3 = 3,
    Button4 = 4,
    Button5 = 5,
    Button6 = 6,
    Button7 = 7,
};

pub const Key = enum(u16) {
    Unknown = 0,
    Space = 32,
    Apostrophe = 39,
    Comma = 44,
    Minus = 45,
    Period = 46,
    Slash = 47,
    Num0 = 48,
    Num1 = 49,
    Num2 = 50,
    Num3 = 51,
    Num4 = 52,
    Num5 = 53,
    Num6 = 54,
    Num7 = 55,
    Num8 = 56,
    Num9 = 57,
    Semicolon = 59,
    Equal = 61,
    A = 65,
    B = 66,
    C = 67,
    D = 68,
    E = 69,
    F = 70,
    G = 71,
    H = 72,
    I = 73,
    J = 74,
    K = 75,
    L = 76,
    M = 77,
    N = 78,
    O = 79,
    P = 80,
    Q = 81,
    R = 82,
    S = 83,
    T = 84,
    U = 85,
    V = 86,
    W = 87,
    X = 88,
    Y = 89,
    Z = 90,
    LeftBracket = 91,
    Backslash = 92,
    RightBracket = 93,
    GraveAccent = 96,
    World1 = 161,
    World2 = 162,
    Escape = 256,
    Enter = 257,
    Tab = 258,
    Backspace = 259,
    Insert = 22260,
    Delete = 261,
    Right = 262,
    Left = 263,
    Down = 264,
    Up = 265,
    PageUp = 266,
    PageDown = 267,
    Home = 268,
    End = 269,
    CapsLock = 280,
    ScrollLock = 281,
    NumLock = 282,
    PrintScreen = 283,
    Pause = 284,
    F1 = 290,
    F2 = 291,
    F3 = 292,
    F4 = 293,
    F5 = 294,
    F6 = 295,
    F7 = 296,
    F8 = 297,
    F9 = 298,
    F10 = 299,
    F11 = 300,
    F12 = 301,
    F13 = 302,
    F14 = 303,
    F15 = 304,
    F16 = 305,
    F17 = 306,
    F18 = 307,
    F19 = 308,
    F20 = 309,
    F21 = 310,
    F22 = 311,
    F23 = 312,
    F24 = 313,
    F25 = 314,
    Kp0 = 320,
    Kp1 = 321,
    Kp2 = 322,
    Kp3 = 323,
    Kp4 = 324,
    Kp5 = 325,
    Kp6 = 326,
    Kp7 = 327,
    Kp8 = 328,
    Kp9 = 329,
    KpDecimal = 330,
    KpDivide = 331,
    KpMultiply = 332,
    KpSubtract = 333,
    KpAdd = 334,
    KpEnter = 335,
    KpEqual = 336,
    LeftShift = 340,
    LeftControl = 341,
    LeftAlt = 342,
    LeftSuper = 343,
    RightShift = 344,
    RightControl = 345,
    RightAlt = 346,
    RightSuper = 347,
    Menu = 348,

    // mapping our type to glfw
    pub fn fromGLFW(key: c_int) Key {
        return switch (key) {
            c.GLFW_KEY_SPACE => .Space,
            c.GLFW_KEY_APOSTROPHE => .Apostrophe,
            c.GLFW_KEY_COMMA => .Comma,
            c.GLFW_KEY_MINUS => .Minus,
            c.GLFW_KEY_PERIOD => .Period,
            c.GLFW_KEY_SLASH => .Slash,
            c.GLFW_KEY_0 => .Num0,
            c.GLFW_KEY_1 => .Num1,
            c.GLFW_KEY_2 => .Num2,
            c.GLFW_KEY_3 => .Num3,
            c.GLFW_KEY_4 => .Num4,
            c.GLFW_KEY_5 => .Num5,
            c.GLFW_KEY_6 => .Num6,
            c.GLFW_KEY_7 => .Num7,
            c.GLFW_KEY_8 => .Num8,
            c.GLFW_KEY_9 => .Num9,
            c.GLFW_KEY_SEMICOLON => .Semicolon,
            c.GLFW_KEY_EQUAL => .Equal,
            c.GLFW_KEY_A => .A,
            c.GLFW_KEY_B => .B,
            c.GLFW_KEY_C => .C,
            c.GLFW_KEY_D => .D,
            c.GLFW_KEY_E => .E,
            c.GLFW_KEY_F => .F,
            c.GLFW_KEY_G => .G,
            c.GLFW_KEY_H => .H,
            c.GLFW_KEY_I => .I,
            c.GLFW_KEY_J => .J,
            c.GLFW_KEY_K => .K,
            c.GLFW_KEY_L => .L,
            c.GLFW_KEY_M => .M,
            c.GLFW_KEY_N => .N,
            c.GLFW_KEY_O => .O,
            c.GLFW_KEY_P => .P,
            c.GLFW_KEY_Q => .Q,
            c.GLFW_KEY_R => .R,
            c.GLFW_KEY_S => .S,
            c.GLFW_KEY_T => .T,
            c.GLFW_KEY_U => .U,
            c.GLFW_KEY_V => .V,
            c.GLFW_KEY_W => .W,
            c.GLFW_KEY_X => .X,
            c.GLFW_KEY_Y => .Y,
            c.GLFW_KEY_Z => .Z,
            else => .Unknown,
        };
    }
};

pub const ZEvent = union(enum) {
    WindowClose,
    WindowResize: struct { width: u32, height: u32 },
    FramebufferResize: struct { width: u32, height: u32 },
    ContentScaleChange: struct { x: f32, y: f32 },
    KeyPressed: Key,
    KeyReleased: Key,
    KeyRepeated: Key,
    CharInput: u32,
    MouseScroll: struct { x: f32, y: f32 },
    MouseMove: struct { x: f32, y: f32 },
    MousePressed: MouseButton,
    MouseReleased: MouseButton,
};

inline fn getWindowFromGLFW(window: ?*c.GLFWwindow) *Window {
    const ptr = c.glfwGetWindowUserPointer(window).?;
    return @ptrCast(@alignCast(ptr));
}

pub fn keyCallback(window: ?*c.GLFWwindow, key: c_int, scancode: c_int, action: c_int, mods: c_int) callconv(.c) void {
    _ = scancode;
    _ = mods;

    const win = getWindowFromGLFW(window);
    const k = Key.fromGLFW(key);

    switch (action) {
        c.GLFW_PRESS => win.dispatchEvent(.{ .KeyPressed = k }),
        c.GLFW_RELEASE => win.dispatchEvent(.{ .KeyReleased = k }),
        else => {},
    }
}

pub fn mouseButtonCallback(window: ?*c.GLFWwindow, btn: c_int, action: c_int, mods: c_int) callconv(.c) void {
    _ = mods;

    const isPress = action == c.GLFW_PRESS;
    const isRelease = action == c.GLFW_RELEASE;
    if (!isPress and !isRelease) {
        return;
    }

    if (btn < 0 or btn > 7) {
        return;
    }

    const win = getWindowFromGLFW(window);
    const button: MouseButton = @fromBackingInt(@intCast(@as(u8, @intCast(btn))));

    const ev: ZEvent = if (isPress)
        ZEvent{ .MousePressed = button }
    else
        ZEvent{ .MouseReleased = button };

    win.dispatchEvent(ev);
}

pub fn keyButtonCallback(window: ?*c.GLFWwindow, key: c_int, scancode: c_int, action: c_int, mods: c_int) callconv(.c) void {
    _ = mods;
    _ = scancode;

    const win = getWindowFromGLFW(window);
    const mappedKey = Key.fromGLFW(key);
    if (mappedKey == .Unknown) {
        std.log.warn("found unknown key code: {}", .{key});
        return;
    }

    var ev: ZEvent = undefined;
    if (action == c.GLFW_PRESS) {
        ev = ZEvent{ .KeyPressed = mappedKey };
    } else if (action == c.GLFW_REPEAT) {
        ev = ZEvent{ .KeyRepeated = mappedKey };
    } else if (action == c.GLFW_RELEASE) {
        ev = ZEvent{ .KeyReleased = mappedKey };
    }

    win.dispatchEvent(ev);
}

pub fn windowResizeCallback(window: ?*c.GLFWwindow, width: c_int, height: c_int) callconv(.c) void {
    const win = getWindowFromGLFW(window);
    win.setSize(@intCast(width), @intCast(height));

    const ev = ZEvent{ .WindowResize = .{
        .height = @intCast(height),
        .width = @intCast(width),
    } };

    win.dispatchEvent(ev);
}

pub fn framebufferSizeCallback(window: ?*c.GLFWwindow, width: c_int, height: c_int) callconv(.c) void {
    c.glViewport(0, 0, @intCast(width), @intCast(height));

    const win = getWindowFromGLFW(window);

    const ev = ZEvent{ .FramebufferResize = .{
        .height = @intCast(height),
        .width = @intCast(width),
    } };

    win.dispatchEvent(ev);
}

pub fn contentScaleCallback(window: ?*c.GLFWwindow, xscale: f32, yscale: f32) callconv(.c) void {
    const win = getWindowFromGLFW(window);

    const ev = ZEvent{ .ContentScaleChange = .{ .x = xscale, .y = yscale } };
    win.dispatchEvent(ev);
}

pub fn windowCloseCallback(window: ?*c.GLFWwindow) callconv(.c) void {
    const win = getWindowFromGLFW(window);
    const ev: ZEvent = .WindowClose;
    win.dispatchEvent(ev);
}

pub fn cursorPosCallback(window: ?*c.GLFWwindow, x: f64, y: f64) callconv(.c) void {
    const win = getWindowFromGLFW(window);

    const ev = ZEvent{ .MouseScroll = .{ .x = @floatCast(x), .y = @floatCast(y) } };
    win.dispatchEvent(ev);
}

pub fn cursorScrollCallback(window: ?*c.GLFWwindow, x: f64, y: f64) callconv(.c) void {
    const win = getWindowFromGLFW(window);

    const ev = ZEvent{ .MouseScroll = .{ .x = @floatCast(x), .y = @floatCast(y) } };

    win.dispatchEvent(ev);
}

pub fn charCallback(window: ?*c.GLFWwindow, codepoint: c_uint) callconv(.c) void {
    const win = getWindowFromGLFW(window);

    const ev = ZEvent{ .CharInput = @intCast(codepoint) };
    win.dispatchEvent(ev);
}
