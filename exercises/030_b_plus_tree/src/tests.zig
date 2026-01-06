const std = @import("std");
const testing = std.testing;
const BPlusTree = @import("main.zig").BPlusTree;

test "initialize B+ tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bptree = BPlusTree.init(allocator);
    defer bptree.deinit();

    try testing.expect((try bptree.search(10)) == null);
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bptree = BPlusTree.init(allocator);
    defer bptree.deinit();

    try bptree.insert(10, 100);
    try bptree.insert(20, 200);
    try bptree.insert(30, 300);
    try bptree.insert(40, 400);

    try testing.expect((try bptree.search(10)) == 100);
    try testing.expect((try bptree.search(20)) == 200);
    try testing.expect((try bptree.search(30)) == 300);
    try testing.expect((try bptree.search(40)) == 400);
    try testing.expect((try bptree.search(25)) == null);
}

test "range query" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bptree = BPlusTree.init(allocator);
    defer bptree.deinit();

    try bptree.insert(10, 100);
    try bptree.insert(20, 200);
    try bptree.insert(30, 300);
    try bptree.insert(40, 400);
    try bptree.insert(50, 500);

    const results = try bptree.rangeQuery(20, 40);
    defer results.deinit();
    // Should contain values for keys 20, 30, 40
    try testing.expect(results.items.len == 3);
}

