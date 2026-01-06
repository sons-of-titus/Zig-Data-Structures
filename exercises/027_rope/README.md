# Exercise 027: Rope

## Overview

A **Rope** is a data structure for efficiently storing and manipulating large strings. It's a binary tree where leaf nodes contain string fragments, making concatenation and substring operations efficient.

## Operations

- `init(allocator, text)` - Create rope from string (O(n))
- `deinit()` - Free all nodes
- `concat(other)` - Concatenate two ropes (O(1))
- `charAt(index)` - Get character at index (O(log n))
- `substring(start, end)` - Extract substring (O(log n))
- `toString(allocator)` - Convert to string (O(n))
- `length()` - Get total length (O(1))

## Implementation Tasks

1. **Initialize**: Create leaf node with text
2. **Deinitialize**: Recursively free all nodes
3. **Concat**: Create internal node with two ropes as children
4. **CharAt**: Traverse tree using weight to find character
5. **Substring**: Use split operations to extract substring
6. **Split**: Split rope at index
7. **ToString**: In-order traversal to collect characters

## Key Concepts

- **Binary tree**: Internal nodes have children, leaf nodes have data
- **Weight**: Length of left subtree (used for navigation)
- **Efficient concatenation**: O(1) by creating new root
- **Balanced tree**: Keeps operations efficient

## Structure

```
        (weight=5)
       /         \
  (weight=3)   (weight=2)
   /    \        /    \
"Hel"  "lo"   "Wo"   "rld"
```

## Advantages

- Fast concatenation (O(1))
- Efficient substring extraction
- Good for large strings
- Memory efficient (shares substrings)

## Use Cases

- Text editors
- Large string manipulation
- Document processing
- When frequent concatenation is needed

## Testing

Run tests with:
```bash
zig build test-027_rope
```

