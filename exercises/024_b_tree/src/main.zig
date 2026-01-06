const std = @import("std");
const Allocator = std.mem.Allocator;

// B-Tree implementation
// Self-balancing tree used in databases and file systems

pub const B_TREE_ORDER = 3; // Minimum degree (t). Node has at most 2t-1 keys

pub const BTreeNode = struct {
    keys: []i32, // Array of keys
    children: []?*BTreeNode, // Array of child pointers
    is_leaf: bool,
    num_keys: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new B-tree node
    pub fn init(allocator: Allocator, is_leaf: bool) !*Self {
        // TODO: Allocate keys array (size 2*B_TREE_ORDER-1)
        // Allocate children array (size 2*B_TREE_ORDER)
        // Initialize num_keys = 0
        _ = allocator;
        _ = is_leaf;
        return error.NotImplemented;
    }

    /// Deinitialize node
    pub fn deinit(self: *Self) void {
        // TODO: Recursively free children, then free arrays
        _ = self;
    }
};

pub const BTree = struct {
    root: ?*BTreeNode,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty B-tree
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

    /// Search for a key
    pub fn search(self: *const Self, key: i32) bool {
        // TODO: Search starting from root
        // If root is null, return false
        // Otherwise, search in root node
        _ = self;
        _ = key;
        return false;
    }

    /// Insert a key
    pub fn insert(self: *Self, key: i32) !void {
        // TODO: Insert key into B-tree
        // If root is full, split root and create new root
        // Otherwise, insert into root
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Remove a key
    pub fn remove(self: *Self, key: i32) !void {
        // TODO: Remove key from B-tree
        // Handle cases: key in leaf, key in internal node
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Split a full child node
    fn splitChild(self: *Self, parent: *BTreeNode, index: usize) !void {
        // TODO: Split child at index
        // Move median key to parent
        // Create new node for right half
        _ = self;
        _ = parent;
        _ = index;
        return error.NotImplemented;
    }

    /// Insert into non-full node
    fn insertNonFull(self: *Self, node: *BTreeNode, key: i32) !void {
        // TODO: Insert key into non-full node
        // If node is leaf, insert directly
        // Otherwise, find child and recursively insert
        _ = self;
        _ = node;
        _ = key;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var btree = BTree.init(allocator);
    defer btree.deinit();

    std.debug.print("B-Tree Example\n", .{});
    std.debug.print("Inserting: 10, 20, 30, 40, 50, 60, 70\n", .{});

    try btree.insert(10);
    try btree.insert(20);
    try btree.insert(30);
    try btree.insert(40);
    try btree.insert(50);
    try btree.insert(60);
    try btree.insert(70);

    std.debug.print("Search 30: {}\n", .{btree.search(30)});
    std.debug.print("Search 25: {}\n", .{btree.search(25)});
}

