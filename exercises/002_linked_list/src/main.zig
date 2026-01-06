const std = @import("std");
const Allocator = std.mem.Allocator;

// Singly Linked List implementation
// Each node contains data and a pointer to the next node

pub const Node = struct {
    data: i32,
    next: ?*Node,
};

pub const LinkedList = struct {
    head: ?*Node,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty linked list
    pub fn init(allocator: Allocator) Self {
        // TODO: Return a Self with head = null and allocator
        return Self{
            .head = null,
            .allocator = allocator,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Traverse the list and free all nodes
        // Hint: Use a loop to iterate through nodes and free each one
        _ = self;
    }

    /// Add an item to the front of the list
    pub fn prepend(self: *Self, data: i32) !void {
        // TODO: Create a new node and make it the head
        // Hint: Allocate a Node, set its data and next pointer
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Add an item to the end of the list
    pub fn append(self: *Self, data: i32) !void {
        // TODO: Create a new node and add it to the end
        // Hint: Traverse to the end, then add the new node
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Remove the first occurrence of data
    pub fn remove(self: *Self, data: i32) !void {
        // TODO: Find and remove the first node with matching data
        // Hint: Handle special case when removing head
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Check if the list contains a value
    pub fn contains(self: *const Self, data: i32) bool {
        // TODO: Traverse the list and check if any node has matching data
        _ = self;
        _ = data;
        return false;
    }

    /// Get the length of the list
    pub fn length(self: *const Self) usize {
        // TODO: Traverse the list and count nodes
        _ = self;
        return 0;
    }

    /// Check if the list is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.head == null;
    }

    /// Get the value at a specific index
    pub fn get(self: *const Self, index: usize) !i32 {
        // TODO: Traverse to the index and return the data
        // Return error.IndexOutOfBounds if index >= length
        _ = self;
        _ = index;
        return error.IndexOutOfBounds;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    std.debug.print("Linked List Example\n", .{});
    std.debug.print("Appending items: 10, 20, 30\n", .{});

    try list.append(10);
    try list.append(20);
    try list.append(30);

    std.debug.print("Length: {}\n", .{list.length()});
    std.debug.print("Contains 20: {}\n", .{list.contains(20)});
    std.debug.print("Item at index 1: {}\n", .{try list.get(1)});
}

