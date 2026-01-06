const std = @import("std");
const Allocator = std.mem.Allocator;

// Stack implementation (LIFO - Last In First Out)
// Using a dynamic array as the underlying storage

pub const Stack = struct {
    items: []i32,
    len: usize,
    capacity: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new stack
    pub fn init(allocator: Allocator, initial_capacity: usize) !Self {
        // TODO: Allocate memory for the stack
        _ = allocator;
        _ = initial_capacity;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free allocated memory
        _ = self;
    }

    /// Push an item onto the stack
    pub fn push(self: *Self, item: i32) !void {
        // TODO: Add item to the top
        // Resize if capacity is full
        _ = self;
        _ = item;
        return error.NotImplemented;
    }

    /// Pop and return the top item
    pub fn pop(self: *Self) !i32 {
        // TODO: Remove and return the top item
        // Return error.EmptyStack if empty
        _ = self;
        return error.EmptyStack;
    }

    /// Peek at the top item without removing it
    pub fn peek(self: *const Self) !i32 {
        // TODO: Return the top item without removing it
        // Return error.EmptyStack if empty
        _ = self;
        return error.EmptyStack;
    }

    /// Check if the stack is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Get the size of the stack
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Resize the stack
    fn resize(self: *Self, new_capacity: usize) !void {
        // TODO: Reallocate memory
        _ = self;
        _ = new_capacity;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try Stack.init(allocator, 4);
    defer stack.deinit();

    std.debug.print("Stack Example\n", .{});
    std.debug.print("Pushing: 10, 20, 30\n", .{});

    try stack.push(10);
    try stack.push(20);
    try stack.push(30);

    std.debug.print("Size: {}\n", .{stack.size()});
    std.debug.print("Peek: {}\n", .{try stack.peek()});
    std.debug.print("Pop: {}\n", .{try stack.pop()});
    std.debug.print("Pop: {}\n", .{try stack.pop()});
}

