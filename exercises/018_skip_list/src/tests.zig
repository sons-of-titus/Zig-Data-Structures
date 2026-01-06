const std = @import("std");
const testing = std.testing;
const SkipList = @import("main.zig").SkipList;

test "initialize skip list" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var skipList = SkipList.init(allocator);
    defer skipList.deinit();

    try testing.expect(skipList.isEmpty());
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var skipList = SkipList.init(allocator);
    defer skipList.deinit();

    try skipList.insert(10);
    try skipList.insert(20);
    try skipList.insert(30);
    try skipList.insert(5);
    try skipList.insert(15);

    try testing.expect(skipList.search(10));
    try testing.expect(skipList.search(20));
    try testing.expect(skipList.search(30));
    try testing.expect(skipList.search(5));
    try testing.expect(skipList.search(15));
    try testing.expect(!skipList.search(25));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var skipList = SkipList.init(allocator);
    defer skipList.deinit();

    try skipList.insert(10);
    try skipList.insert(20);
    try skipList.insert(30);

    try testing.expect(try skipList.remove(20));
    try testing.expect(!skipList.search(20));
    try testing.expect(skipList.search(10));
    try testing.expect(skipList.search(30));
}

test "remove non-existent" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var skipList = SkipList.init(allocator);
    defer skipList.deinit();

    try skipList.insert(10);

    try testing.expect(!try skipList.remove(20));
}

