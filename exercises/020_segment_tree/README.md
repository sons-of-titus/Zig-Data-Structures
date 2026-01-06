# Exercise 020: Segment Tree

## Overview

A **Segment Tree** is a data structure that allows efficient range queries and point updates. It's particularly useful for range sum, range minimum, or range maximum queries.

## Operations

- `init(allocator, arr)` - Build segment tree from array (O(n))
- `deinit()` - Free memory
- `query(l, r)` - Query sum in range [l, r] (O(log n))
- `update(index, value)` - Update value at index (O(log n))

## Implementation Tasks

1. **Initialize**: Allocate tree array (size 4*n), build tree
2. **Deinitialize**: Free tree array
3. **Build**: Recursively build tree (leaf nodes = array values)
4. **Query**: Recursive query helper to find range sum
5. **Update**: Recursive update helper to update value and propagate

## Key Concepts

- **Array representation**: Tree stored as array (like heap)
- **Complete binary tree**: Each node represents a range
- **Leaf nodes**: Represent single elements
- **Internal nodes**: Represent sum of their children
- **Range queries**: Break query into overlapping segments

## Tree Structure

```
        [0-5] (36)
       /        \
   [0-2] (9)   [3-5] (27)
   /    \      /    \
[0-1] [2] [3-4] [5]
/  \
[0] [1]
```

## Array Indexing

- Parent of node i: `(i - 1) / 2`
- Left child of i: `2 * i + 1`
- Right child of i: `2 * i + 2`

## Use Cases

- Range sum queries
- Range minimum/maximum queries
- Range updates
- Competitive programming

## Testing

Run tests with:
```bash
zig build test-020_segment_tree
```

