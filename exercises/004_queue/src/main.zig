const std = @import("std");
const Allocator = std.mem.Allocator;

// Queue implementation (FIFO - First In First Out)
// Using a dynamic array with front and rear pointers

pub const Queue = struct {
    items: []i32,
    front: usize,
    rear: usize,
    len: usize,
    capacity: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new queue
    pub fn init(allocator: Allocator, initial_capacity: usize) !Self {
        // TODO: Allocate memory for the queue
        // Initialize front=0, rear=0, len=0
        _ = allocator;
        _ = initial_capacity;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free allocated memory
        _ = self;
    }

    /// Enqueue an item (add to rear)
    pub fn enqueue(self: *Self, item: i32) !void {
        // TODO: Add item to the rear
        // Resize if capacity is full
        _ = self;
        _ = item;
        return error.NotImplemented;
    }

    /// Dequeue an item (remove from front)
    pub fn dequeue(self: *Self) !i32 {
        // TODO: Remove and return the front item
        // Return error.EmptyQueue if empty
        _ = self;
        return error.EmptyQueue;
    }

    /// Peek at the front item without removing it
    pub fn peek(self: *const Self) !i32 {
        // TODO: Return the front item without removing it
        // Return error.EmptyQueue if empty
        _ = self;
        return error.EmptyQueue;
    }

    /// Check if the queue is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Get the size of the queue
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Resize the queue
    fn resize(self: *Self, new_capacity: usize) !void {
        // TODO: Reallocate memory and reorganize items
        _ = self;
        _ = new_capacity;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var queue = try Queue.init(allocator, 4);
    defer queue.deinit();

    std.debug.print("Queue Example\n", .{});
    std.debug.print("Enqueuing: 10, 20, 30\n", .{});

    try queue.enqueue(10);
    try queue.enqueue(20);
    try queue.enqueue(30);

    std.debug.print("Size: {}\n", .{queue.size()});
    std.debug.print("Peek: {}\n", .{try queue.peek()});
    std.debug.print("Dequeue: {}\n", .{try queue.dequeue()});
    std.debug.print("Dequeue: {}\n", .{try queue.dequeue()});
}

