const std = @import("std");
const testing = std.testing;
const BTree = @import("main.zig").BTree;

test "initialize B-tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var btree = BTree.init(allocator);
    defer btree.deinit();

    try testing.expect(!btree.search(10));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var btree = BTree.init(allocator);
    defer btree.deinit();

    try btree.insert(10);
    try btree.insert(20);
    try btree.insert(30);
    try btree.insert(40);
    try btree.insert(50);

    try testing.expect(btree.search(10));
    try testing.expect(btree.search(20));
    try testing.expect(btree.search(30));
    try testing.expect(btree.search(40));
    try testing.expect(btree.search(50));
    try testing.expect(!btree.search(100));
}

test "insert many keys" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var btree = BTree.init(allocator);
    defer btree.deinit();

    // Insert enough keys to cause splits
    var i: i32 = 1;
    while (i <= 20) : (i += 1) {
        try btree.insert(i);
    }

    try testing.expect(btree.search(10));
    try testing.expect(btree.search(15));
    try testing.expect(btree.search(20));
}

