# Exercise 022: Splay Tree

## Overview

A **Splay Tree** is a self-adjusting binary search tree. After every access (search, insert, delete), the accessed node is moved to the root through rotations. This provides amortized O(log n) performance.

## Operations

- `init(allocator)` - Create a new empty splay tree
- `deinit()` - Free all nodes
- `insert(data)` - Insert value and splay to root (O(log n) amortized)
- `search(data)` - Search value and splay to root (O(log n) amortized)
- `remove(data)` - Remove value (O(log n) amortized)

## Implementation Tasks

1. **Initialize**: Create empty tree
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert like BST, then splay new node to root
4. **Search**: Search like BST, splay found node (or last accessed) to root
5. **Remove**: Search and splay to root, then remove
6. **Splay**: Move node to root using rotations
7. **Rotations**: Left and right rotations with parent pointer updates

## Key Concepts

- **Splaying**: Move accessed node to root
- **Amortized O(log n)**: Average case, worst case is O(n)
- **Parent pointers**: Needed for splaying operations
- **Rotation cases**:
  - Zig: Node is child of root
  - Zig-Zig: Node and parent are both left/right children
  - Zig-Zag: Node and parent are opposite children

## Splaying Cases

```
Zig (right rotation):
    y                x
   / \              / \
  x   C    ->      A   y
 / \                  / \
A   B                B   C

Zig-Zig:
      z              x
     /              / \
    y      ->      A   y
   / \                / \
  x   C              B   z
 / \                    / \
A   B                  C   D
```

## Advantages

- Simple implementation
- Good cache locality (recently accessed nodes at root)
- No extra storage needed (unlike AVL/RBT)

## Testing

Run tests with:
```bash
zig build test-022_splay_tree
```

