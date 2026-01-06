const std = @import("std");
const Allocator = std.mem.Allocator;

// Interval Tree implementation
// Efficiently find all intervals that overlap with a given point or interval

pub const Interval = struct {
    low: i32,
    high: i32,

    const Self = @This();

    /// Check if this interval overlaps with another
    pub fn overlaps(self: *const Self, other: *const Self) bool {
        // TODO: Check if intervals overlap
        // Overlap if: self.low <= other.high && other.low <= self.high
        _ = self;
        _ = other;
        return false;
    }
};

pub const IntervalNode = struct {
    interval: Interval,
    max: i32, // Maximum high value in subtree
    left: ?*IntervalNode,
    right: ?*IntervalNode,

    const Self = @This();

    /// Initialize a new interval node
    pub fn init(allocator: Allocator, interval: Interval) !*Self {
        // TODO: Allocate and initialize node
        // Set max = interval.high
        _ = allocator;
        _ = interval;
        return error.NotImplemented;
    }
};

pub const IntervalTree = struct {
    root: ?*IntervalNode,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty interval tree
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

    /// Insert an interval
    pub fn insert(self: *Self, interval: Interval) !void {
        // TODO: Insert interval into tree
        // Use interval.low as key for BST property
        // Update max values during insertion
        _ = self;
        _ = interval;
        return error.NotImplemented;
    }

    /// Find all intervals that overlap with given interval
    pub fn searchOverlap(self: *const Self, interval: Interval) !std.ArrayList(Interval) {
        // TODO: Find all intervals that overlap with given interval
        // Return list of overlapping intervals
        _ = self;
        _ = interval;
        return error.NotImplemented;
    }

    /// Check if any interval overlaps with given point
    pub fn searchPoint(self: *const Self, point: i32) bool {
        // TODO: Check if any interval contains the point
        _ = self;
        _ = point;
        return false;
    }

    /// Update max value of a node
    fn updateMax(node: ?*IntervalNode) i32 {
        // TODO: Calculate max value in subtree
        // max = max(interval.high, left.max, right.max)
        _ = node;
        return 0;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var itree = IntervalTree.init(allocator);
    defer itree.deinit();

    std.debug.print("Interval Tree Example\n", .{});
    std.debug.print("Inserting: [15,20], [10,30], [17,19], [5,20], [12,15], [30,40]\n", .{});

    try itree.insert(Interval{ .low = 15, .high = 20 });
    try itree.insert(Interval{ .low = 10, .high = 30 });
    try itree.insert(Interval{ .low = 17, .high = 19 });
    try itree.insert(Interval{ .low = 5, .high = 20 });
    try itree.insert(Interval{ .low = 12, .high = 15 });
    try itree.insert(Interval{ .low = 30, .high = 40 });

    std.debug.print("Search point 16: {}\n", .{itree.searchPoint(16)});
    std.debug.print("Search point 25: {}\n", .{itree.searchPoint(25)});
}

