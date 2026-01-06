const std = @import("std");
const testing = std.testing;
const SegmentTree = @import("main.zig").SegmentTree;

test "initialize segment tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 2, 3, 4, 5 };
    var segTree = try SegmentTree.init(allocator, &arr);
    defer segTree.deinit();
}

test "query range sum" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var segTree = try SegmentTree.init(allocator, &arr);
    defer segTree.deinit();

    try testing.expect(try segTree.query(0, 2) == 9); // 1 + 3 + 5
    try testing.expect(try segTree.query(1, 3) == 15); // 3 + 5 + 7
    try testing.expect(try segTree.query(0, 5) == 36); // Sum of all
}

test "update and query" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var segTree = try SegmentTree.init(allocator, &arr);
    defer segTree.deinit();

    try segTree.update(1, 10);
    try testing.expect(try segTree.query(1, 3) == 22); // 10 + 5 + 7
    try testing.expect(try segTree.query(0, 1) == 11); // 1 + 10
}

test "single element query" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var segTree = try SegmentTree.init(allocator, &arr);
    defer segTree.deinit();

    try testing.expect(try segTree.query(2, 2) == 5);
    try testing.expect(try segTree.query(0, 0) == 1);
}

