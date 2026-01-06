const std = @import("std");
const testing = std.testing;
const SuffixArray = @import("main.zig").SuffixArray;

test "initialize suffix array" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const text = "banana";
    var sa = try SuffixArray.init(allocator, text);
    defer sa.deinit();
}

test "search pattern" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const text = "banana";
    var sa = try SuffixArray.init(allocator, text);
    defer sa.deinit();

    try testing.expect(sa.contains("ana"));
    try testing.expect(sa.contains("ban"));
    try testing.expect(sa.contains("banana"));
    try testing.expect(!sa.contains("xyz"));
}

test "count occurrences" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const text = "banana";
    var sa = try SuffixArray.init(allocator, text);
    defer sa.deinit();

    try testing.expect(sa.countOccurrences("ana") == 2);
    try testing.expect(sa.countOccurrences("ban") == 1);
    try testing.expect(sa.countOccurrences("a") == 3);
}

