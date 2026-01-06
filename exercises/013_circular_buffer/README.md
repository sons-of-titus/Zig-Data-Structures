# Exercise 013: Circular Buffer

## Overview

A **Circular Buffer** (Ring Buffer) is a fixed-size buffer that overwrites the oldest data when full. It's useful for streaming data and when you only need to keep the most recent items.

## Operations

- `init(allocator, capacity)` - Create a new circular buffer
- `deinit()` - Free memory
- `write(item)` - Add item (overwrites if full) (O(1))
- `read()` - Read and remove oldest item (O(1))
- `peek()` - View oldest item without removing (O(1))
- `isEmpty()` - Check if empty (O(1))
- `isFull()` - Check if full (O(1))
- `size()` - Get number of items (O(1))
- `clear()` - Clear the buffer (O(1))

## Implementation Tasks

1. **Initialize**: Allocate fixed-size array
2. **Deinitialize**: Free allocated memory
3. **Write**: Add at tail, wrap around, overwrite if full
4. **Read**: Read from head, increment head with wrap-around
5. **Peek**: Return head item without removing
6. **Wrap-around**: Use modulo for head/tail indices

## Key Concepts

- **Fixed size**: Capacity doesn't change
- **Circular**: Head and tail wrap around using modulo
- **Overwrite**: When full, new writes overwrite oldest data
- **FIFO**: First written is first read

## Testing

Run tests with:
```bash
zig build test-013_circular_buffer
```

