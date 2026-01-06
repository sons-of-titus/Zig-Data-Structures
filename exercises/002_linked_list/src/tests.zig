const std = @import("std");
const testing = std.testing;
const LinkedList = @import("main.zig").LinkedList;

test "initialize linked list" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try testing.expect(list.isEmpty());
    try testing.expect(list.length() == 0);
}

test "prepend items" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try list.prepend(10);
    try list.prepend(20);
    try list.prepend(30);

    try testing.expect(list.length() == 3);
    try testing.expect(try list.get(0) == 30);
    try testing.expect(try list.get(1) == 20);
    try testing.expect(try list.get(2) == 10);
}

test "append items" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try list.append(10);
    try list.append(20);
    try list.append(30);

    try testing.expect(list.length() == 3);
    try testing.expect(try list.get(0) == 10);
    try testing.expect(try list.get(1) == 20);
    try testing.expect(try list.get(2) == 30);
}

test "contains" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try list.append(10);
    try list.append(20);
    try list.append(30);

    try testing.expect(list.contains(20));
    try testing.expect(list.contains(10));
    try testing.expect(!list.contains(40));
}

test "remove item" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try list.append(10);
    try list.append(20);
    try list.append(30);

    try list.remove(20);
    try testing.expect(list.length() == 2);
    try testing.expect(!list.contains(20));
    try testing.expect(try list.get(0) == 10);
    try testing.expect(try list.get(1) == 30);
}

test "remove head" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try list.append(10);
    try list.append(20);
    try list.remove(10);

    try testing.expect(list.length() == 1);
    try testing.expect(try list.get(0) == 20);
}

test "get out of bounds" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = LinkedList.init(allocator);
    defer list.deinit();

    try list.append(10);

    try testing.expectError(error.IndexOutOfBounds, list.get(1));
}

