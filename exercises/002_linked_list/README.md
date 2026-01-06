# Exercise 002: Linked List

## Overview

A **Singly Linked List** is a linear data structure where each element (node) contains data and a pointer to the next node. Unlike arrays, linked lists don't store elements in contiguous memory.

## Operations

- `init(allocator)` - Create a new empty linked list
- `deinit()` - Free all nodes
- `prepend(data)` - Add item to the front (O(1))
- `append(data)` - Add item to the end (O(n))
- `remove(data)` - Remove first occurrence (O(n))
- `contains(data)` - Check if value exists (O(n))
- `length()` - Get number of nodes (O(n))
- `get(index)` - Get value at index (O(n))
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Create an empty list (head = null)
2. **Deinitialize**: Traverse and free all nodes
3. **Prepend**: Create new node and make it the head
4. **Append**: Traverse to end and add new node
5. **Remove**: Find node and update pointers
6. **Contains**: Traverse and check for value
7. **Length**: Count nodes by traversing
8. **Get**: Traverse to index and return data

## Key Concepts

- **Node structure**: Each node has data and a next pointer
- **Head pointer**: Points to the first node (or null if empty)
- **Memory management**: Allocate nodes individually, free them in deinit
- **Traversal**: Use a loop to move through the list

## Testing

Run tests with:
```bash
zig build test-002_linked_list
```

