const std = @import("std");
const Allocator = std.mem.Allocator;
const AutoHashMap = std.AutoHashMap;

// Problem: LRU Cache
// Use Hash Map + Doubly Linked List

pub const LRUNode = struct {
    key: i32,
    value: i32,
    prev: ?*LRUNode,
    next: ?*LRUNode,
};

pub const LRUCache = struct {
    capacity: usize,
    size: usize,
    head: ?*LRUNode, // Most recent
    tail: ?*LRUNode, // Least recent
    map: AutoHashMap(i32, *LRUNode),
    allocator: Allocator,

    const Self = @This();

    pub fn init(allocator: Allocator, capacity: usize) Self {
        // TODO: Initialize LRU cache
        return Self{
            .capacity = capacity,
            .size = 0,
            .head = null,
            .tail = null,
            .map = AutoHashMap(i32, *LRUNode).init(allocator),
            .allocator = allocator,
        };
    }

    pub fn deinit(self: *Self) void {
        // TODO: Free all nodes and hash map
        self.map.deinit();
        // Free nodes if needed
    }

    pub fn get(self: *Self, key: i32) i32 {
        // TODO: Get value, move node to head
        // Return -1 if not found
        _ = self;
        _ = key;
        return -1;
    }

    pub fn put(self: *Self, key: i32, value: i32) !void {
        // TODO: Put key-value, move to head, evict if needed
        _ = self;
        _ = key;
        _ = value;
        return error.NotImplemented;
    }

    fn moveToHead(self: *Self, node: *LRUNode) void {
        // TODO: Move node to head of list
        _ = self;
        _ = node;
    }

    fn removeNode(self: *Self, node: *LRUNode) void {
        // TODO: Remove node from list
        _ = self;
        _ = node;
    }

    fn evictTail(self: *Self) void {
        // TODO: Remove tail node (least recently used)
        _ = self;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var cache = LRUCache.init(allocator, 2);
    defer cache.deinit();

    std.debug.print("LRU Cache Example\n", .{});
    try cache.put(1, 1);
    try cache.put(2, 2);
    std.debug.print("get(1) = {}\n", .{cache.get(1)});
    try cache.put(3, 3);
    std.debug.print("get(2) = {}\n", .{cache.get(2)});
    try cache.put(4, 4);
    std.debug.print("get(1) = {}\n", .{cache.get(1)});
    std.debug.print("get(3) = {}\n", .{cache.get(3)});
    std.debug.print("get(4) = {}\n", .{cache.get(4)});
}

