const std = @import("std");
const testing = std.testing;
const Map = @import("main.zig").Map;

test "initialize map" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var map = try Map.init(allocator);
    defer map.deinit();

    try testing.expect(map.isEmpty());
    try testing.expect(map.size() == 0);
}

test "put and get" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var map = try Map.init(allocator);
    defer map.deinit();

    try map.put("key1", 10);
    try map.put("key2", 20);
    try map.put("key3", 30);

    try testing.expect(map.size() == 3);
    try testing.expect((try map.get("key1")) == 10);
    try testing.expect((try map.get("key2")) == 20);
    try testing.expect((try map.get("key3")) == 30);
}

test "update existing key" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var map = try Map.init(allocator);
    defer map.deinit();

    try map.put("key1", 10);
    try map.put("key1", 20);

    try testing.expect(map.size() == 1);
    try testing.expect((try map.get("key1")) == 20);
}

test "get non-existent key" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var map = try Map.init(allocator);
    defer map.deinit();

    try testing.expect((try map.get("nonexistent")) == null);
}

test "contains" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var map = try Map.init(allocator);
    defer map.deinit();

    try map.put("key1", 10);
    try map.put("key2", 20);

    try testing.expect(map.contains("key1"));
    try testing.expect(map.contains("key2"));
    try testing.expect(!map.contains("key3"));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var map = try Map.init(allocator);
    defer map.deinit();

    try map.put("key1", 10);
    try map.put("key2", 20);
    try map.put("key3", 30);

    try testing.expect(try map.remove("key2"));
    try testing.expect(map.size() == 2);
    try testing.expect(!map.contains("key2"));
    try testing.expect((try map.get("key1")) == 10);
    try testing.expect((try map.get("key3")) == 30);
}

