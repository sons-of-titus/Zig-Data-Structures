const std = @import("std");
const Allocator = std.mem.Allocator;

// Treap implementation
// Randomized BST that combines BST property with heap property

pub const Node = struct {
    key: i32,
    priority: i32, // Random priority
    left: ?*Node,
    right: ?*Node,

    const Self = @This();

    /// Initialize a new node
    pub fn init(allocator: Allocator, key: i32, priority: i32) !*Self {
        // TODO: Allocate and initialize node
        _ = allocator;
        _ = key;
        _ = priority;
        return error.NotImplemented;
    }
};

pub const Treap = struct {
    root: ?*Node,
    allocator: Allocator,
    rng: std.Random.Xoshiro256,

    const Self = @This();

    /// Initialize a new empty treap
    pub fn init(allocator: Allocator) Self {
        // TODO: Initialize with random number generator
        const seed: u64 = @intCast(@as(u64, @intFromPtr(&allocator)) ^ @as(u64, @intCast(std.time.timestamp())));
        const rng = std.Random.Xoshiro256.init(seed);
        return Self{
            .root = null,
            .allocator = allocator,
            .rng = rng,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Recursively free all nodes
        _ = self;
    }

    /// Insert a key with random priority
    pub fn insert(self: *Self, key: i32) !void {
        // TODO: Insert like BST, then rotate up to maintain heap property
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Remove a key
    pub fn remove(self: *Self, key: i32) !void {
        // TODO: Find node, rotate down to leaf, then remove
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Search for a key
    pub fn search(self: *const Self, key: i32) bool {
        // TODO: Search like BST (ignore priority)
        _ = self;
        _ = key;
        return false;
    }

    /// Split treap into two treaps at key
    fn split(self: *Self, key: i32) struct { ?*Node, ?*Node } {
        // TODO: Split treap into left (< key) and right (>= key)
        _ = self;
        _ = key;
        return .{ null, null };
    }

    /// Merge two treaps
    fn merge(self: *Self, left: ?*Node, right: ?*Node) ?*Node {
        // TODO: Merge two treaps (all left keys < all right keys)
        _ = self;
        _ = left;
        _ = right;
        return null;
    }

    /// Right rotation
    fn rotateRight(self: *Self, y: *Node) *Node {
        // TODO: Perform right rotation
        _ = self;
        return y;
    }

    /// Left rotation
    fn rotateLeft(self: *Self, x: *Node) *Node {
        // TODO: Perform left rotation
        _ = self;
        return x;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var treap = Treap.init(allocator);
    defer treap.deinit();

    std.debug.print("Treap Example\n", .{});
    std.debug.print("Inserting: 10, 20, 30, 5, 15\n", .{});

    try treap.insert(10);
    try treap.insert(20);
    try treap.insert(30);
    try treap.insert(5);
    try treap.insert(15);

    std.debug.print("Search 20: {}\n", .{treap.search(20)});
    std.debug.print("Search 25: {}\n", .{treap.search(25)});
}

