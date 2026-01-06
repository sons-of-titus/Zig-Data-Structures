const std = @import("std");

// Problem: Valid Parentheses
// Use a Stack to solve this problem

pub fn isValid(s: []const u8) bool {
    // TODO: Implement using a stack
    // Hint: Use std.ArrayList as a stack
    // Push opening brackets, pop and check when encountering closing brackets
    _ = s;
    return false;
}

pub fn main() !void {
    const examples = [_]struct { []const u8, bool }{
        .{ "()", true },
        .{ "()[]{}", true },
        .{ "(]", false },
        .{ "([)]", false },
        .{ "{[]}", true },
        .{ "", true },
        .{ "(((", false },
        .{ ")))", false },
    };

    std.debug.print("Valid Parentheses Problem\n", .{});
    for (examples) |ex| {
        const result = isValid(ex[0]);
        const status = if (result == ex[1]) "✓" else "✗";
        std.debug.print("{s} Input: '{s}' Expected: {} Got: {} {s}\n", .{ status, ex[0], ex[1], result, if (result == ex[1]) "" else "❌" });
    }
}

