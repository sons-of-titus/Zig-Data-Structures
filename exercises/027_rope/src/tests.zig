const std = @import("std");
const testing = std.testing;
const Rope = @import("main.zig").Rope;

test "initialize rope" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rope = try Rope.init(allocator, "hello");
    defer rope.deinit();

    try testing.expect(rope.length() == 5);
}

test "char at index" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rope = try Rope.init(allocator, "hello");
    defer rope.deinit();

    try testing.expect(try rope.charAt(0) == 'h');
    try testing.expect(try rope.charAt(4) == 'o');
}

test "concat" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rope1 = try Rope.init(allocator, "Hello");
    defer rope1.deinit();
    var rope2 = try Rope.init(allocator, " World");
    defer rope2.deinit();

    try rope1.concat(&rope2);
    try testing.expect(rope1.length() == 11);
}

