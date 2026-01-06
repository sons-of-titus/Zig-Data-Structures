const std = @import("std");
const Allocator = std.mem.Allocator;

// Binary Search Tree implementation
// Left subtree < node < Right subtree

pub const Node = struct {
    data: i32,
    left: ?*Node,
    right: ?*Node,
};

pub const BinarySearchTree = struct {
    root: ?*Node,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new empty BST
    pub fn init(allocator: Allocator) Self {
        return Self{
            .root = null,
            .allocator = allocator,
        };
    }

    /// Deinitialize and free all nodes
    pub fn deinit(self: *Self) void {
        // TODO: Traverse and free all nodes recursively
        _ = self;
    }

    /// Insert a value into the BST
    pub fn insert(self: *Self, data: i32) !void {
        // TODO: Insert data maintaining BST property
        // If root is null, create root node
        // Otherwise, find correct position and insert
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Search for a value in the BST
    pub fn search(self: *const Self, data: i32) bool {
        // TODO: Search for data in the tree
        // Return true if found, false otherwise
        _ = self;
        _ = data;
        return false;
    }

    /// Find the minimum value in the tree
    pub fn findMin(self: *const Self) !i32 {
        // TODO: Find the leftmost node
        // Return error.EmptyTree if tree is empty
        _ = self;
        return error.EmptyTree;
    }

    /// Find the maximum value in the tree
    pub fn findMax(self: *const Self) !i32 {
        // TODO: Find the rightmost node
        // Return error.EmptyTree if tree is empty
        _ = self;
        return error.EmptyTree;
    }

    /// Remove a value from the BST
    pub fn remove(self: *Self, data: i32) !void {
        // TODO: Remove data from the tree
        // Handle three cases: no children, one child, two children
        _ = self;
        _ = data;
        return error.NotImplemented;
    }

    /// Check if the tree is empty
    pub fn isEmpty(self: *const Self) bool {
        return self.root == null;
    }

    /// Helper function to free a node and its children recursively
    fn freeNode(self: *Self, node: ?*Node) void {
        // TODO: Recursively free left, right, then node
        _ = self;
        _ = node;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var bst = BinarySearchTree.init(allocator);
    defer bst.deinit();

    std.debug.print("Binary Search Tree Example\n", .{});
    std.debug.print("Inserting: 50, 30, 70, 20, 40\n", .{});

    try bst.insert(50);
    try bst.insert(30);
    try bst.insert(70);
    try bst.insert(20);
    try bst.insert(40);

    std.debug.print("Search for 30: {}\n", .{bst.search(30)});
    std.debug.print("Min: {}\n", .{try bst.findMin()});
    std.debug.print("Max: {}\n", .{try bst.findMax()});
}

