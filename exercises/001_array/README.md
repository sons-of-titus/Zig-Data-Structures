# Exercise 001: Dynamic Array

## Overview

A **Dynamic Array** (also called a Vector) is a data structure that can grow and shrink dynamically. Unlike fixed-size arrays, dynamic arrays automatically resize when they run out of capacity.

## Operations

- `init(allocator, capacity)` - Create a new dynamic array with initial capacity
- `deinit()` - Free all memory
- `append(item)` - Add an item to the end (O(1) amortized)
- `get(index)` - Get item at index (O(1))
- `set(index, item)` - Set item at index (O(1))
- `pop()` - Remove and return last item (O(1))
- `length()` - Get current length (O(1))
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Allocate memory for the array
2. **Deinitialize**: Free allocated memory
3. **Append**: Add items, resize when capacity is full
4. **Get/Set**: Access items by index with bounds checking
5. **Pop**: Remove last item
6. **Resize**: Reallocate memory when needed (typically double the capacity)

## Key Concepts

- **Amortized O(1) append**: When resizing, we double capacity, so resizing happens infrequently
- **Memory management**: Use Zig's allocator pattern for memory allocation
- **Bounds checking**: Always validate indices before access

## Testing

Run tests with:
```bash
zig build test-001_array
```

