# Problem 002: Reverse Linked List

## Difficulty: Easy

## Problem Statement

Given the head of a singly linked list, reverse the list and return the reversed list.

## Examples

**Example 1:**
```
Input: head = [1,2,3,4,5]
Output: [5,4,3,2,1]
```

**Example 2:**
```
Input: head = [1,2]
Output: [2,1]
```

**Example 3:**
```
Input: head = []
Output: []
```

## Constraints

- The number of nodes in the list is in the range [0, 5000].
- -5000 <= Node.val <= 5000

## Data Structure to Use

**Linked List** - You'll need to reverse the pointers in a linked list.

## Approach

1. **Iterative**: Use three pointers (prev, curr, next) to reverse links
2. **Recursive**: Recursively reverse the rest, then adjust current node

## Hints

- Keep track of previous, current, and next nodes
- Update pointers as you traverse
- Return the new head (which was the tail)

