const std = @import("std");
const testing = std.testing;
const Allocator = std.mem.Allocator;

// Dynamic Array (Vector) implementation
// A dynamic array that can grow and shrink as needed

pub const DynamicArray = struct {
    items: []i32,
    len: usize,
    capacity: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new dynamic array with initial capacity
    pub fn init(allocator: Allocator, initial_capacity: usize) !Self {
        // TODO: Allocate memory for the array
        // Hint: Use allocator.alloc() to allocate memory
        // Return a Self struct with the allocated items, len=0, capacity, and allocator
        _ = allocator;
        _ = initial_capacity;
        return error.NotImplemented;
    }

    /// Deinitialize and free all memory
    pub fn deinit(self: *Self) void {
        // TODO: Free the allocated memory
        // Hint: Use allocator.free() to free the memory
        _ = self;
    }

    /// Append an item to the end of the array
    pub fn append(self: *Self, item: i32) !void {
        // TODO: Add item to the end
        // If capacity is full, resize the array (double the capacity)
        // Hint: Check if len >= capacity, if so call resize()
        _ = self;
        _ = item;
        return error.NotImplemented;
    }

    /// Get an item at a specific index
    pub fn get(self: *const Self, index: usize) !i32 {
        // TODO: Return the item at index
        // Hint: Check bounds (index must be < len)
        // Return error.IndexOutOfBounds if index >= len
        _ = self;
        _ = index;
        return error.IndexOutOfBounds;
    }

    /// Set an item at a specific index
    pub fn set(self: *Self, index: usize, item: i32) !void {
        // TODO: Set the item at index
        // Hint: Check bounds (index must be < len)
        // Return error.IndexOutOfBounds if index >= len
        _ = self;
        _ = index;
        _ = item;
        return error.IndexOutOfBounds;
    }

    /// Remove and return the last item
    pub fn pop(self: *Self) !i32 {
        // TODO: Remove and return the last item
        // Hint: Check if array is empty (len == 0)
        // Return error.EmptyArray if len == 0
        _ = self;
        return error.EmptyArray;
    }

    /// Get the current length
    pub fn length(self: *const Self) usize {
        return self.len;
    }

    /// Check if the array is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.len == 0;
    }

    /// Resize the array to a new capacity
    fn resize(self: *Self, new_capacity: usize) !void {
        // TODO: Reallocate memory to new_capacity
        // Hint: Use allocator.realloc() to resize
        // Copy existing items to the new memory
        _ = self;
        _ = new_capacity;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 2);
    defer arr.deinit();

    std.debug.print("Dynamic Array Example\n", .{});
    std.debug.print("Appending items: 10, 20, 30\n", .{});

    try arr.append(10);
    try arr.append(20);
    try arr.append(30);

    std.debug.print("Length: {}\n", .{arr.length()});
    std.debug.print("Item at index 0: {}\n", .{try arr.get(0)});
    std.debug.print("Item at index 1: {}\n", .{try arr.get(1)});
    std.debug.print("Item at index 2: {}\n", .{try arr.get(2)});
}
