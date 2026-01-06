const std = @import("std");
const Allocator = std.mem.Allocator;

// Doubly Linked List implementation
// Each node has pointers to both next and previous nodes

pub const Node = struct {
    data: i32,
    next: ?*Node,
    prev: ?*Node,
};

pub const DoublyLinkedList = struct {
    head: ?*Node,
    tail: ?*Node,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty doubly linked list
    pub fn init(allocator: Allocator) Self {
        return Self{
            .head = null,
            .tail = null,
            .allocator = allocator,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Traverse the list and free all nodes
        _ = self;
    }

    /// Add an item to the front of the list
    pub fn prepend(self: *Self, data: i32) !void {
        // TODO: Create a new node and make it the head
        // Update head.prev and old head if exists
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Add an item to the end of the list
    pub fn append(self: *Self, data: i32) !void {
        // TODO: Create a new node and add it to the end
        // Update tail.next and new node.prev
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Remove the first occurrence of data
    pub fn remove(self: *Self, data: i32) !void {
        // TODO: Find and remove the first node with matching data
        // Update both next and prev pointers
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Remove node at a specific index
    pub fn removeAt(self: *Self, index: usize) !void {
        // TODO: Remove node at index
        // Update both next and prev pointers
        _ = self;
        _ = index;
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

    /// Reverse the list in-place
    pub fn reverse(self: *Self) void {
        // TODO: Reverse the list by swapping next and prev pointers
        _ = self;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = DoublyLinkedList.init(allocator);
    defer list.deinit();

    std.debug.print("Doubly Linked List Example\n", .{});
    std.debug.print("Appending items: 10, 20, 30\n", .{});

    try list.append(10);
    try list.append(20);
    try list.append(30);

    std.debug.print("Length: {}\n", .{list.length()});
    std.debug.print("Contains 20: {}\n", .{list.contains(20)});
    std.debug.print("Item at index 1: {}\n", .{try list.get(1)});
}

