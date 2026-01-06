const std = @import("std");
const Allocator = std.mem.Allocator;

// B+ Tree implementation
// Used in databases for indexing, all data stored in leaves

pub const B_PLUS_ORDER = 3; // Minimum degree

pub const BPlusNode = struct {
    keys: []i32, // Array of keys
    is_leaf: bool,
    num_keys: usize,
    allocator: Allocator,

    // For internal nodes
    children: []?*BPlusNode,

    // For leaf nodes
    values: []i32, // Array of values (same size as keys)
    next: ?*BPlusNode, // Pointer to next leaf (for sequential access)
    prev: ?*BPlusNode, // Pointer to previous leaf

    const Self = @This();

    /// Initialize a new B+ tree node
    pub fn init(allocator: Allocator, is_leaf: bool) !*Self {
        // TODO: Allocate keys array (size 2*B_PLUS_ORDER-1)
        // If leaf: allocate values array, set next/prev to null
        // If internal: allocate children array
        // Initialize num_keys = 0
        _ = allocator;
        _ = is_leaf;
        return error.NotImplemented;
    }

    /// Deinitialize node
    pub fn deinit(self: *Self) void {
        // TODO: Recursively free children if internal, free arrays
        _ = self;
    }
};

pub const BPlusTree = struct {
    root: ?*BPlusNode,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty B+ tree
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

    /// Insert a key-value pair
    pub fn insert(self: *Self, key: i32, value: i32) !void {
        // TODO: Insert key-value pair
        // If root is full, split root and create new root
        // Otherwise, insert into root
        _ = self;
        _ = key;
        _ = value;
        return error.NotImplemented;
    }

    /// Search for a key
    pub fn search(self: *const Self, key: i32) !?i32 {
        // TODO: Search for key, return value if found
        // Return null if not found
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Range query: get all values for keys in range [min, max]
    pub fn rangeQuery(self: *const Self, min_key: i32, max_key: i32) !std.ArrayList(i32) {
        // TODO: Find first leaf with key >= min_key
        // Traverse leaves using next pointer until key > max_key
        // Collect all values in range
        _ = self;
        _ = min_key;
        _ = max_key;
        return error.NotImplemented;
    }

    /// Split a full child node
    fn splitChild(self: *Self, parent: *BPlusNode, index: usize) !void {
        // TODO: Split child at index
        // For leaf: copy median key to parent, create new leaf
        // For internal: move median key to parent, create new internal node
        _ = self;
        _ = parent;
        _ = index;
        return error.NotImplemented;
    }

    /// Insert into non-full node
    fn insertNonFull(self: *Self, node: *BPlusNode, key: i32, value: i32) !void {
        // TODO: Insert key-value into non-full node
        // If leaf, insert directly
        // If internal, find child and recursively insert
        _ = self;
        _ = node;
        _ = key;
        _ = value;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bptree = BPlusTree.init(allocator);
    defer bptree.deinit();

    std.debug.print("B+ Tree Example\n", .{});
    std.debug.print("Inserting: (10,100), (20,200), (30,300), (40,400)\n", .{});

    try bptree.insert(10, 100);
    try bptree.insert(20, 200);
    try bptree.insert(30, 300);
    try bptree.insert(40, 400);

    std.debug.print("Search 20: {?}\n", .{try bptree.search(20)});
    std.debug.print("Search 25: {?}\n", .{try bptree.search(25)});
}

