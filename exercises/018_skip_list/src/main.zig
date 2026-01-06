const std = @import("std");
const Allocator = std.mem.Allocator;

// Skip List implementation
// Probabilistic data structure with multiple levels

pub const MAX_LEVEL = 16;

pub const Node = struct {
    data: i32,
    forward: []?*Node, // Array of forward pointers for each level
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new node with random level
    pub fn init(allocator: Allocator, data: i32, level: usize) !*Self {
        // TODO: Allocate node with forward array of size (level + 1)
        // Initialize all forward pointers to null
        _ = allocator;
        _ = data;
        _ = level;
        return error.NotImplemented;
    }

    /// Deinitialize node
    pub fn deinit(self: *Self) void {
        // TODO: Free forward array, then free node
        _ = self;
    }
};

pub const SkipList = struct {
    head: ?*Node,
    level: usize, // Current maximum level
    allocator: Allocator,
    rng: std.Random.Xoshiro256,

    const Self = @This();

    /// Initialize a new skip list
    pub fn init(allocator: Allocator) Self {
        // TODO: Create head node with MAX_LEVEL forward pointers
        // Initialize level to 0
        const seed: u64 = @intCast(@as(u64, @intFromPtr(&allocator)) ^ @as(u64, @intCast(std.time.timestamp())));
        const rng = std.Random.Xoshiro256.init(seed);
        return Self{
            .head = null,
            .level = 0,
            .allocator = allocator,
            .rng = rng,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Traverse and free all nodes
        _ = self;
    }

    /// Generate random level (with probability 0.5 for each level)
    fn randomLevel(self: *Self) usize {
        // TODO: Generate random level (0 to MAX_LEVEL)
        // Each level has 50% probability
        _ = self;
        return 0;
    }

    /// Search for a value
    pub fn search(self: *const Self, data: i32) bool {
        // TODO: Search starting from highest level, move down levels
        // Return true if found, false otherwise
        _ = self;
        _ = data;
        return false;
    }

    /// Insert a value
    pub fn insert(self: *Self, data: i32) !void {
        // TODO: Find insertion point at each level
        // Create new node with random level
        // Update forward pointers
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Remove a value
    pub fn remove(self: *Self, data: i32) !bool {
        // TODO: Find and remove node
        // Update forward pointers at all levels
        // Return true if removed, false if not found
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Check if empty
    pub fn isEmpty(self: *const Self) bool {
        // TODO: Check if head's forward[0] is null
        _ = self;
        return true;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var skipList = SkipList.init(allocator);
    defer skipList.deinit();

    std.debug.print("Skip List Example\n", .{});
    std.debug.print("Inserting: 10, 20, 30, 5, 15\n", .{});

    try skipList.insert(10);
    try skipList.insert(20);
    try skipList.insert(30);
    try skipList.insert(5);
    try skipList.insert(15);

    std.debug.print("Search 20: {}\n", .{skipList.search(20)});
    std.debug.print("Search 25: {}\n", .{skipList.search(25)});
}

