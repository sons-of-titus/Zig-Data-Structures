# Exercise 029: Radix Tree (Compact Trie)

## Overview

A **Radix Tree** (also called Compact Trie or Patricia Tree) is a space-optimized version of a trie. Unlike a regular trie, nodes with a single child are merged with their parent, making it more memory-efficient.

## Operations

- `init(allocator)` - Create a new empty radix tree
- `deinit()` - Free all nodes
- `insert(word)` - Insert a word (O(m) where m is word length)
- `search(word)` - Search for complete word (O(m))
- `startsWith(prefix)` - Check if prefix exists (O(m))
- `remove(word)` - Remove a word (O(m))

## Implementation Tasks

1. **Initialize**: Create empty tree
2. **Deinitialize**: Recursively free all nodes
3. **Insert**: Insert word, merge nodes when possible
4. **Search**: Traverse tree following word characters
5. **StartsWith**: Check if prefix path exists
6. **Remove**: Remove word, merge nodes if possible
7. **LongestCommonPrefix**: Find common prefix between strings

## Key Concepts

- **Compact**: Nodes with single child are merged
- **Prefix storage**: Each node stores a prefix string
- **Memory efficient**: Uses less memory than regular trie
- **Node merging**: Automatically merges single-child nodes

## Structure Comparison

Regular Trie:
```
    t
   / \
  e   o
 /     \
s       m
t
```

Radix Tree (merged):
```
    te
   /  \
 st    am
```

## Advantages

- More memory efficient than regular trie
- Faster lookups (fewer nodes to traverse)
- Still maintains prefix matching capability

## Use Cases

- IP routing tables
- String matching
- Autocomplete
- When memory is a concern

## Testing

Run tests with:
```bash
zig build test-029_radix_tree
```

