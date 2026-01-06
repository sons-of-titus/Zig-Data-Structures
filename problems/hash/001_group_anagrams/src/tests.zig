const std = @import("std");
const testing = std.testing;
const groupAnagrams = @import("main.zig").groupAnagrams;

test "group anagrams - example 1" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const strs = [_][]const u8{ "eat", "tea", "tan", "ate", "nat", "bat" };
    const result = try groupAnagrams(&strs, allocator);
    defer {
        for (result.items) |group| {
            group.deinit(allocator);
        }
        result.deinit(allocator);
    }

    try testing.expect(result.items.len == 3);
    // Each group should contain anagrams
    // We can't easily verify exact grouping without sorting, but we can check counts
}

test "group anagrams - single string" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const strs = [_][]const u8{ "a" };
    const result = try groupAnagrams(&strs, allocator);
    defer {
        for (result.items) |group| {
            group.deinit(allocator);
        }
        result.deinit(allocator);
    }

    try testing.expect(result.items.len == 1);
    try testing.expect(result.items[0].items.len == 1);
}

