const std = @import("std");
const testing = std.testing;
const Queue = @import("main.zig").Queue;

test "initialize queue" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var queue = try Queue.init(allocator, 4);
    defer queue.deinit();

    try testing.expect(queue.isEmpty());
    try testing.expect(queue.size() == 0);
}

test "enqueue and dequeue" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var queue = try Queue.init(allocator, 4);
    defer queue.deinit();

    try queue.enqueue(10);
    try queue.enqueue(20);
    try queue.enqueue(30);

    try testing.expect(queue.size() == 3);
    try testing.expect(try queue.dequeue() == 10);
    try testing.expect(try queue.dequeue() == 20);
    try testing.expect(try queue.dequeue() == 30);
    try testing.expect(queue.isEmpty());
}

test "peek" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var queue = try Queue.init(allocator, 4);
    defer queue.deinit();

    try queue.enqueue(10);
    try queue.enqueue(20);

    try testing.expect(try queue.peek() == 10);
    try testing.expect(queue.size() == 2); // Size shouldn't change
    try testing.expect(try queue.peek() == 10); // Can peek multiple times
}

test "dequeue from empty queue" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var queue = try Queue.init(allocator, 4);
    defer queue.deinit();

    try testing.expectError(error.EmptyQueue, queue.dequeue());
    try testing.expectError(error.EmptyQueue, queue.peek());
}

test "FIFO order" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var queue = try Queue.init(allocator, 4);
    defer queue.deinit();

    try queue.enqueue(1);
    try queue.enqueue(2);
    try queue.enqueue(3);

    try testing.expect(try queue.dequeue() == 1);
    try testing.expect(try queue.dequeue() == 2);
    try testing.expect(try queue.dequeue() == 3);
}

