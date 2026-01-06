const std = @import("std");
const Allocator = std.mem.Allocator;

// Bloom Filter implementation
// Probabilistic data structure for membership testing

pub const BloomFilter = struct {
    bits: []u8, // Bit array
    size: usize, // Number of bits
    num_hashes: usize, // Number of hash functions
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new bloom filter
    /// size: number of bits in the filter
    /// num_hashes: number of hash functions to use
    pub fn init(allocator: Allocator, size: usize, num_hashes: usize) !Self {
        // TODO: Allocate bit array (size bits, rounded up to bytes)
        // Initialize all bits to 0
        _ = allocator;
        _ = size;
        _ = num_hashes;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free bit array
        _ = self;
    }

    /// Add an item to the bloom filter
    pub fn add(self: *Self, item: []const u8) void {
        // TODO: Compute num_hashes hash values
        // Set corresponding bits to 1
        _ = self;
        _ = item;
    }

    /// Check if an item might be in the filter
    /// Returns true if item might be present (may have false positives)
    /// Returns false if item is definitely not present (no false negatives)
    pub fn mightContain(self: *const Self, item: []const u8) bool {
        // TODO: Compute num_hashes hash values
        // Return true only if ALL corresponding bits are set
        _ = self;
        _ = item;
        return false;
    }

    /// Hash function 1 (djb2)
    fn hash1(self: *const Self, item: []const u8) usize {
        // TODO: Implement djb2 hash
        _ = self;
        _ = item;
        return 0;
    }

    /// Hash function 2 (sdbm)
    fn hash2(self: *const Self, item: []const u8) usize {
        // TODO: Implement sdbm hash
        _ = self;
        _ = item;
        return 0;
    }

    /// Get hash value for a specific hash function index
    fn getHash(self: *const Self, item: []const u8, i: usize) usize {
        // TODO: Combine hash1 and hash2: hash1 + i * hash2
        // Return modulo size
        _ = self;
        _ = item;
        _ = i;
        return 0;
    }

    /// Set a bit at index
    fn setBit(self: *Self, index: usize) void {
        // TODO: Set bit at index (bit = index % 8, byte = index / 8)
        _ = self;
        _ = index;
    }

    /// Get a bit at index
    fn getBit(self: *const Self, index: usize) bool {
        // TODO: Get bit at index
        _ = self;
        _ = index;
        return false;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bf = try BloomFilter.init(allocator, 100, 3);
    defer bf.deinit();

    std.debug.print("Bloom Filter Example\n", .{});
    std.debug.print("Adding: 'hello', 'world', 'zig'\n", .{});

    bf.add("hello");
    bf.add("world");
    bf.add("zig");

    std.debug.print("Might contain 'hello': {}\n", .{bf.mightContain("hello")});
    std.debug.print("Might contain 'world': {}\n", .{bf.mightContain("world")});
    std.debug.print("Might contain 'test': {}\n", .{bf.mightContain("test")});
}

