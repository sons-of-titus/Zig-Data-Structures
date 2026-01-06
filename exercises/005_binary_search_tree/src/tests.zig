const std = @import("std");
const testing = std.testing;
const BinarySearchTree = @import("main.zig").BinarySearchTree;

test "initialize BST" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    try testing.expect(bst.isEmpty());
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    try bst.insert(50);
    try bst.insert(30);
    try bst.insert(70);
    try bst.insert(20);
    try bst.insert(40);

    try testing.expect(bst.search(50));
    try testing.expect(bst.search(30));
    try testing.expect(bst.search(70));
    try testing.expect(bst.search(20));
    try testing.expect(bst.search(40));
    try testing.expect(!bst.search(100));
}

test "find min and max" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    try bst.insert(50);
    try bst.insert(30);
    try bst.insert(70);
    try bst.insert(20);
    try bst.insert(40);

    try testing.expect(try bst.findMin() == 20);
    try testing.expect(try bst.findMax() == 70);
}

test "find min/max in empty tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    try testing.expectError(error.EmptyTree, bst.findMin());
    try testing.expectError(error.EmptyTree, bst.findMax());
}

test "remove node" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    try bst.insert(50);
    try bst.insert(30);
    try bst.insert(70);
    try bst.insert(20);
    try bst.insert(40);

    try bst.remove(30);
    try testing.expect(!bst.search(30));
    try testing.expect(bst.search(50));
    try testing.expect(bst.search(20));
    try testing.expect(bst.search(40));
}

test "remove root" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    try bst.insert(50);
    try bst.insert(30);
    try bst.insert(70);

    try bst.remove(50);
    try testing.expect(!bst.search(50));
    try testing.expect(bst.search(30));
    try testing.expect(bst.search(70));
}

