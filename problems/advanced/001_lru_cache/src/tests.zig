const std = @import("std");
const testing = std.testing;
const LRUCache = @import("main.zig").LRUCache;

test "lru cache - basic operations" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var cache = LRUCache.init(allocator, 2);
    defer cache.deinit();

    try cache.put(1, 1);
    try cache.put(2, 2);
    try testing.expect(cache.get(1) == 1);
    try cache.put(3, 3);
    try testing.expect(cache.get(2) == -1);
    try cache.put(4, 4);
    try testing.expect(cache.get(1) == -1);
    try testing.expect(cache.get(3) == 3);
    try testing.expect(cache.get(4) == 4);
}

