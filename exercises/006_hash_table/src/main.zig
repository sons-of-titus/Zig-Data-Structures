const std = @import("std");
const Allocator = std.mem.Allocator;

// Hash Table implementation using chaining
// Key-Value pairs stored in buckets

pub const Entry = struct {
    key: []const u8,
    value: i32,
    next: ?*Entry,
};

pub const HashTable = struct {
    buckets: []?*Entry,
    capacity: usize,
    len: usize,
    allocator: Allocator,

    const Self = @This();
    const INITIAL_CAPACITY = 16;
    const LOAD_FACTOR = 0.75;

    /// Initialize a new hash table
    pub fn init(allocator: Allocator) !Self {
        // TODO: Allocate buckets array
        // Initialize all buckets to null
        _ = allocator;
        return error.NotImplemented;
    }

    /// Deinitialize and free all entries
    pub fn deinit(self: *Self) void {
        // TODO: Free all entries in all buckets, then free buckets array
        _ = self;
    }

    /// Insert or update a key-value pair
    pub fn put(self: *Self, key: []const u8, value: i32) !void {
        // TODO: Hash the key, find bucket, insert/update entry
        // If load factor exceeds threshold, resize
        _ = self;
        _ = key;
        _ = value;
        return error.NotImplemented;
    }

    /// Get value for a key
    pub fn get(self: *const Self, key: []const u8) !?i32 {
        // TODO: Hash the key, find bucket, search for key
        // Return null if not found
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Remove a key-value pair
    pub fn remove(self: *Self, key: []const u8) !bool {
        // TODO: Hash the key, find bucket, remove entry
        // Return true if removed, false if not found
        _ = self;
        _ = key;
        return error.NotImplemented;
    }

    /// Check if key exists
    pub fn contains(self: *const Self, key: []const u8) bool {
        // TODO: Check if key exists in table
        _ = self;
        _ = key;
        return false;
    }

    /// Get the number of entries
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Hash function (djb2 algorithm)
    fn hash(self: *const Self, key: []const u8) usize {
        // TODO: Implement djb2 hash algorithm
        // Return hash % capacity
        _ = self;
        _ = key;
        return 0;
    }

    /// Resize the hash table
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

    var ht = try HashTable.init(allocator);
    defer ht.deinit();

    std.debug.print("Hash Table Example\n", .{});
    std.debug.print("Putting: key1=10, key2=20, key3=30\n", .{});

    try ht.put("key1", 10);
    try ht.put("key2", 20);
    try ht.put("key3", 30);

    std.debug.print("Size: {}\n", .{ht.size()});
    std.debug.print("Get key1: {?}\n", .{try ht.get("key1")});
    std.debug.print("Contains key2: {}\n", .{ht.contains("key2")});
}

