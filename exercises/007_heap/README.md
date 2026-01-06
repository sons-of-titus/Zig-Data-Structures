# Exercise 007: Min Heap (Priority Queue)

## Overview

A **Min Heap** is a complete binary tree where the parent is always less than or equal to its children. The minimum element is always at the root. It's commonly used to implement a priority queue.

## Operations

- `init(allocator, capacity)` - Create a new heap
- `deinit()` - Free memory
- `insert(item)` - Add item (O(log n))
- `extractMin()` - Remove and return minimum (O(log n))
- `peek()` - View minimum without removing (O(1))
- `isEmpty()` - Check if empty (O(1))
- `size()` - Get number of items (O(1))

## Implementation Tasks

1. **Initialize**: Allocate array for items
2. **Deinitialize**: Free allocated memory
3. **Insert**: Add at end, bubble up to maintain heap property
4. **ExtractMin**: Remove root, replace with last item, bubble down
5. **BubbleUp**: Compare with parent, swap if needed
6. **BubbleDown**: Compare with children, swap with smaller child
7. **Helper functions**: parent(), leftChild(), rightChild()

## Key Concepts

- **Complete binary tree**: Stored as array, no gaps
- **Heap property**: Parent <= children (min heap)
- **Array representation**: 
  - Parent at index i: children at 2i+1 and 2i+2
  - Child at index i: parent at (i-1)/2
- **Bubble operations**: Maintain heap property after insert/remove

## Array Indexing

- Parent of index i: `(i - 1) / 2`
- Left child of i: `2 * i + 1`
- Right child of i: `2 * i + 2`

## Testing

Run tests with:
```bash
zig build test-007_heap
```

