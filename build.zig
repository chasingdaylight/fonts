//! The fonts are data, not code: a project takes this package through its
//! `build.zig.zon` and reads a file with `b.dependency("fonts", .{}).path(...)`.
//! There is nothing to build.

const std = @import("std");

pub fn build(b: *std.Build) void {
    _ = b;
}
