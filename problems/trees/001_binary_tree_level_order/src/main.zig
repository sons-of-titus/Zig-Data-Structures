const std = @import("std");
const Allocator = std.mem.Allocator;
const ArrayList = std.ArrayList;

// Problem: Binary Tree Level Order Traversal
// Use a Queue to solve this

pub const TreeNode = struct {
    val: i32,
    left: ?*TreeNode,
    right: ?*TreeNode,
};

pub fn levelOrder(root: ?*TreeNode, allocator: Allocator) !ArrayList(ArrayList(i32)) {
    // TODO: Implement level order traversal using a queue
    // Hint: Use ArrayList as a queue (or implement Queue from exercises)
    // Process nodes level by level
    _ = root;
    _ = allocator;
    return error.NotImplemented;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Create tree: [3,9,20,null,null,15,7]
    const node7 = try allocator.create(TreeNode);
    node7.* = TreeNode{ .val = 7, .left = null, .right = null };
    const node15 = try allocator.create(TreeNode);
    node15.* = TreeNode{ .val = 15, .left = null, .right = null };
    const node20 = try allocator.create(TreeNode);
    node20.* = TreeNode{ .val = 20, .left = node15, .right = node7 };
    const node9 = try allocator.create(TreeNode);
    node9.* = TreeNode{ .val = 9, .left = null, .right = null };
    const root = try allocator.create(TreeNode);
    root.* = TreeNode{ .val = 3, .left = node9, .right = node20 };

    var result = try levelOrder(root, allocator);
    defer {
        for (result.items) |*level| {
            level.deinit(allocator);
        }
        result.deinit(allocator);
    }

    std.debug.print("Level Order Traversal:\n", .{});
    for (result.items, 0..) |level, i| {
        std.debug.print("Level {}: ", .{i});
        for (level.items) |val| {
            std.debug.print("{} ", .{val});
        }
        std.debug.print("\n", .{});
    }
}

