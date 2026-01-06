# Exercise 028: Sparse Table

## Overview

A **Sparse Table** is a data structure that allows efficient range minimum/maximum queries (RMQ) on static arrays. It preprocesses the array in O(n log n) time and answers queries in O(1) time.

## Operations

- `init(allocator, arr)` - Build sparse table (O(n log n))
- `deinit()` - Free memory
- `queryMin(l, r)` - Query minimum in range [l, r] (O(1))
- `queryMax(l, r)` - Query maximum in range [l, r] (O(1))

## Implementation Tasks

1. **Initialize**: Build sparse table using dynamic programming
2. **Deinitialize**: Free table rows and table
3. **QueryMin**: Use overlapping ranges to find minimum
4. **QueryMax**: Use overlapping ranges to find maximum
5. **Log2Floor**: Calculate floor of log2

## Key Concepts

- **Preprocessing**: Build table[i][j] = min/max in range [j, j+2^i)
- **Overlapping ranges**: Query uses two overlapping ranges
- **Static array**: Array doesn't change after construction
- **O(1) queries**: After O(n log n) preprocessing

## Table Structure

For array [7, 2, 3, 0, 5, 10, 3, 12]:
- table[0] = [7, 2, 3, 0, 5, 10, 3, 12] (length 1)
- table[1] = [2, 2, 0, 0, 5, 3, 3] (length 2)
- table[2] = [0, 0, 0, 0, 3] (length 4)
- table[3] = [0, 0] (length 8)

## Query Example

Query min[1, 5]:
- k = floor(log2(5-1+1)) = 2
- min(table[2][1], table[2][5-4+1]) = min(0, 3) = 0

## Use Cases

- Range minimum/maximum queries
- Static array queries
- Competitive programming
- When array doesn't change

## Limitations

- Array must be static (no updates)
- Only supports idempotent operations (min, max, gcd)

## Testing

Run tests with:
```bash
zig build test-028_sparse_table
```

