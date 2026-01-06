# Exercise 023: Treap

## Overview

A **Treap** (Tree + Heap) is a randomized binary search tree. Each node has a key (BST property) and a random priority (heap property). It provides expected O(log n) operations.

## Operations

- `init(allocator)` - Create a new empty treap
- `deinit()` - Free all nodes
- `insert(key)` - Insert key with random priority (O(log n) expected)
- `remove(key)` - Remove key (O(log n) expected)
- `search(key)` - Search for key (O(log n) expected)
- `split(key)` - Split treap into two treaps
- `merge(left, right)` - Merge two treaps

## Implementation Tasks

1. **Initialize**: Create empty tree with RNG
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert like BST, then rotate up to maintain heap property
4. **Remove**: Rotate node down to leaf, then remove
5. **Search**: Search like BST (ignore priority)
6. **Rotations**: Left and right rotations
7. **Split/Merge**: Advanced operations for range queries

## Key Concepts

- **BST property**: Left < Node < Right (by key)
- **Heap property**: Parent priority > Children priorities
- **Random priority**: Each node gets random priority on insertion
- **Rotations**: Used to maintain heap property after insert/delete
- **Expected O(log n)**: Average case, worst case is O(n)

## Structure

```
        (20, 5)
       /       \
   (10, 3)   (30, 4)
   /    \
(5, 1) (15, 2)
```

Format: (key, priority)

## Advantages

- Simple implementation
- Expected O(log n) operations
- Self-balancing through randomization
- Supports split/merge operations

## Use Cases

- Randomized BST
- Range queries (with split/merge)
- Competitive programming
- When you need both BST and heap properties

## Testing

Run tests with:
```bash
zig build test-023_treap
```

