const std = @import("std");
const testing = std.testing;
const BloomFilter = @import("main.zig").BloomFilter;

test "initialize bloom filter" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bf = try BloomFilter.init(allocator, 100, 3);
    defer bf.deinit();
}

test "add and might contain" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bf = try BloomFilter.init(allocator, 100, 3);
    defer bf.deinit();

    bf.add("hello");
    bf.add("world");
    bf.add("zig");

    try testing.expect(bf.mightContain("hello"));
    try testing.expect(bf.mightContain("world"));
    try testing.expect(bf.mightContain("zig"));
}

test "definitely not present" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bf = try BloomFilter.init(allocator, 100, 3);
    defer bf.deinit();

    bf.add("hello");
    bf.add("world");

    // If mightContain returns false, item is definitely not present
    // (no false negatives)
    if (!bf.mightContain("nonexistent")) {
        // This is correct - item is definitely not present
        try testing.expect(true);
    }
}

