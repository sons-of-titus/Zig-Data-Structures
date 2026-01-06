const std = @import("std");
const Allocator = std.mem.Allocator;

// Deque (Double-ended Queue) implementation
// Can add/remove from both ends

pub const Deque = struct {
    items: []i32,
    front: usize,
    rear: usize,
    len: usize,
    capacity: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new deque
    pub fn init(allocator: Allocator, initial_capacity: usize) !Self {
        // TODO: Allocate memory, initialize front=0, rear=0, len=0
        _ = allocator;
        _ = initial_capacity;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free allocated memory
        _ = self;
    }

    /// Add item to the front
    pub fn pushFront(self: *Self, item: i32) !void {
        // TODO: Add item at front, decrement front (with wrap-around)
        // Resize if capacity is full
        _ = self;
        _ = item;
        return error.NotImplemented;
    }

    /// Add item to the rear
    pub fn pushBack(self: *Self, item: i32) !void {
        // TODO: Add item at rear, increment rear (with wrap-around)
        // Resize if capacity is full
        _ = self;
        _ = item;
        return error.NotImplemented;
    }

    /// Remove and return item from front
    pub fn popFront(self: *Self) !i32 {
        // TODO: Remove item from front, increment front
        // Return error.EmptyDeque if empty
        _ = self;
        return error.EmptyDeque;
    }

    /// Remove and return item from rear
    pub fn popBack(self: *Self) !i32 {
        // TODO: Remove item from rear, decrement rear
        // Return error.EmptyDeque if empty
        _ = self;
        return error.EmptyDeque;
    }

    /// Peek at front item
    pub fn peekFront(self: *const Self) !i32 {
        // TODO: Return front item without removing
        _ = self;
        return error.EmptyDeque;
    }

    /// Peek at rear item
    pub fn peekBack(self: *const Self) !i32 {
        // TODO: Return rear item without removing
        _ = self;
        return error.EmptyDeque;
    }

    /// Check if deque is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Get the size
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Resize the deque
    fn resize(self: *Self, new_capacity: usize) !void {
        // TODO: Reallocate and reorganize items
        _ = self;
        _ = new_capacity;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var deque = try Deque.init(allocator, 4);
    defer deque.deinit();

    std.debug.print("Deque Example\n", .{});
    std.debug.print("PushFront: 10, PushBack: 20, PushFront: 5\n", .{});

    try deque.pushFront(10);
    try deque.pushBack(20);
    try deque.pushFront(5);

    std.debug.print("Size: {}\n", .{deque.size()});
    std.debug.print("PeekFront: {}\n", .{try deque.peekFront()});
    std.debug.print("PeekBack: {}\n", .{try deque.peekBack()});
}

