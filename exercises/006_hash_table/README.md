# Exercise 006: Hash Table

## Overview

A **Hash Table** is a data structure that maps keys to values using a hash function. It provides average O(1) time complexity for insert, search, and delete operations.

## Operations

- `init(allocator)` - Create a new hash table
- `deinit()` - Free all entries
- `put(key, value)` - Insert or update (O(1) average)
- `get(key)` - Get value for key (O(1) average)
- `remove(key)` - Remove key-value pair (O(1) average)
- `contains(key)` - Check if key exists (O(1) average)
- `size()` - Get number of entries (O(1))

## Implementation Tasks

1. **Initialize**: Allocate bucket array, initialize to null
2. **Deinitialize**: Free all entries, then free buckets
3. **Hash function**: Implement djb2 algorithm
4. **Put**: Hash key, find bucket, insert/update in chain
5. **Get**: Hash key, search chain for matching key
6. **Remove**: Hash key, remove from chain
7. **Resize**: Double capacity when load factor exceeded, rehash all

## Key Concepts

- **Hash function**: Maps keys to bucket indices
- **Collision handling**: Use chaining (linked list per bucket)
- **Load factor**: Ratio of entries to capacity (resize when > 0.75)
- **Rehashing**: When resizing, all entries must be rehashed

## Hash Function (djb2)

```zig
hash = 5381
for each char in key:
    hash = hash * 33 + char
return hash % capacity
```

## Testing

Run tests with:
```bash
zig build test-006_hash_table
```

