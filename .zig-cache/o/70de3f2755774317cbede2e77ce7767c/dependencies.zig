pub const packages = struct {
    pub const @"N-V-__8AAAEGxQC3L4518rIZ6B8VrAtYcM8As4gAAoB8pTQ-" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAAqeDQCMlIfSacDfXem_28x6WqSSNlL-SOZnYLhH" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AACdFSgBQD7teB9tbCMkV6CbZOAg67Mu3sMAakG0G" = struct {
        pub const build_root = "zig-pkg/N-V-__8AACdFSgBQD7teB9tbCMkV6CbZOAg67Mu3sMAakG0G";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AADGbAADcSgAMV_BzmUHtufxO65p2fWn8YYOXU16O" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAFIgAQCJSug37AGy4zypGtiDtUR9wtQa8U74Nm0a" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAGh7bAAD9LH6Hh6HB6br9SDZmRBbRu-_1NNpQ4GL" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAGlRAgBdkf1F-Y410qIz6cV4C62ZAUk_SGeUVriw" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAHQ6ZgBYFiNsBTekqmEC6Tqqa3gTJdYOS6bk8IpK" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAHTdBwAEWsgYzKEVP-WmGT0wYKIJjBtqH1No6y73" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AAKtlAgAAqwksheZkCSajEEPpi2XivNet-_3hZyz2" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AALShqgXkvqYU6f__FrA22SMWmi2TXCJjNTO1m8XJ" = struct {
        pub const available = false;
    };
    pub const @"N-V-__8AANA1igIhUurP4XBUZB1PKtn20JEJ20N7RvUmG5ah" = struct {
        pub const build_root = "zig-pkg/N-V-__8AANA1igIhUurP4XBUZB1PKtn20JEJ20N7RvUmG5ah";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"N-V-__8AAPNEBADrWm8hAlDAIjLV2y6OrKLvd83pa8Djhxa2" = struct {
        pub const available = false;
    };
    pub const @"X11_zig-1.0.0-UuAzbH39wQCn0iCQk7tSjmCv4A8R5D81kXNX19RYcRZ0" = struct {
        pub const available = false;
    };
    pub const @"evdev_proto-5.8.0-SfcL4UozAQApBm-pP5nyp96jfEZp9clFY7Cl6G477dis" = struct {
        pub const available = false;
    };
    pub const @"evdev_zig-7.2.0-wqdBTI8iAQDeZImeMhHFXHjr-PvXqTr6B6WpDbNM9NCT" = struct {
        pub const available = false;
    };
    pub const @"glfw-3.5.1-yvF4PEbALwAuC1DMZZRdH5VPye6SiSxYgmnIAs0dhEbB" = struct {
        pub const build_root = "zig-pkg/glfw-3.5.1-yvF4PEbALwAuC1DMZZRdH5VPye6SiSxYgmnIAs0dhEbB";
        pub const build_zig = @import("glfw-3.5.1-yvF4PEbALwAuC1DMZZRdH5VPye6SiSxYgmnIAs0dhEbB");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "glfw", "N-V-__8AACdFSgBQD7teB9tbCMkV6CbZOAg67Mu3sMAakG0G" },
            .{ "xcode_frameworks", "N-V-__8AALShqgXkvqYU6f__FrA22SMWmi2TXCJjNTO1m8XJ" },
            .{ "evdev_proto", "evdev_proto-5.8.0-SfcL4UozAQApBm-pP5nyp96jfEZp9clFY7Cl6G477dis" },
            .{ "wayland", "wayland-1.26.0-dxEBa8uIAADCPVu8GLlRRaUoU0AK7r5hlZ_XJQ0He41q" },
            .{ "libxkbcommon", "N-V-__8AAGh7bAAD9LH6Hh6HB6br9SDZmRBbRu-_1NNpQ4GL" },
            .{ "xorgproto", "N-V-__8AAHQ6ZgBYFiNsBTekqmEC6Tqqa3gTJdYOS6bk8IpK" },
            .{ "libx11", "N-V-__8AAAEGxQC3L4518rIZ6B8VrAtYcM8As4gAAoB8pTQ-" },
            .{ "libxrandr", "N-V-__8AAGlRAgBdkf1F-Y410qIz6cV4C62ZAUk_SGeUVriw" },
            .{ "libxinerama", "N-V-__8AADGbAADcSgAMV_BzmUHtufxO65p2fWn8YYOXU16O" },
            .{ "libxcursor", "N-V-__8AAKtlAgAAqwksheZkCSajEEPpi2XivNet-_3hZyz2" },
            .{ "libxi", "N-V-__8AAAqeDQCMlIfSacDfXem_28x6WqSSNlL-SOZnYLhH" },
            .{ "libxext", "N-V-__8AAHTdBwAEWsgYzKEVP-WmGT0wYKIJjBtqH1No6y73" },
            .{ "libxrender", "N-V-__8AAPNEBADrWm8hAlDAIjLV2y6OrKLvd83pa8Djhxa2" },
            .{ "libxfixes", "N-V-__8AAFIgAQCJSug37AGy4zypGtiDtUR9wtQa8U74Nm0a" },
        };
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
    pub const @"wayland-1.26.0-dxEBa8uIAADCPVu8GLlRRaUoU0AK7r5hlZ_XJQ0He41q" = struct {
        pub const available = false;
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
    .{ "glfw", "glfw-3.5.1-yvF4PEbALwAuC1DMZZRdH5VPye6SiSxYgmnIAs0dhEbB" },
};
