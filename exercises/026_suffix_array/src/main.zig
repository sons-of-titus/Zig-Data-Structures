const std = @import("std");
const Allocator = std.mem.Allocator;

// Suffix Array implementation
// Efficient string matching and substring operations

pub const SuffixArray = struct {
    text: []const u8,
    suffix_array: []usize, // Sorted array of suffix indices
    allocator: Allocator,

    const Self = @This();

    /// Initialize suffix array from text
    pub fn init(allocator: Allocator, text: []const u8) !Self {
        // TODO: Build suffix array
        // Create array of all suffix indices, then sort by suffix
        _ = allocator;
        _ = text;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free suffix_array
        _ = self;
    }

    /// Search for pattern in text
    /// Returns start and end indices in suffix array where pattern occurs
    pub fn search(self: *const Self, pattern: []const u8) struct { usize, usize } {
        // TODO: Binary search for pattern in suffix array
        // Return range [start, end) of matching suffixes
        _ = self;
        _ = pattern;
        return .{ 0, 0 };
    }

    /// Check if pattern exists in text
    pub fn contains(self: *const Self, pattern: []const u8) bool {
        // TODO: Check if pattern exists using search
        _ = self;
        _ = pattern;
        return false;
    }

    /// Count occurrences of pattern
    pub fn countOccurrences(self: *const Self, pattern: []const u8) usize {
        // TODO: Count number of occurrences using search
        _ = self;
        _ = pattern;
        return 0;
    }

    /// Compare two suffixes for sorting
    fn compareSuffixes(text: []const u8, i: usize, j: usize) std.math.Order {
        // TODO: Compare suffixes starting at i and j
        // Return .lt if suffix[i] < suffix[j], .eq if equal, .gt if greater
        _ = text;
        _ = i;
        _ = j;
        return .eq;
    }

    /// Binary search for pattern in suffix array
    fn binarySearch(self: *const Self, pattern: []const u8) struct { usize, usize } {
        // TODO: Binary search to find first and last occurrence
        _ = self;
        _ = pattern;
        return .{ 0, 0 };
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const text = "banana";
    var sa = try SuffixArray.init(allocator, text);
    defer sa.deinit();

    std.debug.print("Suffix Array Example\n", .{});
    std.debug.print("Text: {s}\n", .{text});
    std.debug.print("Search 'ana': {}\n", .{sa.contains("ana")});
    std.debug.print("Occurrences of 'ana': {}\n", .{sa.countOccurrences("ana")});
}

