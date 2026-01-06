# Exercise 015: Red-Black Tree

## Overview

A **Red-Black Tree** is a self-balancing binary search tree. Each node has a color (red or black) and the tree maintains properties that ensure it remains approximately balanced, providing O(log n) operations.

## Properties

1. Every node is either red or black
2. Root is always black
3. Red nodes cannot have red children
4. Every path from a node to its descendant leaves has the same number of black nodes
5. Nil (sentinel) nodes are black

## Operations

- `init(allocator)` - Create a new empty Red-Black tree
- `deinit()` - Free all nodes
- `insert(data)` - Insert value and fix violations (O(log n))
- `remove(data)` - Remove value and fix violations (O(log n))
- `search(data)` - Search for value (O(log n))

## Implementation Tasks

1. **Initialize**: Create nil sentinel node, set root = nil
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert like BST, color red, fix violations
4. **Remove**: Remove like BST, fix violations
5. **RotateLeft/Right**: Perform rotations, update parent pointers
6. **FixInsert**: Fix violations after insertion
7. **FixDelete**: Fix violations after deletion

## Key Concepts

- **Color property**: Red/Black coloring maintains balance
- **Sentinel node**: Nil node simplifies edge cases
- **Parent pointers**: Needed for rotations and fixing
- **Violations**: Red parent with red child, or black height imbalance

## Rotation Cases

Similar to AVL tree rotations, but also need to:
- Update parent pointers
- Maintain color properties
- Handle nil sentinel nodes

## Testing

Run tests with:
```bash
zig build test-015_red_black_tree
```

