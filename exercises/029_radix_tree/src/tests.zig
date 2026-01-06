const std = @import("std");
const testing = std.testing;
const RadixTree = @import("main.zig").RadixTree;

test "initialize radix tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var radix = RadixTree.init(allocator);
    defer radix.deinit();

    try testing.expect(!radix.search("test"));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var radix = RadixTree.init(allocator);
    defer radix.deinit();

    try radix.insert("test");
    try radix.insert("testing");
    try radix.insert("tested");
    try radix.insert("team");

    try testing.expect(radix.search("test"));
    try testing.expect(radix.search("testing"));
    try testing.expect(radix.search("tested"));
    try testing.expect(radix.search("team"));
    try testing.expect(!radix.search("te"));
}

test "startsWith" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var radix = RadixTree.init(allocator);
    defer radix.deinit();

    try radix.insert("test");
    try radix.insert("testing");
    try radix.insert("team");

    try testing.expect(radix.startsWith("te"));
    try testing.expect(radix.startsWith("test"));
    try testing.expect(!radix.startsWith("xyz"));
}

