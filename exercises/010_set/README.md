# Exercise 010: Set

## Overview

A **Set** is a collection of unique elements. This implementation uses a hash table to provide average O(1) operations.

## Operations

- `init(allocator)` - Create a new set
- `deinit()` - Free all entries
- `add(value)` - Add value (O(1) average)
- `remove(value)` - Remove value (O(1) average)
- `contains(value)` - Check if value exists (O(1) average)
- `size()` - Get number of elements (O(1))
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Allocate buckets array
2. **Deinitialize**: Free all entries
3. **Add**: Hash value, check if exists, add if not
4. **Remove**: Hash value, find and remove from bucket
5. **Contains**: Hash value, search in bucket
6. **Hash function**: Simple hash for i32 values
7. **Resize**: Double capacity when load factor exceeded

## Key Concepts

- **Uniqueness**: No duplicate values allowed
- **Hash table**: Underlying storage for O(1) operations
- **Chaining**: Handle collisions with linked lists
- **Load factor**: Resize when too many elements

## Testing

Run tests with:
```bash
zig build test-010_set
```

