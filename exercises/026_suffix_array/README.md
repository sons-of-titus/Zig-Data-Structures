# Exercise 026: Suffix Array

## Overview

A **Suffix Array** is a sorted array of all suffixes of a string. It's an efficient data structure for string matching and substring operations, providing O(m log n) search time where m is pattern length and n is text length.

## Operations

- `init(allocator, text)` - Build suffix array from text (O(n log n))
- `deinit()` - Free memory
- `search(pattern)` - Find range of matching suffixes (O(m log n))
- `contains(pattern)` - Check if pattern exists (O(m log n))
- `countOccurrences(pattern)` - Count pattern occurrences (O(m log n))

## Implementation Tasks

1. **Initialize**: Create array of suffix indices, sort by suffix
2. **Deinitialize**: Free suffix array
3. **CompareSuffixes**: Compare two suffixes lexicographically
4. **Search**: Binary search for pattern in suffix array
5. **Contains**: Check if pattern exists
6. **CountOccurrences**: Count number of occurrences

## Key Concepts

- **Suffix**: Substring starting at position i to end of string
- **Sorted order**: Suffixes sorted lexicographically
- **Binary search**: Efficient pattern matching
- **Range query**: Find all occurrences in sorted order

## Example

Text: "banana"
Suffixes:
- banana (index 0)
- anana (index 1)
- nana (index 2)
- ana (index 3)
- na (index 4)
- a (index 5)

Sorted: [5, 3, 1, 0, 4, 2] (indices of sorted suffixes)

## Use Cases

- String matching
- Longest common substring
- Longest repeated substring
- Bioinformatics
- Text compression

## Testing

Run tests with:
```bash
zig build test-026_suffix_array
```

