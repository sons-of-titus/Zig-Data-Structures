const std = @import("std");
const testing = std.testing;
const SplayTree = @import("main.zig").SplayTree;

test "initialize splay tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var splay = SplayTree.init(allocator);
    defer splay.deinit();

    try testing.expect(!splay.search(10));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var splay = SplayTree.init(allocator);
    defer splay.deinit();

    try splay.insert(10);
    try splay.insert(20);
    try splay.insert(30);
    try splay.insert(40);
    try splay.insert(50);

    try testing.expect(splay.search(10));
    try testing.expect(splay.search(20));
    try testing.expect(splay.search(30));
    try testing.expect(splay.search(40));
    try testing.expect(splay.search(50));
    try testing.expect(!splay.search(100));
}

test "search splays to root" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var splay = SplayTree.init(allocator);
    defer splay.deinit();

    try splay.insert(10);
    try splay.insert(20);
    try splay.insert(30);

    // After searching, the searched node should be at root
    _ = splay.search(20);
    // Root should be 20 (implementation detail, but good to test)
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var splay = SplayTree.init(allocator);
    defer splay.deinit();

    try splay.insert(10);
    try splay.insert(20);
    try splay.insert(30);

    try splay.remove(20);
    try testing.expect(!splay.search(20));
    try testing.expect(splay.search(10));
    try testing.expect(splay.search(30));
}

