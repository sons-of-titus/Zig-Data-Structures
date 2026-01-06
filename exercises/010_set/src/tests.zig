const std = @import("std");
const testing = std.testing;
const Set = @import("main.zig").Set;

test "initialize set" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var set = try Set.init(allocator);
    defer set.deinit();

    try testing.expect(set.isEmpty());
    try testing.expect(set.size() == 0);
}

test "add and contains" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var set = try Set.init(allocator);
    defer set.deinit();

    try set.add(10);
    try set.add(20);
    try set.add(30);

    try testing.expect(set.contains(10));
    try testing.expect(set.contains(20));
    try testing.expect(set.contains(30));
    try testing.expect(!set.contains(40));
    try testing.expect(set.size() == 3);
}

test "add duplicate" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var set = try Set.init(allocator);
    defer set.deinit();

    try set.add(10);
    try set.add(10); // Duplicate

    try testing.expect(set.size() == 1);
    try testing.expect(set.contains(10));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var set = try Set.init(allocator);
    defer set.deinit();

    try set.add(10);
    try set.add(20);
    try set.add(30);

    try testing.expect(try set.remove(20));
    try testing.expect(set.size() == 2);
    try testing.expect(!set.contains(20));
    try testing.expect(set.contains(10));
    try testing.expect(set.contains(30));
}

test "remove non-existent" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var set = try Set.init(allocator);
    defer set.deinit();

    try testing.expect(!try set.remove(10));
}

