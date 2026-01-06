const std = @import("std");
const Allocator = std.mem.Allocator;
const HashMap = std.HashMap;

// Problem: Two Sum
// Use a Hash Map to solve this efficiently

pub fn twoSum(nums: []const i32, target: i32, allocator: Allocator) ![]usize {
    // TODO: Implement using a hash map
    // Hint: Use std.HashMap(i32, usize) to store number -> index
    // For each number, check if (target - number) exists in map
    // If found, return indices, otherwise add to map
    _ = nums;
    _ = target;
    _ = allocator;
    return error.NotImplemented;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const examples = [_]struct { []const i32, i32 }{
        .{ &[_]i32{ 2, 7, 11, 15 }, 9 },
        .{ &[_]i32{ 3, 2, 4 }, 6 },
        .{ &[_]i32{ 3, 3 }, 6 },
    };

    std.debug.print("Two Sum Problem\n", .{});
    for (examples, 0..) |ex, i| {
        const result = try twoSum(ex[0], ex[1], allocator);
        defer allocator.free(result);
        std.debug.print("Example {}: nums = ", .{i + 1});
        for (ex[0]) |n| {
            std.debug.print("{} ", .{n});
        }
        std.debug.print(", target = {}, result = [{}, {}]\n", .{ ex[1], result[0], result[1] });
    }
}

