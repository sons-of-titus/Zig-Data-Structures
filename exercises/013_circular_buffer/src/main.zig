const std = @import("std");
const Allocator = std.mem.Allocator;

// Circular Buffer (Ring Buffer) implementation
// Fixed-size buffer that overwrites oldest data when full

pub const CircularBuffer = struct {
    items: []i32,
    head: usize,
    tail: usize,
    len: usize,
    capacity: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new circular buffer with fixed capacity
    pub fn init(allocator: Allocator, capacity: usize) !Self {
        // TODO: Allocate memory for items
        // Initialize head=0, tail=0, len=0
        _ = allocator;
        _ = capacity;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free allocated memory
        _ = self;
    }

    /// Add an item to the buffer (overwrites if full)
    pub fn write(self: *Self, item: i32) void {
        // TODO: Add item at tail
        // If full, overwrite oldest (increment head)
        // Increment tail with wrap-around
        _ = self;
        _ = item;
    }

    /// Read and remove an item from the buffer
    pub fn read(self: *Self) !i32 {
        // TODO: Read item at head, increment head with wrap-around
        // Return error.EmptyBuffer if empty
        _ = self;
        return error.EmptyBuffer;
    }

    /// Peek at the next item without removing it
    pub fn peek(self: *const Self) !i32 {
        // TODO: Return item at head without removing
        // Return error.EmptyBuffer if empty
        _ = self;
        return error.EmptyBuffer;
    }

    /// Check if buffer is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Check if buffer is full
    pub fn isFull(self: *const Self) bool {
        return self.len == self.capacity;
    }

    /// Get the number of items
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Get the capacity
    pub fn getCapacity(self: *const Self) usize {
        return self.capacity;
    }

    /// Clear the buffer
    pub fn clear(self: *Self) void {
        // TODO: Reset head, tail, and len
        _ = self;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 3);
    defer buffer.deinit();

    std.debug.print("Circular Buffer Example\n", .{});
    std.debug.print("Writing: 10, 20, 30, 40\n", .{});

    buffer.write(10);
    buffer.write(20);
    buffer.write(30);
    buffer.write(40); // Overwrites 10

    std.debug.print("Size: {}\n", .{buffer.size()});
    std.debug.print("IsFull: {}\n", .{buffer.isFull()});
    std.debug.print("Read: {}\n", .{try buffer.read()});
}

