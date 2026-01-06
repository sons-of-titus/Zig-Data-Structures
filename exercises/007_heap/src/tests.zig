const std = @import("std");
const testing = std.testing;
const Heap = @import("main.zig").Heap;

test "initialize heap" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var heap = try Heap.init(allocator, 8);
    defer heap.deinit();

    try testing.expect(heap.isEmpty());
    try testing.expect(heap.size() == 0);
}

test "insert and extract min" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var heap = try Heap.init(allocator, 8);
    defer heap.deinit();

    try heap.insert(30);
    try heap.insert(10);
    try heap.insert(20);
    try heap.insert(5);

    try testing.expect(heap.size() == 4);
    try testing.expect(try heap.extractMin() == 5);
    try testing.expect(try heap.extractMin() == 10);
    try testing.expect(try heap.extractMin() == 20);
    try testing.expect(try heap.extractMin() == 30);
    try testing.expect(heap.isEmpty());
}

test "peek" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var heap = try Heap.init(allocator, 8);
    defer heap.deinit();

    try heap.insert(30);
    try heap.insert(10);
    try heap.insert(20);

    try testing.expect(try heap.peek() == 10);
    try testing.expect(heap.size() == 3); // Size shouldn't change
}

test "extract from empty heap" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var heap = try Heap.init(allocator, 8);
    defer heap.deinit();

    try testing.expectError(error.EmptyHeap, heap.extractMin());
    try testing.expectError(error.EmptyHeap, heap.peek());
}

test "heap property maintained" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var heap = try Heap.init(allocator, 8);
    defer heap.deinit();

    // Insert in random order
    try heap.insert(50);
    try heap.insert(20);
    try heap.insert(30);
    try heap.insert(10);
    try heap.insert(40);

    // Should extract in sorted order
    try testing.expect(try heap.extractMin() == 10);
    try testing.expect(try heap.extractMin() == 20);
    try testing.expect(try heap.extractMin() == 30);
    try testing.expect(try heap.extractMin() == 40);
    try testing.expect(try heap.extractMin() == 50);
}

