const std = @import("std");
const Allocator = std.mem.Allocator;

// Radix Tree (Compact Trie) implementation
// More memory-efficient than regular trie by merging nodes with single children

pub const RadixNode = struct {
    prefix: []const u8, // Prefix stored in this node
    children: std.ArrayList(*RadixNode),
    is_end: bool, // True if this node represents end of a word
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new radix node
    pub fn init(allocator: Allocator, prefix: []const u8) !*Self {
        // TODO: Allocate node, copy prefix, initialize children list
        _ = allocator;
        _ = prefix;
        return error.NotImplemented;
    }

    /// Deinitialize node
    pub fn deinit(self: *Self) void {
        // TODO: Recursively free children, free prefix, free children list
        _ = self;
    }
};

pub const RadixTree = struct {
    root: ?*RadixNode,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty radix tree
    pub fn init(allocator: Allocator) Self {
        return Self{
            .root = null,
            .allocator = allocator,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Free root node
        _ = self;
    }

    /// Insert a word into the radix tree
    pub fn insert(self: *Self, word: []const u8) !void {
        // TODO: Insert word, merging nodes when possible
        // If root is null, create root with word as prefix
        // Otherwise, find insertion point and split/merge as needed
        _ = self;
        _ = word;
        return error.NotImplemented;
    }

    /// Search for a word
    pub fn search(self: *const Self, word: []const u8) bool {
        // TODO: Search for word in radix tree
        // Return true only if word exists AND is marked as end
        _ = self;
        _ = word;
        return false;
    }

    /// Check if any word starts with the given prefix
    pub fn startsWith(self: *const Self, prefix: []const u8) bool {
        // TODO: Check if prefix exists (word doesn't need to be complete)
        _ = self;
        _ = prefix;
        return false;
    }

    /// Remove a word
    pub fn remove(self: *Self, word: []const u8) !bool {
        // TODO: Remove word, merge nodes if possible
        // Return true if removed, false if not found
        _ = self;
        _ = word;
        return error.NotImplemented;
    }

    /// Find longest common prefix between two strings
    fn longestCommonPrefix(str1: []const u8, str2: []const u8) []const u8 {
        // TODO: Find longest common prefix
        _ = str1;
        _ = str2;
        return "";
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var radix = RadixTree.init(allocator);
    defer radix.deinit();

    std.debug.print("Radix Tree Example\n", .{});
    std.debug.print("Inserting: 'test', 'testing', 'tested', 'team'\n", .{});

    try radix.insert("test");
    try radix.insert("testing");
    try radix.insert("tested");
    try radix.insert("team");

    std.debug.print("Search 'test': {}\n", .{radix.search("test")});
    std.debug.print("Search 'testing': {}\n", .{radix.search("testing")});
    std.debug.print("StartsWith 'te': {}\n", .{radix.startsWith("te")});
}

