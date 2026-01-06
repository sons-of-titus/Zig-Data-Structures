# Exercise 030: B+ Tree

## Overview

A **B+ Tree** is a variation of B-tree where all data is stored in leaf nodes, and internal nodes only contain keys for navigation. This makes it ideal for database indexing and range queries.

## Operations

- `init(allocator)` - Create a new empty B+ tree
- `deinit()` - Free all nodes
- `insert(key, value)` - Insert key-value pair (O(log n))
- `search(key)` - Search for key, return value (O(log n))
- `rangeQuery(min_key, max_key)` - Get all values in range (O(log n + k))

## Implementation Tasks

1. **Initialize**: Create empty tree
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert key-value, split nodes if full
4. **Search**: Search for key, return value from leaf
5. **RangeQuery**: Use leaf pointers for sequential access
6. **SplitChild**: Split full child, handle leaf vs internal differently
7. **InsertNonFull**: Insert into non-full node

## Key Concepts

- **All data in leaves**: Only leaf nodes store values
- **Internal nodes**: Only contain keys for navigation
- **Leaf pointers**: Leaves linked for sequential access
- **Range queries**: Efficient using leaf pointers
- **Split behavior**: Leaf splits copy key to parent, internal moves key

## Structure

```
        [20, 40]
       /    |    \
   [10,20] [20,30,40] [40,50]
   (leaf)   (leaf)     (leaf)
   ->      ->         ->
```

## Differences from B-Tree

- All data in leaf nodes
- Leaves linked for sequential access
- Internal nodes don't store values
- Better for range queries
- Used in database indexing

## Use Cases

- Database indexing (MySQL, PostgreSQL)
- File systems
- Range queries
- When sequential access is important

## Testing

Run tests with:
```bash
zig build test-030_b_plus_tree
```

