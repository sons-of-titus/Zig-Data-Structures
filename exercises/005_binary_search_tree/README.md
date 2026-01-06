# Exercise 005: Binary Search Tree

## Overview

A **Binary Search Tree (BST)** is a binary tree where for each node:
- All values in the left subtree are less than the node's value
- All values in the right subtree are greater than the node's value

## Operations

- `init(allocator)` - Create a new empty BST
- `deinit()` - Free all nodes
- `insert(data)` - Insert a value (O(log n) average, O(n) worst)
- `search(data)` - Search for a value (O(log n) average, O(n) worst)
- `findMin()` - Find minimum value (O(log n))
- `findMax()` - Find maximum value (O(log n))
- `remove(data)` - Remove a value (O(log n) average, O(n) worst)
- `isEmpty()` - Check if empty (O(1))

## Implementation Tasks

1. **Initialize**: Create empty tree (root = null)
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Find correct position and create new node
4. **Search**: Traverse tree following BST property
5. **FindMin/Max**: Traverse to leftmost/rightmost node
6. **Remove**: Handle three cases:
   - No children: Simply remove
   - One child: Replace with child
   - Two children: Replace with inorder successor

## Key Concepts

- **BST Property**: Left < Node < Right
- **Recursion**: Natural fit for tree operations
- **Inorder traversal**: Visits nodes in sorted order
- **Balanced vs Unbalanced**: Unbalanced trees degrade to O(n)

## Testing

Run tests with:
```bash
zig build test-005_binary_search_tree
```

