const std = @import("std");
const Allocator = std.mem.Allocator;

// Problem: Reverse Linked List

pub const ListNode = struct {
    val: i32,
    next: ?*ListNode,
};

pub fn reverseList(head: ?*ListNode) ?*ListNode {
    // TODO: Reverse the linked list iteratively
    // Hint: Use three pointers: prev, curr, next
    // Traverse and reverse the links
    _ = head;
    return null;
}

pub fn reverseListRecursive(head: ?*ListNode) ?*ListNode {
    // TODO: Reverse the linked list recursively (optional)
    _ = head;
    return null;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Create list: 1 -> 2 -> 3 -> 4 -> 5
    const node5 = try allocator.create(ListNode);
    node5.* = ListNode{ .val = 5, .next = null };
    const node4 = try allocator.create(ListNode);
    node4.* = ListNode{ .val = 4, .next = node5 };
    const node3 = try allocator.create(ListNode);
    node3.* = ListNode{ .val = 3, .next = node4 };
    const node2 = try allocator.create(ListNode);
    node2.* = ListNode{ .val = 2, .next = node3 };
    const node1 = try allocator.create(ListNode);
    node1.* = ListNode{ .val = 1, .next = node2 };

    std.debug.print("Original list: ", .{});
    var curr: ?*ListNode = node1;
    while (curr) |node| {
        std.debug.print("{} ", .{node.val});
        curr = node.next;
    }
    std.debug.print("\n", .{});

    const reversed = reverseList(node1);
    std.debug.print("Reversed list: ", .{});
    curr = reversed;
    while (curr) |node| {
        std.debug.print("{} ", .{node.val});
        curr = node.next;
    }
    std.debug.print("\n", .{});
}

