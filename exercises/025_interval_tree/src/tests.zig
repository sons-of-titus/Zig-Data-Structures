const std = @import("std");
const testing = std.testing;
const IntervalTree = @import("main.zig").IntervalTree;
const Interval = @import("main.zig").Interval;
const ArrayList = std.ArrayList;

test "initialize interval tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var itree = IntervalTree.init(allocator);
    defer itree.deinit();

    try testing.expect(!itree.searchPoint(10));
}

test "insert and search point" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var itree = IntervalTree.init(allocator);
    defer itree.deinit();

    try itree.insert(Interval{ .low = 10, .high = 20 });
    try itree.insert(Interval{ .low = 15, .high = 25 });
    try itree.insert(Interval{ .low = 5, .high = 15 });

    try testing.expect(itree.searchPoint(12)); // In [5,15] and [10,20]
    try testing.expect(itree.searchPoint(18)); // In [10,20] and [15,25]
    try testing.expect(!itree.searchPoint(30)); // Not in any interval
}

test "interval overlaps" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const i1 = Interval{ .low = 10, .high = 20 };
    const i2 = Interval{ .low = 15, .high = 25 };
    const i3 = Interval{ .low = 30, .high = 40 };

    try testing.expect(i1.overlaps(&i2));
    try testing.expect(i2.overlaps(&i1));
    try testing.expect(!i1.overlaps(&i3));
}

