const std = @import("std");
const Allocator = std.mem.Allocator;

// Disjoint Set (Union-Find) implementation
// Tracks disjoint sets with union and find operations

pub const DisjointSet = struct {
    parent: []usize,
    rank: []usize,
    len: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new disjoint set with n elements
    pub fn init(allocator: Allocator, n: usize) !Self {
        // TODO: Allocate parent and rank arrays
        // Initialize each element as its own parent (parent[i] = i)
        // Initialize all ranks to 0
        _ = allocator;
        _ = n;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free parent and rank arrays
        _ = self;
    }

    /// Find the root of the set containing x (with path compression)
    pub fn find(self: *Self, x: usize) !usize {
        // TODO: Find root with path compression
        // If parent[x] != x, recursively find and update parent[x]
        // Return error.OutOfBounds if x >= len
        _ = self;
        _ = x;
        return error.OutOfBounds;
    }

    /// Union two sets containing x and y (union by rank)
    pub fn unionSets(self: *Self, x: usize, y: usize) !void {
        // TODO: Union sets containing x and y
        // Find roots of x and y
        // If roots are different, attach smaller rank tree under larger rank tree
        // If ranks are equal, increment rank of one
        _ = self;
        _ = x;
        _ = y;
        return error.NotImplemented;
    }

    /// Check if x and y are in the same set
    pub fn connected(self: *Self, x: usize, y: usize) !bool {
        // TODO: Check if x and y have the same root
        _ = self;
        _ = x;
        _ = y;
        return error.NotImplemented;
    }

    /// Get the number of elements
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Count the number of disjoint sets
    pub fn countSets(self: *Self) !usize {
        // TODO: Count distinct roots
        _ = self;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var ds = try DisjointSet.init(allocator, 5);
    defer ds.deinit();

    std.debug.print("Disjoint Set Example\n", .{});
    std.debug.print("Union: 0-1, 2-3, 1-4\n", .{});

    try ds.unionSets(0, 1);
    try ds.unionSets(2, 3);
    try ds.unionSets(1, 4);

    std.debug.print("Connected 0-4: {}\n", .{try ds.connected(0, 4)});
    std.debug.print("Connected 0-2: {}\n", .{try ds.connected(0, 2)});
    std.debug.print("Number of sets: {}\n", .{try ds.countSets()});
}

