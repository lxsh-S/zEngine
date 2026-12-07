pub const packages = struct {
    pub const @"N-V-__8AACdFSgBQD7teB9tbCMkV6CbZOAg67Mu3sMAakG0G" = struct {
        pub const build_root = "zig-pkg/N-V-__8AACdFSgBQD7teB9tbCMkV6CbZOAg67Mu3sMAakG0G";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AANA1igIhUurP4XBUZB1PKtn20JEJ20N7RvUmG5ah" = struct {
        pub const build_root = "zig-pkg/N-V-__8AANA1igIhUurP4XBUZB1PKtn20JEJ20N7RvUmG5ah";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"X11_zig-1.0.0-UuAzbH39wQCn0iCQk7tSjmCv4A8R5D81kXNX19RYcRZ0" = struct {
        pub const available = false;
    };
    pub const @"evdev_zig-7.2.0-wqdBTI8iAQDeZImeMhHFXHjr-PvXqTr6B6WpDbNM9NCT" = struct {
        pub const available = false;
    };
    pub const @"glfw_zig-1.0.0-NrvYo089GgAB48V3Ke4W7dpQ3618LzQLH2Y_aOYm5jFG" = struct {
        pub const build_root = "zig-pkg/glfw_zig-1.0.0-NrvYo089GgAB48V3Ke4W7dpQ3618LzQLH2Y_aOYm5jFG";
        pub const build_zig = @import("glfw_zig-1.0.0-NrvYo089GgAB48V3Ke4W7dpQ3618LzQLH2Y_aOYm5jFG");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "glfw", "N-V-__8AACdFSgBQD7teB9tbCMkV6CbZOAg67Mu3sMAakG0G" },
            .{ "toolbox", "toolbox-2.3.1-kRAu4OOaAAA15_4GKy9PeeZXvdc3s0JQnwUz3cpQe2u9" },
            .{ "wayland_zig", "wayland_zig-1.0.0-JmY-jxN7CgCDjeP2m_bHtGSStbjtT1ocd8jiL5-5dZmD" },
            .{ "X11_zig", "X11_zig-1.0.0-UuAzbH39wQCn0iCQk7tSjmCv4A8R5D81kXNX19RYcRZ0" },
            .{ "vulkan_zig", "vulkan_zig-1.0.3-p2wg3pnwkAH9I38iwvYtC_rGJwrMTW36CwecZHDL-WMN" },
            .{ "evdev_zig", "evdev_zig-7.2.0-wqdBTI8iAQDeZImeMhHFXHjr-PvXqTr6B6WpDbNM9NCT" },
        };
    };
    pub const @"toolbox-2.3.1-kRAu4OOaAAA15_4GKy9PeeZXvdc3s0JQnwUz3cpQe2u9" = struct {
        pub const build_root = "zig-pkg/toolbox-2.3.1-kRAu4OOaAAA15_4GKy9PeeZXvdc3s0JQnwUz3cpQe2u9";
        pub const build_zig = @import("toolbox-2.3.1-kRAu4OOaAAA15_4GKy9PeeZXvdc3s0JQnwUz3cpQe2u9");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
    pub const @"vulkan_zig-1.0.3-p2wg3pnwkAH9I38iwvYtC_rGJwrMTW36CwecZHDL-WMN" = struct {
        pub const build_root = "zig-pkg/vulkan_zig-1.0.3-p2wg3pnwkAH9I38iwvYtC_rGJwrMTW36CwecZHDL-WMN";
        pub const build_zig = @import("vulkan_zig-1.0.3-p2wg3pnwkAH9I38iwvYtC_rGJwrMTW36CwecZHDL-WMN");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "Vulkan-Headers", "N-V-__8AANA1igIhUurP4XBUZB1PKtn20JEJ20N7RvUmG5ah" },
            .{ "toolbox", "toolbox-2.3.1-kRAu4OOaAAA15_4GKy9PeeZXvdc3s0JQnwUz3cpQe2u9" },
        };
    };
    pub const @"wayland_zig-1.0.0-JmY-jxN7CgCDjeP2m_bHtGSStbjtT1ocd8jiL5-5dZmD" = struct {
        pub const available = false;
    };
    pub const @"zig_glad-0.0.4-6OirnlHXBgAnuMR-izdxXDhV3dvnWw0V90kslFx8_zzB" = struct {
        pub const build_root = "zig-pkg/zig_glad-0.0.4-6OirnlHXBgAnuMR-izdxXDhV3dvnWw0V90kslFx8_zzB";
        pub const build_zig = @import("zig_glad-0.0.4-6OirnlHXBgAnuMR-izdxXDhV3dvnWw0V90kslFx8_zzB");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "glfw_zig", "glfw_zig-1.0.0-NrvYo089GgAB48V3Ke4W7dpQ3618LzQLH2Y_aOYm5jFG" },
    .{ "zig_glad", "zig_glad-0.0.4-6OirnlHXBgAnuMR-izdxXDhV3dvnWw0V90kslFx8_zzB" },
};
