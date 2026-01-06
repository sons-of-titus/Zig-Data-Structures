const std = @import("std");
const testing = std.testing;
const twoSum = @import("main.zig").twoSum;

test "two sum - example 1" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const nums = [_]i32{ 2, 7, 11, 15 };
    const result = try twoSum(&nums, 9, allocator);
    defer allocator.free(result);

    try testing.expect(result.len == 2);
    try testing.expect(result[0] == 0);
    try testing.expect(result[1] == 1);
}

test "two sum - example 2" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const nums = [_]i32{ 3, 2, 4 };
    const result = try twoSum(&nums, 6, allocator);
    defer allocator.free(result);

    try testing.expect(result.len == 2);
    try testing.expect((result[0] == 1 and result[1] == 2) or (result[0] == 2 and result[1] == 1));
}

test "two sum - duplicate numbers" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const nums = [_]i32{ 3, 3 };
    const result = try twoSum(&nums, 6, allocator);
    defer allocator.free(result);

    try testing.expect(result.len == 2);
    try testing.expect((result[0] == 0 and result[1] == 1) or (result[0] == 1 and result[1] == 0));
}

