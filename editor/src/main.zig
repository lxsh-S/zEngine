const std = @import("std");
const ze = @import("zEngine_runtime");

pub const std_options = ze.recommended_std_options;

pub fn main() void {
    ze.run();
}
