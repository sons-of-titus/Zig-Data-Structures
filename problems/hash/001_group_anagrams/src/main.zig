const std = @import("std");
const Allocator = std.mem.Allocator;
const ArrayList = std.ArrayList;
const HashMap = std.HashMap;

// Problem: Group Anagrams
// Use a Hash Map to group strings by their sorted characters

pub fn groupAnagrams(strs: []const []const u8, allocator: Allocator) !ArrayList(ArrayList([]const u8)) {
    // TODO: Implement using a hash map
    // Hint: Use HashMap([]const u8, ArrayList([]const u8))
    // Key: sorted string, Value: list of anagrams
    // For each string, sort it and add to corresponding group
    _ = strs;
    _ = allocator;
    return error.NotImplemented;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const strs = [_][]const u8{ "eat", "tea", "tan", "ate", "nat", "bat" };
    var result = try groupAnagrams(&strs, allocator);
    defer {
        for (result.items) |*group| {
            group.deinit(allocator);
        }
        result.deinit(allocator);
    }

    std.debug.print("Group Anagrams:\n", .{});
    for (result.items, 0..) |group, i| {
        std.debug.print("Group {}: ", .{i});
        for (group.items) |str| {
            std.debug.print("{s} ", .{str});
        }
        std.debug.print("\n", .{});
    }
}

