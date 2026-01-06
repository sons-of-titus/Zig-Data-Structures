const std = @import("std");
const testing = std.testing;
const Treap = @import("main.zig").Treap;

test "initialize treap" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var treap = Treap.init(allocator);
    defer treap.deinit();

    try testing.expect(!treap.search(10));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var treap = Treap.init(allocator);
    defer treap.deinit();

    try treap.insert(10);
    try treap.insert(20);
    try treap.insert(30);
    try treap.insert(5);
    try treap.insert(15);

    try testing.expect(treap.search(10));
    try testing.expect(treap.search(20));
    try testing.expect(treap.search(30));
    try testing.expect(treap.search(5));
    try testing.expect(treap.search(15));
    try testing.expect(!treap.search(25));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var treap = Treap.init(allocator);
    defer treap.deinit();

    try treap.insert(10);
    try treap.insert(20);
    try treap.insert(30);

    try treap.remove(20);
    try testing.expect(!treap.search(20));
    try testing.expect(treap.search(10));
    try testing.expect(treap.search(30));
}

