const std = @import("std");
const testing = std.testing;
const SparseTable = @import("main.zig").SparseTable;

test "initialize sparse table" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 7, 2, 3, 0, 5, 10, 3, 12, 18 };
    var st = try SparseTable.init(allocator, &arr);
    defer st.deinit();
}

test "query minimum" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 7, 2, 3, 0, 5, 10, 3, 12, 18 };
    var st = try SparseTable.init(allocator, &arr);
    defer st.deinit();

    try testing.expect(try st.queryMin(0, 4) == 0);
    try testing.expect(try st.queryMin(4, 7) == 3);
    try testing.expect(try st.queryMin(0, 8) == 0);
}

test "query maximum" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const arr = [_]i32{ 7, 2, 3, 0, 5, 10, 3, 12, 18 };
    var st = try SparseTable.init(allocator, &arr);
    defer st.deinit();

    try testing.expect(try st.queryMax(0, 4) == 7);
    try testing.expect(try st.queryMax(4, 7) == 12);
    try testing.expect(try st.queryMax(0, 8) == 18);
}

