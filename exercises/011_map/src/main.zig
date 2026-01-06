const std = @import("std");
const Allocator = std.mem.Allocator;

// Map/Dictionary implementation using hash table
// Key-Value pairs

pub const Map = struct {
    buckets: []?*Entry,
    capacity: usize,
    len: usize,
    allocator: Allocator,

    const Self = @This();
    const Entry = struct {
        key: []const u8,
        value: i32,
        next: ?*Entry,
    };
    const INITIAL_CAPACITY = 16;
    const LOAD_FACTOR = 0.75;

    /// Initialize a new map
    pub fn init(allocator: Allocator) !Self {
        // TODO: Allocate buckets array, initialize to null
        _ = allocator;
        return error.NotImplemented;
    }

    /// Deinitialize and free all entries
    pub fn deinit(self: *Self) void {
        // TODO: Free all entries (including key strings), then free buckets
        _ = self;
    }

    /// Insert or update a key-value pair
    pub fn put(self: *Self, key: []const u8, value: i32) !void {
        // TODO: Hash key, find bucket, insert/update entry
        // Need to allocate and copy key string
        // Resize if load factor exceeded
        _ = self;
        _ = key;
        _ = value;
        return error.NotImplemented;
    }

    /// Get value for a key
    pub fn get(self: *const Self, key: []const u8) !?i32 {
        // TODO: Hash key, search bucket for matching key
        // Return null if not found
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Remove a key-value pair
    pub fn remove(self: *Self, key: []const u8) !bool {
        // TODO: Hash key, find and remove entry
        // Free key string when removing
        // Return true if removed, false if not found
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Check if key exists
    pub fn contains(self: *const Self, key: []const u8) bool {
        // TODO: Check if key exists in map
        _ = self;
        _ = key;
        return false;
    }

    /// Get the number of entries
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Check if the map is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Hash function (djb2 algorithm)
    fn hash(self: *const Self, key: []const u8) usize {
        // TODO: Implement djb2 hash algorithm
        _ = self;
        _ = key;
        return 0;
    }

    /// Resize the map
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

    var map = try Map.init(allocator);
    defer map.deinit();

    std.debug.print("Map Example\n", .{});
    std.debug.print("Putting: key1=10, key2=20, key3=30\n", .{});

    try map.put("key1", 10);
    try map.put("key2", 20);
    try map.put("key3", 30);

    std.debug.print("Size: {}\n", .{map.size()});
    std.debug.print("Get key1: {?}\n", .{try map.get("key1")});
    std.debug.print("Contains key2: {}\n", .{map.contains("key2")});
}

