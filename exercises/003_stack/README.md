# Exercise 003: Stack

## Overview

A **Stack** is a LIFO (Last In First Out) data structure. Elements are added and removed from the same end (the "top"). Think of it like a stack of plates - you add and remove from the top.

## Operations

- `init(allocator, capacity)` - Create a new stack
- `deinit()` - Free memory
- `push(item)` - Add item to top (O(1) amortized)
- `pop()` - Remove and return top item (O(1))
- `peek()` - View top item without removing (O(1))
- `isEmpty()` - Check if empty (O(1))
- `size()` - Get number of items (O(1))

## Implementation Tasks

1. **Initialize**: Allocate memory for items
2. **Deinitialize**: Free allocated memory
3. **Push**: Add item to the end of the array
4. **Pop**: Remove and return the last item
5. **Peek**: Return the last item without removing
6. **Resize**: Double capacity when full

## Key Concepts

- **LIFO**: Last element added is the first one removed
- **Top**:** The end of the array where we push/pop
- **Underlying storage**: Use a dynamic array to store items

## Common Use Cases

- Expression evaluation
- Function call stack
- Undo/redo operations
- Backtracking algorithms

## Testing

Run tests with:
```bash
zig build test-003_stack
```

