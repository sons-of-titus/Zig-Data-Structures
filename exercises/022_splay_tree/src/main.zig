const std = @import("std");
const Allocator = std.mem.Allocator;

// Splay Tree implementation
// Self-adjusting BST that moves accessed nodes to root

pub const Node = struct {
    data: i32,
    left: ?*Node,
    right: ?*Node,
    parent: ?*Node,

    const Self = @This();

    /// Initialize a new node
    pub fn init(allocator: Allocator, data: i32) !*Self {
        // TODO: Allocate and initialize node
        _ = allocator;
        _ = data;
        return error.NotImplemented;
    }
};

pub const SplayTree = struct {
    root: ?*Node,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty splay tree
    pub fn init(allocator: Allocator) Self {
        return Self{
            .root = null,
            .allocator = allocator,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Recursively free all nodes
        _ = self;
    }

    /// Insert a value and splay it to root
    pub fn insert(self: *Self, data: i32) !void {
        // TODO: Insert like BST, then splay the new node to root
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Search for a value and splay it to root
    pub fn search(self: *Self, data: i32) bool {
        // TODO: Search for data, splay found node (or last accessed) to root
        _ = self;
        _ = data;
        return false;
    }

    /// Remove a value
    pub fn remove(self: *Self, data: i32) !void {
        // TODO: Search and splay node to root, then remove
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Splay a node to the root
    fn splay(self: *Self, node: *Node) void {
        // TODO: Splay node to root using rotations
        // Handle zig, zig-zig, zig-zag cases
        _ = self;
        _ = node;
    }

    /// Right rotation
    fn rotateRight(self: *Self, x: *Node) void {
        // TODO: Perform right rotation, update parent pointers
        _ = self;
        _ = x;
    }

    /// Left rotation
    fn rotateLeft(self: *Self, x: *Node) void {
        // TODO: Perform left rotation, update parent pointers
        _ = self;
        _ = x;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var splay = SplayTree.init(allocator);
    defer splay.deinit();

    std.debug.print("Splay Tree Example\n", .{});
    std.debug.print("Inserting: 10, 20, 30, 40, 50\n", .{});

    try splay.insert(10);
    try splay.insert(20);
    try splay.insert(30);
    try splay.insert(40);
    try splay.insert(50);

    std.debug.print("Search 30: {}\n", .{splay.search(30)});
    std.debug.print("Search 25: {}\n", .{splay.search(25)});
}

