const std = @import("std");
const testing = std.testing;
const levelOrder = @import("main.zig").levelOrder;
const TreeNode = @import("main.zig").TreeNode;

test "level order - example 1" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var node7 = try allocator.create(TreeNode);
    node7.* = TreeNode{ .val = 7, .left = null, .right = null };
    var node15 = try allocator.create(TreeNode);
    node15.* = TreeNode{ .val = 15, .left = null, .right = null };
    var node20 = try allocator.create(TreeNode);
    node20.* = TreeNode{ .val = 20, .left = node15, .right = node7 };
    var node9 = try allocator.create(TreeNode);
    node9.* = TreeNode{ .val = 9, .left = null, .right = null };
    var root = try allocator.create(TreeNode);
    root.* = TreeNode{ .val = 3, .left = node9, .right = node20 };

    const result = try levelOrder(root, allocator);
    defer {
        for (result.items) |level| {
            level.deinit(allocator);
        }
        result.deinit(allocator);
    }

    try testing.expect(result.items.len == 3);
    try testing.expect(result.items[0].items.len == 1);
    try testing.expect(result.items[0].items[0] == 3);
    try testing.expect(result.items[1].items.len == 2);
    try testing.expect(result.items[2].items.len == 2);
}

test "level order - empty tree" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const result = try levelOrder(null, allocator);
    defer result.deinit();

    try testing.expect(result.items.len == 0);
}

