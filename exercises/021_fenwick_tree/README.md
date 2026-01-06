# Exercise 021: Fenwick Tree (Binary Indexed Tree)

## Overview

A **Fenwick Tree** (also called Binary Indexed Tree) is a data structure that supports efficient prefix sum queries and point updates. It's simpler than segment trees but only supports prefix queries.

## Operations

- `init(allocator, arr)` - Build Fenwick tree from array (O(n log n))
- `deinit()` - Free memory
- `update(index, delta)` - Update value at index (O(log n))
- `query(index)` - Query prefix sum from 1 to index (O(log n))
- `rangeQuery(l, r)` - Query range sum from l to r (O(log n))

## Implementation Tasks

1. **Initialize**: Allocate tree array (size n+1, 1-indexed), build tree
2. **Deinitialize**: Free tree array
3. **LSB**: Get least significant bit (i & -i)
4. **Parent/Next**: Navigate tree using LSB
5. **Update**: Add delta to index and propagate to parent nodes
6. **Query**: Sum values from index down to 1
7. **RangeQuery**: Query(r) - Query(l-1)

## Key Concepts

- **1-indexed**: Tree array is 1-indexed (index 0 unused)
- **LSB trick**: Uses least significant bit for navigation
- **Parent**: i - lsb(i) (move to parent)
- **Next**: i + lsb(i) (move to next node to update)
- **Prefix sums**: Efficiently computes prefix sums

## Tree Structure

Each node at index i stores sum of range [i - lsb(i) + 1, i]

```
Index:  1   2   3   4   5   6   7   8
Range: [1] [1-2] [3] [1-4] [5] [5-6] [7] [1-8]
```

## LSB Calculation

- `lsb(i) = i & (-i)` (two's complement)
- Example: lsb(6) = 6 & (-6) = 6 & 0xFFFFFFFA = 2

## Advantages

- Simpler than segment tree
- Less memory (n+1 vs 4n)
- Faster in practice
- Easy to implement

## Use Cases

- Prefix sum queries
- Range sum queries
- Inversion count
- Competitive programming

## Testing

Run tests with:
```bash
zig build test-021_fenwick_tree
```

