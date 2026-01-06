# Problem 001: LRU Cache

## Difficulty: Medium

## Problem Statement

Design a data structure that follows the constraints of a Least Recently Used (LRU) cache.

Implement the `LRUCache` class:
- `LRUCache(capacity)` Initialize the LRU cache with positive size `capacity`.
- `get(key)` Return the value of the `key` if the key exists, otherwise return -1.
- `put(key, value)` Update the value of the `key` if the `key` exists. Otherwise, add the `key-value` pair to the cache. If the number of keys exceeds the `capacity` from this operation, evict the least recently used key.

## Examples

```
Input
["LRUCache", "put", "put", "get", "put", "get", "put", "get", "get", "get"]
[[2], [1, 1], [2, 2], [1], [3, 3], [2], [4, 4], [1], [3], [4]]
Output
[null, null, null, 1, null, -1, null, -1, 3, 4]

Explanation
LRUCache lRUCache = new LRUCache(2);
lRUCache.put(1, 1); // cache is {1=1}
lRUCache.put(2, 2); // cache is {1=1, 2=2}
lRUCache.get(1);    // return 1
lRUCache.put(3, 3); // LRU key was 2, evicts key 2, cache is {1=1, 3=3}
lRUCache.get(2);    // returns -1 (not found)
lRUCache.put(4, 4); // LRU key was 1, evicts key 1, cache is {4=4, 3=3}
lRUCache.get(1);    // return -1 (not found)
lRUCache.get(3);    // return 3
lRUCache.get(4);    // return 4
```

## Data Structures to Use

**Hash Map + Doubly Linked List** - Use hash map for O(1) lookup and doubly linked list for O(1) insertion/deletion.

## Approach

1. Use hash map: key -> node in doubly linked list
2. Use doubly linked list to maintain order (most recent at head, least recent at tail)
3. On get: move node to head
4. On put: add/update node, move to head, evict tail if capacity exceeded

## Time Complexity

- get: O(1)
- put: O(1)

