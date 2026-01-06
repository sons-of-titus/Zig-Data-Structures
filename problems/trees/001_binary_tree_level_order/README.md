# Problem 001: Binary Tree Level Order Traversal

## Difficulty: Medium

## Problem Statement

Given the root of a binary tree, return the level order traversal of its nodes' values. (i.e., from left to right, level by level).

## Examples

**Example 1:**
```
Input: root = [3,9,20,null,null,15,7]
Output: [[3],[9,20],[15,7]]
```

**Example 2:**
```
Input: root = [1]
Output: [[1]]
```

**Example 3:**
```
Input: root = []
Output: []
```

## Data Structure to Use

**Queue** - Use a queue to process nodes level by level.

## Approach

1. Use a queue to store nodes at each level
2. Process all nodes at current level, add their children to queue
3. Repeat until queue is empty

## Hints

- BFS (Breadth-First Search) approach
- Process nodes level by level
- Use a queue to maintain order

