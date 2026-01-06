# Exercise 019: Bloom Filter

## Overview

A **Bloom Filter** is a probabilistic data structure that tests whether an element is a member of a set. It can have false positives but never false negatives.

## Operations

- `init(allocator, size, num_hashes)` - Create bloom filter
- `deinit()` - Free memory
- `add(item)` - Add item to filter (O(k) where k is num_hashes)
- `mightContain(item)` - Check if item might be present (O(k))
  - Returns false: item is definitely NOT present (no false negatives)
  - Returns true: item MIGHT be present (may have false positives)

## Implementation Tasks

1. **Initialize**: Allocate bit array, initialize to 0
2. **Deinitialize**: Free bit array
3. **Hash functions**: Implement djb2 and sdbm
4. **GetHash**: Combine hashes for multiple hash functions
5. **SetBit/GetBit**: Manipulate individual bits
6. **Add**: Compute k hashes, set corresponding bits
7. **MightContain**: Compute k hashes, check if all bits are set

## Key Concepts

- **No false negatives**: If mightContain returns false, item is definitely not present
- **False positives possible**: If mightContain returns true, item might not actually be present
- **Space efficient**: Uses bit array instead of storing actual items
- **Multiple hash functions**: Reduces false positive rate

## Hash Functions

- **djb2**: `hash = 5381; for each char: hash = hash * 33 + char`
- **sdbm**: `hash = 0; for each char: hash = char + (hash << 6) + (hash << 16) - hash`
- **Combined**: `hash_i = (hash1 + i * hash2) % size`

## Use Cases

- Spell checkers
- Network routers
- Database systems
- Cache filtering
- Distributed systems

## Testing

Run tests with:
```bash
zig build test-019_bloom_filter
```

