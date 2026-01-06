const std = @import("std");
const testing = std.testing;
const isValid = @import("main.zig").isValid;

test "valid parentheses - simple cases" {
    try testing.expect(isValid("()"));
    try testing.expect(isValid("()[]{}"));
    try testing.expect(!isValid("(]"));
    try testing.expect(!isValid("([)]"));
    try testing.expect(isValid("{[]}"));
}

test "valid parentheses - edge cases" {
    try testing.expect(isValid(""));
    try testing.expect(!isValid("((("));
    try testing.expect(!isValid(")))"));
    try testing.expect(!isValid("([)"));
    try testing.expect(isValid("((()))"));
}

test "valid parentheses - complex cases" {
    try testing.expect(isValid("([{}])"));
    try testing.expect(!isValid("([{])}"));
    try testing.expect(isValid("(([]))"));
    try testing.expect(!isValid("(([))"));
}

