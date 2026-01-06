const std = @import("std");
const testing = std.testing;
const DynamicArray = @import("main.zig").DynamicArray;

test "initialize dynamic array" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 4);
    defer arr.deinit();

    try testing.expect(arr.length() == 0);
    try testing.expect(arr.isEmpty());
}

test "append items" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 2);
    defer arr.deinit();

    try arr.append(10);
    try arr.append(20);
    try arr.append(30);

    try testing.expect(arr.length() == 3);
    try testing.expect(!arr.isEmpty());
    try testing.expect(try arr.get(0) == 10);
    try testing.expect(try arr.get(1) == 20);
    try testing.expect(try arr.get(2) == 30);
}

test "get and set items" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 4);
    defer arr.deinit();

    try arr.append(10);
    try arr.append(20);
    try arr.append(30);

    try arr.set(1, 25);
    try testing.expect(try arr.get(1) == 25);

    try arr.set(0, 5);
    try testing.expect(try arr.get(0) == 5);
}

test "pop items" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 4);
    defer arr.deinit();

    try arr.append(10);
    try arr.append(20);
    try arr.append(30);

    try testing.expect(try arr.pop() == 30);
    try testing.expect(arr.length() == 2);
    try testing.expect(try arr.pop() == 20);
    try testing.expect(arr.length() == 1);
    try testing.expect(try arr.pop() == 10);
    try testing.expect(arr.length() == 0);
    try testing.expect(arr.isEmpty());
}

test "out of bounds get" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 4);
    defer arr.deinit();

    try arr.append(10);

    try testing.expectError(error.IndexOutOfBounds, arr.get(1));
    try testing.expectError(error.IndexOutOfBounds, arr.get(100));
}

test "out of bounds set" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 4);
    defer arr.deinit();

    try arr.append(10);

    try testing.expectError(error.IndexOutOfBounds, arr.set(1, 20));
}

test "pop from empty array" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 4);
    defer arr.deinit();

    try testing.expectError(error.EmptyArray, arr.pop());
}

test "resize on append" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var arr = try DynamicArray.init(allocator, 2);
    defer arr.deinit();

    // Fill initial capacity
    try arr.append(1);
    try arr.append(2);
    // This should trigger resize
    try arr.append(3);
    try arr.append(4);
    try arr.append(5);

    try testing.expect(arr.length() == 5);
    try testing.expect(try arr.get(0) == 1);
    try testing.expect(try arr.get(4) == 5);
}
