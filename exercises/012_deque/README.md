# Exercise 012: Deque (Double-ended Queue)

## Overview

A **Deque** (double-ended queue) allows insertion and removal from both ends. It combines the functionality of a stack and a queue.

## Operations

- `init(allocator, capacity)` - Create a new deque
- `deinit()` - Free memory
- `pushFront(item)` - Add to front (O(1) amortized)
- `pushBack(item)` - Add to rear (O(1) amortized)
- `popFront()` - Remove from front (O(1))
- `popBack()` - Remove from rear (O(1))
- `peekFront()` - View front item (O(1))
- `peekBack()` - View rear item (O(1))
- `isEmpty()` - Check if empty (O(1))
- `size()` - Get number of items (O(1))

## Implementation Tasks

1. **Initialize**: Allocate array, set front=0, rear=0
2. **Deinitialize**: Free allocated memory
3. **PushFront**: Decrement front (with wrap-around), add item
4. **PushBack**: Increment rear (with wrap-around), add item
5. **PopFront**: Get item at front, increment front
6. **PopBack**: Get item at rear, decrement rear
7. **Circular buffer**: Handle wrap-around for front/rear indices
8. **Resize**: Reallocate and reorganize when full

## Key Concepts

- **Double-ended**: Operations on both ends
- **Circular buffer**: Front and rear wrap around
- **Flexible**: Can be used as stack or queue

## Testing

Run tests with:
```bash
zig build test-012_deque
```

