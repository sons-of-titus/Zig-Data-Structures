# Exercise 004: Queue

## Overview

A **Queue** is a FIFO (First In First Out) data structure. Elements are added to the rear and removed from the front. Think of it like a line of people - first come, first served.

## Operations

- `init(allocator, capacity)` - Create a new queue
- `deinit()` - Free memory
- `enqueue(item)` - Add item to rear (O(1) amortized)
- `dequeue()` - Remove and return front item (O(1))
- `peek()` - View front item without removing (O(1))
- `isEmpty()` - Check if empty (O(1))
- `size()` - Get number of items (O(1))

## Implementation Tasks

1. **Initialize**: Allocate memory, set front=0, rear=0
2. **Deinitialize**: Free allocated memory
3. **Enqueue**: Add item at rear, increment rear and len
4. **Dequeue**: Remove item from front, increment front and decrement len
5. **Peek**: Return item at front index
6. **Resize**: Reallocate and reorganize items when full

## Key Concepts

- **FIFO**: First element added is the first one removed
- **Front**: Where items are removed (dequeue)
- **Rear**: Where items are added (enqueue)
- **Circular buffer**: Can wrap around when rear reaches capacity

## Common Use Cases

- Task scheduling
- Breadth-first search
- Print queue
- Message queues

## Testing

Run tests with:
```bash
zig build test-004_queue
```

