const std = @import("std");
const ze = @import("zEngine");
const c = @import("c");

pub const std_options = ze.recommended_std_options;

pub fn main() void {
    try ze.run();
}
