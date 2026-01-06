const std = @import("std");
const Allocator = std.mem.Allocator;

// Set implementation using a hash table
// Stores unique values

pub const Set = struct {
    buckets: []?*Entry,
    capacity: usize,
    len: usize,
    allocator: Allocator,

    const Self = @This();
    const Entry = struct {
        value: i32,
        next: ?*Entry,
    };
    const INITIAL_CAPACITY = 16;
    const LOAD_FACTOR = 0.75;

    /// Initialize a new set
    pub fn init(allocator: Allocator) !Self {
        // TODO: Allocate buckets array, initialize to null
        _ = allocator;
        return error.NotImplemented;
    }

    /// Deinitialize and free all entries
    pub fn deinit(self: *Self) void {
        // TODO: Free all entries, then free buckets
        _ = self;
    }

    /// Add a value to the set
    pub fn add(self: *Self, value: i32) !void {
        // TODO: Hash value, find bucket, add if not present
        // Resize if load factor exceeded
        _ = self;
        _ = value;
        return error.NotImplemented;
    }

    /// Remove a value from the set
    pub fn remove(self: *Self, value: i32) !bool {
        // TODO: Hash value, find bucket, remove if present
        // Return true if removed, false if not found
        _ = self;
        _ = value;
        return error.NotImplemented;
    }

    /// Check if value is in the set
    pub fn contains(self: *const Self, value: i32) bool {
        // TODO: Hash value, search in bucket
        _ = self;
        _ = value;
        return false;
    }

    /// Get the number of elements
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Check if the set is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Hash function for i32
    fn hash(self: *const Self, value: i32) usize {
        // TODO: Simple hash: convert to usize, modulo capacity
        _ = self;
        _ = value;
        return 0;
    }

    /// Resize the set
    fn resize(self: *Self) !void {
        // TODO: Double capacity, rehash all entries
        _ = self;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var set = try Set.init(allocator);
    defer set.deinit();

    std.debug.print("Set Example\n", .{});
    std.debug.print("Adding: 10, 20, 30, 10\n", .{});

    try set.add(10);
    try set.add(20);
    try set.add(30);
    try set.add(10); // Duplicate

    std.debug.print("Size: {}\n", .{set.size()});
    std.debug.print("Contains 20: {}\n", .{set.contains(20)});
    std.debug.print("Contains 40: {}\n", .{set.contains(40)});
}

