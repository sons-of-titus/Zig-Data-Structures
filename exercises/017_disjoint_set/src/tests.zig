const std = @import("std");
const testing = std.testing;
const DisjointSet = @import("main.zig").DisjointSet;

test "initialize disjoint set" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    try testing.expect(ds.size() == 5);
    try testing.expect(try ds.countSets() == 5);
}

test "find" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    // Initially, each element is its own root
    try testing.expect(try ds.find(0) == 0);
    try testing.expect(try ds.find(1) == 1);
    try testing.expect(try ds.find(2) == 2);
}

test "union and connected" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    try ds.unionSets(0, 1);
    try ds.unionSets(2, 3);

    try testing.expect(try ds.connected(0, 1));
    try testing.expect(try ds.connected(2, 3));
    try testing.expect(!try ds.connected(0, 2));
    try testing.expect(!try ds.connected(1, 3));
}

test "transitive union" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    try ds.unionSets(0, 1);
    try ds.unionSets(1, 2);
    try ds.unionSets(3, 4);

    // All should be connected through transitive union
    try testing.expect(try ds.connected(0, 1));
    try testing.expect(try ds.connected(0, 2));
    try testing.expect(try ds.connected(1, 2));
    try testing.expect(try ds.connected(3, 4));
    try testing.expect(!try ds.connected(0, 3));
}

test "count sets" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    try testing.expect(try ds.countSets() == 5);

    try ds.unionSets(0, 1);
    try testing.expect(try ds.countSets() == 4);

    try ds.unionSets(2, 3);
    try testing.expect(try ds.countSets() == 3);

    try ds.unionSets(1, 2);
    try testing.expect(try ds.countSets() == 2);
}

test "out of bounds" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    try testing.expectError(error.OutOfBounds, ds.find(5));
    try testing.expectError(error.OutOfBounds, ds.unionSets(0, 5));
}

