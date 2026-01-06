const std = @import("std");
const Allocator = std.mem.Allocator;

// Min Heap implementation (Priority Queue)
// Parent is always <= children

pub const Heap = struct {
    items: []i32,
    len: usize,
    capacity: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new min heap
    pub fn init(allocator: Allocator, initial_capacity: usize) !Self {
        // TODO: Allocate memory for items
        _ = allocator;
        _ = initial_capacity;
        return error.NotImplemented;
    }

    /// Deinitialize and free memory
    pub fn deinit(self: *Self) void {
        // TODO: Free allocated memory
        _ = self;
    }

    /// Insert an item into the heap
    pub fn insert(self: *Self, item: i32) !void {
        // TODO: Add item at end, then bubble up
        // Resize if capacity is full
        _ = self;
        _ = item;
        return error.NotImplemented;
    }

    /// Remove and return the minimum item
    pub fn extractMin(self: *Self) !i32 {
        // TODO: Remove root, replace with last item, bubble down
        // Return error.EmptyHeap if empty
        _ = self;
        return error.EmptyHeap;
    }

    /// Peek at the minimum item without removing
    pub fn peek(self: *const Self) !i32 {
        // TODO: Return root item
        // Return error.EmptyHeap if empty
        _ = self;
        return error.EmptyHeap;
    }

    /// Check if the heap is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Get the size of the heap
    pub fn size(self: *const Self) usize {
        return self.len;
    }

    /// Bubble up an item at index to maintain heap property
    fn bubbleUp(self: *Self, index: usize) void {
        // TODO: Compare with parent, swap if parent > child
        // Continue until root or parent <= child
        _ = self;
        _ = index;
    }

    /// Bubble down an item at index to maintain heap property
    fn bubbleDown(self: *Self, index: usize) void {
        // TODO: Compare with children, swap with smaller child
        // Continue until leaf or parent <= both children
        _ = self;
        _ = index;
    }

    /// Get parent index
    fn parent(index: usize) usize {
        // TODO: Return (index - 1) / 2
        _ = index;
        return 0;
    }

    /// Get left child index
    fn leftChild(index: usize) usize {
        // TODO: Return 2 * index + 1
        _ = index;
        return 0;
    }

    /// Get right child index
    fn rightChild(index: usize) usize {
        // TODO: Return 2 * index + 2
        _ = index;
        return 0;
    }

    /// Resize the heap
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

    var heap = try Heap.init(allocator, 8);
    defer heap.deinit();

    std.debug.print("Min Heap Example\n", .{});
    std.debug.print("Inserting: 30, 10, 20, 5\n", .{});

    try heap.insert(30);
    try heap.insert(10);
    try heap.insert(20);
    try heap.insert(5);

    std.debug.print("Size: {}\n", .{heap.size()});
    std.debug.print("Peek: {}\n", .{try heap.peek()});
    std.debug.print("ExtractMin: {}\n", .{try heap.extractMin()});
    std.debug.print("ExtractMin: {}\n", .{try heap.extractMin()});
}

