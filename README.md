# Data Structures in Zig

A task-based learning project for implementing common data structures in Zig.

## Structure

This project contains 30 exercises, each focusing on a different data structure:

1. **001_array** - Dynamic Array/Vector
2. **002_linked_list** - Singly Linked List
3. **003_stack** - Stack (LIFO)
4. **004_queue** - Queue (FIFO)
5. **005_binary_search_tree** - Binary Search Tree
6. **006_hash_table** - Hash Table
7. **007_heap** - Heap/Priority Queue
8. **008_graph** - Graph (Adjacency List)
9. **009_trie** - Trie (Prefix Tree)
10. **010_set** - Set
11. **011_map** - Map/Dictionary
12. **012_deque** - Deque (Double-ended Queue)
13. **013_circular_buffer** - Circular Buffer
14. **014_avl_tree** - AVL Tree (Self-balancing BST)
15. **015_red_black_tree** - Red-Black Tree
16. **016_doubly_linked_list** - Doubly Linked List
17. **017_disjoint_set** - Disjoint Set (Union-Find)
18. **018_skip_list** - Skip List
19. **019_bloom_filter** - Bloom Filter
20. **020_segment_tree** - Segment Tree
21. **021_fenwick_tree** - Fenwick Tree (Binary Indexed Tree)
22. **022_splay_tree** - Splay Tree
23. **023_treap** - Treap
24. **024_b_tree** - B-Tree
25. **025_interval_tree** - Interval Tree
26. **026_suffix_array** - Suffix Array
27. **027_rope** - Rope
28. **028_sparse_table** - Sparse Table
29. **029_radix_tree** - Radix Tree (Compact Trie)
30. **030_b_plus_tree** - B+ Tree

## Usage

### Run a specific exercise:
```bash
zig build run-001_array
```

### Test a specific exercise:
```bash
zig build test-001_array
```

### Run all exercises:
```bash
zig build run
```

### Test all exercises:
```bash
zig build test
```

## Learning Approach

Each exercise contains:
- `src/main.zig` - Implementation file with TODO comments for tasks
- `src/tests.zig` - Comprehensive tests to verify your implementation
- `README.md` - Detailed explanation of the data structure and tasks

Start with exercise 001 and work through them sequentially. Each exercise builds on concepts from previous ones.

## Practice Problems

After implementing the data structures, practice with problems in the `problems/` folder:

- **Basic Problems**: Valid Parentheses, Reverse Linked List, Two Sum
- **Tree Problems**: Binary Tree Level Order Traversal
- **Hash Problems**: Group Anagrams
- **Advanced Problems**: LRU Cache

### Running Problems

```bash
# Run a specific problem
zig build run-basic_001_valid_parentheses

# Test a specific problem
zig build test-basic_001_valid_parentheses

# Run all problems
zig build run-problems

# Test all problems
zig build test-problems
```

