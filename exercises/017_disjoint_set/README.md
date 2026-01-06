# Exercise 017: Disjoint Set (Union-Find)

## Overview

A **Disjoint Set** (also called Union-Find) is a data structure that tracks a collection of disjoint sets. It supports two main operations: finding which set an element belongs to, and uniting two sets.

## Operations

- `init(allocator, n)` - Create n disjoint sets (O(n))
- `deinit()` - Free memory
- `find(x)` - Find root of set containing x (O(α(n)) amortized)
- `unionSets(x, y)` - Union sets containing x and y (O(α(n)) amortized)
- `connected(x, y)` - Check if x and y are in same set (O(α(n)) amortized)
- `countSets()` - Count number of disjoint sets (O(n))
- `size()` - Get number of elements (O(1))

## Implementation Tasks

1. **Initialize**: Create parent and rank arrays, each element is its own parent
2. **Deinitialize**: Free arrays
3. **Find**: Recursively find root with path compression
4. **Union**: Find roots, attach smaller rank tree under larger
5. **Connected**: Check if two elements have same root
6. **CountSets**: Count distinct roots

## Key Concepts

- **Path Compression**: During find, make all nodes point directly to root
- **Union by Rank**: Always attach smaller tree under larger tree
- **Amortized O(α(n))**: α is inverse Ackermann function (effectively constant)
- **Parent array**: parent[i] stores parent of element i
- **Rank array**: rank[i] stores approximate height of tree rooted at i

## Optimizations

- **Path Compression**: Flattens tree during find
- **Union by Rank**: Keeps trees balanced

## Common Use Cases

- Kruskal's algorithm for MST
- Connected components in graphs
- Image processing
- Network connectivity

## Testing

Run tests with:
```bash
zig build test-017_disjoint_set
```

