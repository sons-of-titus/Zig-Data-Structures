const std = @import("std");
const Allocator = std.mem.Allocator;

// Fenwick Tree (Binary Indexed Tree) implementation
// Efficient prefix sum queries and point updates

pub const FenwickTree = struct {
    tree: []i32, // Fenwick tree array (1-indexed)
    n: usize, // Size of original array
    allocator: Allocator,

    const Self = @This();

    /// Initialize Fenwick tree from an array
    pub fn init(allocator: Allocator, arr: []const i32) !Self {
        // TODO: Allocate tree array (size n+1, 1-indexed)
        // Initialize tree to zeros, then update with array values
        _ = allocator;
        _ = arr;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free tree array
        _ = self;
    }

    /// Update value at index (1-indexed)
    pub fn update(self: *Self, index: usize, delta: i32) !void {
        // TODO: Update value at index by adding delta
        // Propagate update to parent nodes
        // Return error.OutOfBounds if index invalid
        _ = self;
        _ = index;
        _ = delta;
        return error.NotImplemented;
    }

    /// Query prefix sum from 1 to index (inclusive)
    pub fn query(self: *const Self, index: usize) !i32 {
        // TODO: Query prefix sum from 1 to index
        // Return error.OutOfBounds if index invalid
        _ = self;
        _ = index;
        return error.OutOfBounds;
    }

    /// Query range sum from l to r (inclusive)
    pub fn rangeQuery(self: *const Self, l: usize, r: usize) !i32 {
        // TODO: Query range sum = query(r) - query(l-1)
        _ = self;
        _ = l;
        _ = r;
        return error.NotImplemented;
    }

    /// Get least significant bit
    fn lsb(i: usize) usize {
        // TODO: Return i & (-i) (two's complement)
        _ = i;
        return 0;
    }

    /// Get parent index in Fenwick tree
    fn parent(i: usize) usize {
        // TODO: Return i - lsb(i)
        _ = i;
        return 0;
    }

    /// Get next index to update
    fn next(i: usize) usize {
        // TODO: Return i + lsb(i)
        _ = i;
        return 0;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var ft = try FenwickTree.init(allocator, &arr);
    defer ft.deinit();

    std.debug.print("Fenwick Tree Example\n", .{});
    std.debug.print("Prefix sum [1-3]: {}\n", .{try ft.query(3)});
    std.debug.print("Range sum [2-4]: {}\n", .{try ft.rangeQuery(2, 4)});
    std.debug.print("Update index 2 by +5\n", .{});
    try ft.update(2, 5);
    std.debug.print("Prefix sum [1-3]: {}\n", .{try ft.query(3)});
}

