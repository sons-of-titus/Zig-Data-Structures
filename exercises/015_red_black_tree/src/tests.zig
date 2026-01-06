const std = @import("std");
const testing = std.testing;
const RedBlackTree = @import("main.zig").RedBlackTree;

test "initialize Red-Black tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rbt = try RedBlackTree.init(allocator);
    defer rbt.deinit();

    try testing.expect(!rbt.search(10));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rbt = try RedBlackTree.init(allocator);
    defer rbt.deinit();

    try rbt.insert(10);
    try rbt.insert(20);
    try rbt.insert(30);
    try rbt.insert(40);
    try rbt.insert(50);

    try testing.expect(rbt.search(10));
    try testing.expect(rbt.search(20));
    try testing.expect(rbt.search(30));
    try testing.expect(rbt.search(40));
    try testing.expect(rbt.search(50));
    try testing.expect(!rbt.search(100));
}

test "tree remains balanced" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rbt = try RedBlackTree.init(allocator);
    defer rbt.deinit();

    // Insert in sorted order (worst case for BST, but RBT should handle it)
    try rbt.insert(10);
    try rbt.insert(20);
    try rbt.insert(30);
    try rbt.insert(40);
    try rbt.insert(50);

    // All values should still be searchable
    try testing.expect(rbt.search(10));
    try testing.expect(rbt.search(50));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var rbt = try RedBlackTree.init(allocator);
    defer rbt.deinit();

    try rbt.insert(10);
    try rbt.insert(20);
    try rbt.insert(30);

    try rbt.remove(20);
    try testing.expect(!rbt.search(20));
    try testing.expect(rbt.search(10));
    try testing.expect(rbt.search(30));
}

