const std = @import("std");
const testing = std.testing;
const Stack = @import("main.zig").Stack;

test "initialize stack" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try Stack.init(allocator, 4);
    defer stack.deinit();

    try testing.expect(stack.isEmpty());
    try testing.expect(stack.size() == 0);
}

test "push and pop" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try Stack.init(allocator, 4);
    defer stack.deinit();

    try stack.push(10);
    try stack.push(20);
    try stack.push(30);

    try testing.expect(stack.size() == 3);
    try testing.expect(try stack.pop() == 30);
    try testing.expect(try stack.pop() == 20);
    try testing.expect(try stack.pop() == 10);
    try testing.expect(stack.isEmpty());
}

test "peek" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try Stack.init(allocator, 4);
    defer stack.deinit();

    try stack.push(10);
    try stack.push(20);

    try testing.expect(try stack.peek() == 20);
    try testing.expect(stack.size() == 2); // Size shouldn't change
    try testing.expect(try stack.peek() == 20); // Can peek multiple times
}

test "pop from empty stack" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try Stack.init(allocator, 4);
    defer stack.deinit();

    try testing.expectError(error.EmptyStack, stack.pop());
    try testing.expectError(error.EmptyStack, stack.peek());
}

test "LIFO order" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try Stack.init(allocator, 4);
    defer stack.deinit();

    try stack.push(1);
    try stack.push(2);
    try stack.push(3);

    try testing.expect(try stack.pop() == 3);
    try testing.expect(try stack.pop() == 2);
    try testing.expect(try stack.pop() == 1);
}

