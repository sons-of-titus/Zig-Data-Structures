const std = @import("std");
const Allocator = std.mem.Allocator;

// Trie (Prefix Tree) implementation
// Used for efficient string storage and prefix matching

pub const TrieNode = struct {
    children: [26]?*TrieNode,
    is_end: bool,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new trie node
    pub fn init(allocator: Allocator) !*Self {
        // TODO: Allocate and initialize a new node
        // Set all children to null, is_end to false
        _ = allocator;
        return error.NotImplemented;
    }

    /// Deinitialize and free node and all children
    pub fn deinit(self: *Self) void {
        // TODO: Recursively free all children, then free self
        _ = self;
    }
};

pub const Trie = struct {
    root: ?*TrieNode,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new trie
    pub fn init(allocator: Allocator) Self {
        return Self{
            .root = null,
            .allocator = allocator,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Free root node (which will free all children)
        _ = self;
    }

    /// Insert a word into the trie
    pub fn insert(self: *Self, word: []const u8) !void {
        // TODO: Insert word character by character
        // Create nodes as needed, mark last node as end
        _ = self;
        _ = word;
        return error.NotImplemented;
    }

    /// Search for a word in the trie
    pub fn search(self: *const Self, word: []const u8) bool {
        // TODO: Traverse trie following word characters
        // Return true only if word exists AND is marked as end
        _ = self;
        _ = word;
        return false;
    }

    /// Check if any word starts with the given prefix
    pub fn startsWith(self: *const Self, prefix: []const u8) bool {
        // TODO: Traverse trie following prefix characters
        // Return true if prefix exists (word doesn't need to be complete)
        _ = self;
        _ = prefix;
        return false;
    }

    /// Helper: Convert character to index (a-z -> 0-25)
    fn charToIndex(ch: u8) usize {
        // TODO: Return ch - 'a' (assuming lowercase)
        _ = ch;
        return 0;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var trie = Trie.init(allocator);
    defer trie.deinit();

    std.debug.print("Trie Example\n", .{});
    std.debug.print("Inserting: cat, car, dog\n", .{});

    try trie.insert("cat");
    try trie.insert("car");
    try trie.insert("dog");

    std.debug.print("Search 'cat': {}\n", .{trie.search("cat")});
    std.debug.print("Search 'ca': {}\n", .{trie.search("ca")});
    std.debug.print("StartsWith 'ca': {}\n", .{trie.startsWith("ca")});
}

