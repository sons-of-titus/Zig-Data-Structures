const std = @import("std");
const testing = std.testing;
const FenwickTree = @import("main.zig").FenwickTree;

test "initialize Fenwick tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 2, 3, 4, 5 };
    var ft = try FenwickTree.init(allocator, &arr);
    defer ft.deinit();
}

test "prefix sum query" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var ft = try FenwickTree.init(allocator, &arr);
    defer ft.deinit();

    try testing.expect(try ft.query(1) == 1);
    try testing.expect(try ft.query(3) == 9); // 1 + 3 + 5
    try testing.expect(try ft.query(6) == 36); // Sum of all
}

test "range query" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var ft = try FenwickTree.init(allocator, &arr);
    defer ft.deinit();

    try testing.expect(try ft.rangeQuery(2, 4) == 15); // 3 + 5 + 7
    try testing.expect(try ft.rangeQuery(1, 3) == 9); // 1 + 3 + 5
}

test "update and query" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var ft = try FenwickTree.init(allocator, &arr);
    defer ft.deinit();

    try ft.update(2, 5); // Add 5 to index 2 (value becomes 8)
    try testing.expect(try ft.query(3) == 14); // 1 + 8 + 5
    try testing.expect(try ft.rangeQuery(2, 4) == 20); // 8 + 5 + 7
}

