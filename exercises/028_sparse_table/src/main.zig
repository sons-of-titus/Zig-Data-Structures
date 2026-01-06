const std = @import("std");
const Allocator = std.mem.Allocator;

// Sparse Table implementation
// Efficient range minimum/maximum queries on static arrays

pub const SparseTable = struct {
    table: [][]i32, // Sparse table: table[i][j] = min/max in range [j, j+2^i)
    arr: []const i32, // Original array
    n: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize sparse table from array
    pub fn init(allocator: Allocator, arr: []const i32) !Self {
        // TODO: Build sparse table
        // table[0][j] = arr[j] (base case)
        // table[i][j] = min(table[i-1][j], table[i-1][j + 2^(i-1)])
        _ = allocator;
        _ = arr;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free table rows, then free table
        _ = self;
    }

    /// Query minimum in range [l, r] (inclusive)
    pub fn queryMin(self: *const Self, l: usize, r: usize) !i32 {
        // TODO: Query minimum using sparse table
        // Find largest k such that 2^k <= (r-l+1)
        // Return min(table[k][l], table[k][r-2^k+1])
        _ = self;
        _ = l;
        _ = r;
        return error.OutOfBounds;
    }

    /// Query maximum in range [l, r] (inclusive)
    pub fn queryMax(self: *const Self, l: usize, r: usize) !i32 {
        // TODO: Query maximum using sparse table
        _ = self;
        _ = l;
        _ = r;
        return error.OutOfBounds;
    }

    /// Calculate floor of log2
    fn log2Floor(n: usize) usize {
        // TODO: Calculate floor(log2(n))
        // Count number of bits - 1
        _ = n;
        return 0;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 7, 2, 3, 0, 5, 10, 3, 12, 18 };
    var st = try SparseTable.init(allocator, &arr);
    defer st.deinit();

    std.debug.print("Sparse Table Example\n", .{});
    std.debug.print("Query min [0,4]: {}\n", .{try st.queryMin(0, 4)});
    std.debug.print("Query min [4,7]: {}\n", .{try st.queryMin(4, 7)});
    std.debug.print("Query max [0,4]: {}\n", .{try st.queryMax(0, 4)});
}

