const std = @import("std");
const testing = std.testing;
const CircularBuffer = @import("main.zig").CircularBuffer;

test "initialize circular buffer" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 5);
    defer buffer.deinit();

    try testing.expect(buffer.isEmpty());
    try testing.expect(buffer.size() == 0);
    try testing.expect(buffer.getCapacity() == 5);
}

test "write and read" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 5);
    defer buffer.deinit();

    buffer.write(10);
    buffer.write(20);
    buffer.write(30);

    try testing.expect(buffer.size() == 3);
    try testing.expect(try buffer.read() == 10);
    try testing.expect(try buffer.read() == 20);
    try testing.expect(try buffer.read() == 30);
    try testing.expect(buffer.isEmpty());
}

test "overwrite when full" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 3);
    defer buffer.deinit();

    buffer.write(10);
    buffer.write(20);
    buffer.write(30);
    buffer.write(40); // Should overwrite 10

    try testing.expect(buffer.isFull());
    try testing.expect(try buffer.read() == 20); // 10 was overwritten
    try testing.expect(try buffer.read() == 30);
    try testing.expect(try buffer.read() == 40);
}

test "peek" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 5);
    defer buffer.deinit();

    buffer.write(10);
    buffer.write(20);

    try testing.expect(try buffer.peek() == 10);
    try testing.expect(buffer.size() == 2); // Size shouldn't change
    try testing.expect(try buffer.peek() == 10); // Can peek multiple times
}

test "read from empty buffer" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 5);
    defer buffer.deinit();

    try testing.expectError(error.EmptyBuffer, buffer.read());
    try testing.expectError(error.EmptyBuffer, buffer.peek());
}

test "clear" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var buffer = try CircularBuffer.init(allocator, 5);
    defer buffer.deinit();

    buffer.write(10);
    buffer.write(20);
    buffer.clear();

    try testing.expect(buffer.isEmpty());
    try testing.expect(buffer.size() == 0);
}

