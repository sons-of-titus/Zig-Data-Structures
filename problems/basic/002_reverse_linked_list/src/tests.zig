const std = @import("std");
const testing = std.testing;
const reverseList = @import("main.zig").reverseList;
const ListNode = @import("main.zig").ListNode;

test "reverse linked list - empty" {
    try testing.expect(reverseList(null) == null);
}

test "reverse linked list - single node" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var node = try allocator.create(ListNode);
    node.* = ListNode{ .val = 1, .next = null };

    const reversed = reverseList(node);
    try testing.expect(reversed != null);
    try testing.expect(reversed.?.val == 1);
    try testing.expect(reversed.?.next == null);
}

test "reverse linked list - multiple nodes" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var node3 = try allocator.create(ListNode);
    node3.* = ListNode{ .val = 3, .next = null };
    var node2 = try allocator.create(ListNode);
    node2.* = ListNode{ .val = 2, .next = node3 };
    var node1 = try allocator.create(ListNode);
    node1.* = ListNode{ .val = 1, .next = node2 };

    const reversed = reverseList(node1);
    try testing.expect(reversed != null);
    try testing.expect(reversed.?.val == 3);
    try testing.expect(reversed.?.next.?.val == 2);
    try testing.expect(reversed.?.next.?.next.?.val == 1);
    try testing.expect(reversed.?.next.?.next.?.next == null);
}

