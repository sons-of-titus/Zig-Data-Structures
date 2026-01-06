# Exercise 011: Map/Dictionary

## Overview

A **Map** (also called Dictionary) stores key-value pairs. This implementation uses a hash table for efficient lookups.

## Operations

- `init(allocator)` - Create a new map
- `deinit()` - Free all entries
- `put(key, value)` - Insert or update (O(1) average)
- `get(key)` - Get value for key (O(1) average)
- `remove(key)` - Remove key-value pair (O(1) average)
- `contains(key)` - Check if key exists (O(1) average)
- `size()` - Get number of entries (O(1))
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Allocate buckets array
2. **Deinitialize**: Free all entries (including key strings)
3. **Put**: Hash key, allocate/copy key string, insert/update
4. **Get**: Hash key, search for matching key
5. **Remove**: Hash key, remove entry, free key string
6. **Hash function**: Use djb2 algorithm
7. **Resize**: Double capacity, rehash all entries

## Key Concepts

- **Key-Value pairs**: Each entry stores both key and value
- **String keys**: Need to allocate and copy key strings
- **Memory management**: Free key strings when removing entries
- **Hash table**: Underlying storage for O(1) operations

## Testing

Run tests with:
```bash
zig build test-011_map
```

