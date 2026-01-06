const std = @import("std");
const testing = std.testing;
const Deque = @import("main.zig").Deque;

test "initialize deque" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var deque = try Deque.init(allocator, 4);
    defer deque.deinit();

    try testing.expect(deque.isEmpty());
    try testing.expect(deque.size() == 0);
}

test "pushFront and popFront" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var deque = try Deque.init(allocator, 4);
    defer deque.deinit();

    try deque.pushFront(10);
    try deque.pushFront(20);
    try deque.pushFront(30);

    try testing.expect(deque.size() == 3);
    try testing.expect(try deque.popFront() == 30);
    try testing.expect(try deque.popFront() == 20);
    try testing.expect(try deque.popFront() == 10);
}

test "pushBack and popBack" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var deque = try Deque.init(allocator, 4);
    defer deque.deinit();

    try deque.pushBack(10);
    try deque.pushBack(20);
    try deque.pushBack(30);

    try testing.expect(deque.size() == 3);
    try testing.expect(try deque.popBack() == 30);
    try testing.expect(try deque.popBack() == 20);
    try testing.expect(try deque.popBack() == 10);
}

test "mixed operations" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var deque = try Deque.init(allocator, 4);
    defer deque.deinit();

    try deque.pushFront(10);
    try deque.pushBack(20);
    try deque.pushFront(5);

    try testing.expect(try deque.peekFront() == 5);
    try testing.expect(try deque.peekBack() == 20);
    try testing.expect(deque.size() == 3);
}

test "pop from empty deque" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var deque = try Deque.init(allocator, 4);
    defer deque.deinit();

    try testing.expectError(error.EmptyDeque, deque.popFront());
    try testing.expectError(error.EmptyDeque, deque.popBack());
    try testing.expectError(error.EmptyDeque, deque.peekFront());
    try testing.expectError(error.EmptyDeque, deque.peekBack());
}

