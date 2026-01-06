# Exercise 025: Interval Tree

## Overview

An **Interval Tree** is a data structure for storing intervals and efficiently finding all intervals that overlap with a given point or interval. It's an extension of a BST where each node stores an interval.

## Operations

- `init(allocator)` - Create a new empty interval tree
- `deinit()` - Free all nodes
- `insert(interval)` - Insert an interval (O(log n))
- `searchOverlap(interval)` - Find all overlapping intervals (O(log n + k) where k is results)
- `searchPoint(point)` - Check if point is in any interval (O(log n))
- `overlaps(interval1, interval2)` - Check if two intervals overlap

## Implementation Tasks

1. **Initialize**: Create empty tree
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert interval using low as key, update max values
4. **SearchOverlap**: Find all intervals overlapping with query
5. **SearchPoint**: Check if point is in any interval
6. **UpdateMax**: Update max value in subtree
7. **Overlaps**: Check if two intervals overlap

## Key Concepts

- **BST property**: Ordered by interval.low
- **Max value**: Each node stores max high value in its subtree
- **Overlap condition**: Two intervals [a,b] and [c,d] overlap if a <= d && c <= b
- **Efficient search**: Use max value to prune subtrees

## Structure

```
        [15,20] (max=40)
       /         \
  [10,30]      [30,40]
  (max=30)    (max=40)
```

## Use Cases

- Scheduling algorithms
- Computational geometry
- Range queries
- Window management
- Event scheduling

## Testing

Run tests with:
```bash
zig build test-025_interval_tree
```

