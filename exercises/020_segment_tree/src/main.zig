const std = @import("std");
const Allocator = std.mem.Allocator;

// Segment Tree implementation
// Efficient range queries and updates

pub const SegmentTree = struct {
    tree: []i32, // Segment tree array
    n: usize, // Size of original array
    allocator: Allocator,

    const Self = @This();

    /// Initialize segment tree from an array
    pub fn init(allocator: Allocator, arr: []const i32) !Self {
        // TODO: Allocate tree array (size 4*n)
        // Build segment tree recursively
        _ = allocator;
        _ = arr;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free tree array
        _ = self;
    }

    /// Query sum in range [l, r]
    pub fn query(self: *const Self, l: usize, r: usize) !i32 {
        // TODO: Query sum in range [l, r]
        // Return error.OutOfBounds if indices invalid
        _ = self;
        _ = l;
        _ = r;
        return error.OutOfBounds;
    }

    /// Update value at index
    pub fn update(self: *Self, index: usize, value: i32) !void {
        // TODO: Update value at index and update tree
        _ = self;
        _ = index;
        _ = value;
        return error.NotImplemented;
    }

    /// Build segment tree recursively
    fn build(self: *Self, arr: []const i32, node: usize, start: usize, end: usize) void {
        // TODO: Build tree recursively
        // If start == end, tree[node] = arr[start]
        // Otherwise, recursively build left and right, then tree[node] = left + right
        _ = self;
        _ = arr;
        _ = node;
        _ = start;
        _ = end;
    }

    /// Query helper function
    fn queryHelper(self: *const Self, node: usize, start: usize, end: usize, l: usize, r: usize) i32 {
        // TODO: Recursive query helper
        // If range [start, end] is completely outside [l, r], return 0
        // If range is completely inside [l, r], return tree[node]
        // Otherwise, query left and right subtrees and return sum
        _ = self;
        _ = node;
        _ = start;
        _ = end;
        _ = l;
        _ = r;
        return 0;
    }

    /// Update helper function
    fn updateHelper(self: *Self, node: usize, start: usize, end: usize, index: usize, value: i32) void {
        // TODO: Recursive update helper
        // If start == end, update tree[node] = value
        // Otherwise, update left or right subtree, then update tree[node]
        _ = self;
        _ = node;
        _ = start;
        _ = end;
        _ = index;
        _ = value;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 1, 3, 5, 7, 9, 11 };
    var segTree = try SegmentTree.init(allocator, &arr);
    defer segTree.deinit();

    std.debug.print("Segment Tree Example\n", .{});
    std.debug.print("Query [1, 3]: {}\n", .{try segTree.query(1, 3)});
    std.debug.print("Update index 1 to 10\n", .{});
    try segTree.update(1, 10);
    std.debug.print("Query [1, 3]: {}\n", .{try segTree.query(1, 3)});
}

