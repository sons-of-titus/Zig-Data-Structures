const std = @import("std");
const testing = std.testing;
const HashTable = @import("main.zig").HashTable;

test "initialize hash table" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try testing.expect(ht.size() == 0);
}

test "put and get" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try ht.put("key1", 10);
    try ht.put("key2", 20);
    try ht.put("key3", 30);

    try testing.expect(ht.size() == 3);
    try testing.expect((try ht.get("key1")) == 10);
    try testing.expect((try ht.get("key2")) == 20);
    try testing.expect((try ht.get("key3")) == 30);
}

test "update existing key" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try ht.put("key1", 10);
    try ht.put("key1", 20);

    try testing.expect(ht.size() == 1);
    try testing.expect((try ht.get("key1")) == 20);
}

test "get non-existent key" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try testing.expect((try ht.get("nonexistent")) == null);
}

test "contains" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try ht.put("key1", 10);
    try ht.put("key2", 20);

    try testing.expect(ht.contains("key1"));
    try testing.expect(ht.contains("key2"));
    try testing.expect(!ht.contains("key3"));
}

test "remove" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try ht.put("key1", 10);
    try ht.put("key2", 20);
    try ht.put("key3", 30);

    try testing.expect(try ht.remove("key2"));
    try testing.expect(ht.size() == 2);
    try testing.expect(!ht.contains("key2"));
    try testing.expect((try ht.get("key1")) == 10);
    try testing.expect((try ht.get("key3")) == 30);
}

test "remove non-existent key" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    try testing.expect(!try ht.remove("nonexistent"));
}

