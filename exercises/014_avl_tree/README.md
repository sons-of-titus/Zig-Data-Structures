# Exercise 014: AVL Tree

## Overview

An **AVL Tree** is a self-balancing binary search tree. It maintains a balance factor (difference between left and right subtree heights) of -1, 0, or 1 for every node, ensuring O(log n) operations.

## Operations

- `init(allocator)` - Create a new empty AVL tree
- `deinit()` - Free all nodes
- `insert(data)` - Insert value and rebalance (O(log n))
- `remove(data)` - Remove value and rebalance (O(log n))
- `search(data)` - Search for value (O(log n))

## Implementation Tasks

1. **Initialize**: Create empty tree
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert like BST, then rebalance
4. **Remove**: Remove like BST, then rebalance
5. **GetHeight**: Return node height (0 if null)
6. **GetBalance**: Return balance factor (left - right)
7. **UpdateHeight**: Recalculate node height
8. **RotateRight/Left**: Perform tree rotations
9. **Rebalance**: Check balance and rotate if needed

## Key Concepts

- **Balance Factor**: height(left) - height(right) must be -1, 0, or 1
- **Rotations**: Used to restore balance
  - Left-Left: Right rotation
  - Right-Right: Left rotation
  - Left-Right: Left then Right rotation
  - Right-Left: Right then Left rotation
- **Height tracking**: Each node stores its subtree height

## Rotations

```
Right Rotation:
    y                x
   / \              / \
  x   C    ->      A   y
 / \                  / \
A   B                B   C

Left Rotation:
  x                    y
 / \                  / \
A   y      ->        x   C
   / \              / \
  B   C            A   B
```

## Testing

Run tests with:
```bash
zig build test-014_avl_tree
```

