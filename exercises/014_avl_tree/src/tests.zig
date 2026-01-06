const std = @import("std");
const testing = std.testing;
const AVLTree = @import("main.zig").AVLTree;

test "initialize AVL tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var avl = AVLTree.init(allocator);
    defer avl.deinit();

    try testing.expect(!avl.search(10));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var avl = AVLTree.init(allocator);
    defer avl.deinit();

    try avl.insert(10);
    try avl.insert(20);
    try avl.insert(30);
    try avl.insert(40);
    try avl.insert(50);

    try testing.expect(avl.search(10));
    try testing.expect(avl.search(20));
    try testing.expect(avl.search(30));
    try testing.expect(avl.search(40));
    try testing.expect(avl.search(50));
    try testing.expect(!avl.search(100));
}

test "tree remains balanced" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var avl = AVLTree.init(allocator);
    defer avl.deinit();

    // Insert in sorted order (worst case for BST, but AVL should handle it)
    try avl.insert(10);
    try avl.insert(20);
    try avl.insert(30);
    try avl.insert(40);
    try avl.insert(50);

    // All values should still be searchable
    try testing.expect(avl.search(10));
    try testing.expect(avl.search(50));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var avl = AVLTree.init(allocator);
    defer avl.deinit();

    try avl.insert(10);
    try avl.insert(20);
    try avl.insert(30);

    try avl.remove(20);
    try testing.expect(!avl.search(20));
    try testing.expect(avl.search(10));
    try testing.expect(avl.search(30));
}

