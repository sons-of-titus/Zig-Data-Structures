const std = @import("std");
const testing = std.testing;
const Trie = @import("main.zig").Trie;

test "initialize trie" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var trie = Trie.init(allocator);
    defer trie.deinit();

    try testing.expect(!trie.search("test"));
}

test "insert and search" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var trie = Trie.init(allocator);
    defer trie.deinit();

    try trie.insert("cat");
    try trie.insert("car");
    try trie.insert("dog");

    try testing.expect(trie.search("cat"));
    try testing.expect(trie.search("car"));
    try testing.expect(trie.search("dog"));
    try testing.expect(!trie.search("ca")); // Prefix, not complete word
    try testing.expect(!trie.search("cats")); // Not inserted
}

test "startsWith" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var trie = Trie.init(allocator);
    defer trie.deinit();

    try trie.insert("cat");
    try trie.insert("car");
    try trie.insert("dog");

    try testing.expect(trie.startsWith("ca"));
    try testing.expect(trie.startsWith("cat"));
    try testing.expect(trie.startsWith("do"));
    try testing.expect(!trie.startsWith("xyz"));
}

test "empty string" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var trie = Trie.init(allocator);
    defer trie.deinit();

    try trie.insert("");

    try testing.expect(trie.search(""));
    try testing.expect(trie.startsWith(""));
}

