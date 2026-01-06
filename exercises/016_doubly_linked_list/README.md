# Exercise 016: Doubly Linked List

## Overview

A **Doubly Linked List** is similar to a singly linked list, but each node has pointers to both the next and previous nodes. This allows traversal in both directions and easier deletion.

## Operations

- `init(allocator)` - Create a new empty list
- `deinit()` - Free all nodes
- `prepend(data)` - Add item to front (O(1))
- `append(data)` - Add item to end (O(1))
- `remove(data)` - Remove first occurrence (O(n))
- `removeAt(index)` - Remove at index (O(n))
- `contains(data)` - Check if value exists (O(n))
- `length()` - Get number of nodes (O(n))
- `get(index)` - Get value at index (O(n))
- `reverse()` - Reverse the list in-place (O(n))
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Create empty list (head=null, tail=null)
2. **Deinitialize**: Traverse and free all nodes
3. **Prepend**: Create node, update head and prev pointers
4. **Append**: Create node, update tail and prev pointers
5. **Remove**: Find node, update both next and prev pointers
6. **RemoveAt**: Traverse to index, update pointers
7. **Reverse**: Swap next/prev for all nodes, swap head/tail

## Key Concepts

- **Bidirectional**: Can traverse forward and backward
- **Two pointers**: Each node has next and prev
- **Head and tail**: Track both ends for O(1) append/prepend
- **Easier deletion**: Can update prev pointer directly

## Advantages over Singly Linked List

- Can traverse backward
- Easier to remove nodes (don't need to track previous)
- Can implement efficient reverse

## Testing

Run tests with:
```bash
zig build test-016_doubly_linked_list
```

