# Exercise 018: Skip List

## Overview

A **Skip List** is a probabilistic data structure that allows O(log n) search, insertion, and deletion. It uses multiple levels of linked lists, with higher levels having fewer elements.

## Operations

- `init(allocator)` - Create a new skip list
- `deinit()` - Free all nodes
- `insert(data)` - Insert value (O(log n) expected)
- `search(data)` - Search for value (O(log n) expected)
- `remove(data)` - Remove value (O(log n) expected)
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Create head node with MAX_LEVEL forward pointers
2. **Deinitialize**: Free all nodes
3. **RandomLevel**: Generate random level (50% probability per level)
4. **Search**: Start at highest level, move down when next > data
5. **Insert**: Find insertion point at each level, create node, update pointers
6. **Remove**: Find node, update forward pointers at all levels

## Key Concepts

- **Multiple levels**: Each node can be on multiple levels
- **Probabilistic**: Level determined by random coin flips
- **Sorted**: Maintains sorted order
- **Forward pointers**: Array of pointers for each level
- **Expected O(log n)**: Average case, worst case is O(n)

## Structure

```
Level 3:  head -------------------------> 30
Level 2:  head -------> 10 ------------> 30
Level 1:  head -> 5 -> 10 -> 15 -> 20 -> 30
Level 0:  head -> 5 -> 10 -> 15 -> 20 -> 30
```

## Random Level Generation

Each level has 50% probability:
- Level 0: Always
- Level 1: 50%
- Level 2: 25%
- Level 3: 12.5%
- etc.

## Testing

Run tests with:
```bash
zig build test-018_skip_list
```

