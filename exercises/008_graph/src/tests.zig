const std = @import("std");
const testing = std.testing;
const Graph = @import("main.zig").Graph;
const ArrayList = std.ArrayList;

test "initialize graph" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var graph = try Graph.init(allocator, 5);
    defer graph.deinit();

    try testing.expect(graph.vertexCount() == 5);
}

test "add and check edges" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var graph = try Graph.init(allocator, 4);
    defer graph.deinit();

    try graph.addEdge(0, 1);
    try graph.addEdge(0, 2);
    try graph.addEdge(1, 3);

    try testing.expect(graph.hasEdge(0, 1));
    try testing.expect(graph.hasEdge(1, 0)); // Undirected
    try testing.expect(graph.hasEdge(0, 2));
    try testing.expect(graph.hasEdge(2, 0)); // Undirected
    try testing.expect(!graph.hasEdge(0, 3));
}

test "remove edge" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var graph = try Graph.init(allocator, 4);
    defer graph.deinit();

    try graph.addEdge(0, 1);
    try graph.addEdge(0, 2);
    try graph.removeEdge(0, 1);

    try testing.expect(!graph.hasEdge(0, 1));
    try testing.expect(!graph.hasEdge(1, 0));
    try testing.expect(graph.hasEdge(0, 2));
}

test "get neighbors" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var graph = try Graph.init(allocator, 4);
    defer graph.deinit();

    try graph.addEdge(0, 1);
    try graph.addEdge(0, 2);
    try graph.addEdge(0, 3);

    const neighbors = try graph.getNeighbors(0);
    try testing.expect(neighbors.len == 3);
    // Neighbors should contain 1, 2, 3 (order may vary)
}

