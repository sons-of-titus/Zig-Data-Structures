const std = @import("std");
const Allocator = std.mem.Allocator;
const ArrayList = std.ArrayList;

// Graph implementation using adjacency list
// Undirected graph

pub const Graph = struct {
    vertices: ArrayList(ArrayList(i32)),
    num_vertices: usize,
    allocator: Allocator,

    const Self = @This();

    /// Initialize a new graph with n vertices
    pub fn init(allocator: Allocator, num_vertices: usize) !Self {
        // TODO: Initialize adjacency list for each vertex
        _ = allocator;
        _ = num_vertices;
        return error.NotImplemented;
    }

    /// Deinitialize and free all memory
    pub fn deinit(self: *Self) void {
        // TODO: Free all adjacency lists, then free vertices list
        _ = self;
    }

    /// Add an edge between two vertices
    pub fn addEdge(self: *Self, from: usize, to: usize) !void {
        // TODO: Add 'to' to from's adjacency list
        // Add 'from' to to's adjacency list (undirected)
        // Validate vertex indices
        _ = self;
        _ = from;
        _ = to;
        return error.NotImplemented;
    }

    /// Remove an edge between two vertices
    pub fn removeEdge(self: *Self, from: usize, to: usize) !void {
        // TODO: Remove edge from both adjacency lists
        _ = self;
        _ = from;
        _ = to;
        return error.NotImplemented;
    }

    /// Check if an edge exists
    pub fn hasEdge(self: *const Self, from: usize, to: usize) bool {
        // TODO: Check if 'to' is in from's adjacency list
        _ = self;
        _ = from;
        _ = to;
        return false;
    }

    /// Get neighbors of a vertex
    pub fn getNeighbors(self: *const Self, vertex: usize) ![]i32 {
        // TODO: Return the adjacency list for vertex
        _ = self;
        _ = vertex;
        return error.NotImplemented;
    }

    /// Get number of vertices
    pub fn vertexCount(self: *const Self) usize {
        return self.num_vertices;
    }

    /// Depth-First Search starting from a vertex
    pub fn dfs(self: *const Self, start: usize, visited: *ArrayList(bool)) !void {
        // TODO: Recursive DFS implementation
        // Mark start as visited, then recursively visit unvisited neighbors
        _ = self;
        _ = start;
        _ = visited;
        return error.NotImplemented;
    }

    /// Breadth-First Search starting from a vertex
    pub fn bfs(self: *const Self, start: usize) !ArrayList(i32) {
        // TODO: BFS implementation using a queue
        // Return list of vertices in BFS order
        _ = self;
        _ = start;
        return error.NotImplemented;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var graph = try Graph.init(allocator, 4);
    defer graph.deinit();

    std.debug.print("Graph Example\n", .{});
    std.debug.print("Adding edges: 0-1, 0-2, 1-3\n", .{});

    try graph.addEdge(0, 1);
    try graph.addEdge(0, 2);
    try graph.addEdge(1, 3);

    std.debug.print("Has edge 0-1: {}\n", .{graph.hasEdge(0, 1)});
    std.debug.print("Has edge 1-2: {}\n", .{graph.hasEdge(1, 2)});
}

