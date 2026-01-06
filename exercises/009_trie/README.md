# Exercise 009: Trie (Prefix Tree)

## Overview

A **Trie** (prefix tree) is a tree-like data structure for storing strings. It's efficient for prefix matching and autocomplete functionality.

## Operations

- `init(allocator)` - Create a new trie
- `deinit()` - Free all nodes
- `insert(word)` - Insert a word (O(m) where m is word length)
- `search(word)` - Search for complete word (O(m))
- `startsWith(prefix)` - Check if prefix exists (O(m))

## Implementation Tasks

1. **Initialize**: Create root node
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Traverse/create nodes for each character, mark end
4. **Search**: Traverse and check if word exists and is marked as end
5. **StartsWith**: Traverse and check if prefix path exists
6. **CharToIndex**: Convert 'a'-'z' to 0-25

## Key Concepts

- **Node structure**: 26 children (one per letter), is_end flag
- **Character mapping**: 'a' -> 0, 'b' -> 1, ..., 'z' -> 25
- **Prefix sharing**: Words with common prefixes share nodes
- **End marker**: is_end indicates complete word

## Example Structure

```
        root
       /    \
      c      d
     /        \
    a          o
   / \          \
  t   r          g
```

Words: "cat", "car", "dog"

## Testing

Run tests with:
```bash
zig build test-009_trie
```

