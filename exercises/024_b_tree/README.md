# Exercise 024: B-Tree

## Overview

A **B-Tree** is a self-balancing tree data structure that maintains sorted data and allows searches, sequential access, insertions, and deletions in O(log n) time. It's optimized for systems that read and write large blocks of data, making it ideal for databases and file systems.

## Operations

- `init(allocator)` - Create a new empty B-tree
- `deinit()` - Free all nodes
- `search(key)` - Search for key (O(log n))
- `insert(key)` - Insert key (O(log n))
- `remove(key)` - Remove key (O(log n))

## Implementation Tasks

1. **Initialize**: Create empty tree
2. **Deinitialize**: Recursively free all nodes
3. **Search**: Search starting from root
4. **Insert**: Insert key, split nodes if full
5. **SplitChild**: Split a full child node
6. **InsertNonFull**: Insert into non-full node
7. **Remove**: Remove key, handle underflow

## Key Concepts

- **Order (t)**: Minimum degree. Node has at most 2t-1 keys, at least t-1 keys (except root)
- **All leaves at same level**: Maintains balance
- **Node structure**: Keys and child pointers
- **Split operation**: When node is full (2t-1 keys), split into two nodes
- **Merge operation**: When node has too few keys, merge with sibling

## Properties

1. Every node has at most 2t-1 keys
2. Every node (except root) has at least t-1 keys
3. Root has at least 1 key (if not empty)
4. All leaves are at the same level
5. Keys in each node are sorted

## Use Cases

- Database indexing
- File systems
- Large-scale data storage
- When disk I/O is a concern

## Testing

Run tests with:
```bash
zig build test-024_b_tree
```

