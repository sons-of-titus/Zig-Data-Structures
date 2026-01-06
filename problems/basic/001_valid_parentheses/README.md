# Problem 001: Valid Parentheses

## Difficulty: Easy

## Problem Statement

Given a string containing just the characters `'('`, `')'`, `'{'`, `'}'`, `'['` and `']'`, determine if the input string is valid.

An input string is valid if:
1. Open brackets must be closed by the same type of brackets.
2. Open brackets must be closed in the correct order.
3. Every close bracket has a corresponding open bracket of the same type.

## Examples

**Example 1:**
```
Input: "()"
Output: true
```

**Example 2:**
```
Input: "()[]{}"
Output: true
```

**Example 3:**
```
Input: "(]"
Output: false
```

**Example 4:**
```
Input: "([)]"
Output: false
```

**Example 5:**
```
Input: "{[]}"
Output: true
```

## Constraints

- 1 <= s.length <= 10^4
- s consists of parentheses only '()[]{}'.

## Data Structure to Use

**Stack** - Use a stack to keep track of opening brackets and match them with closing brackets.

## Approach

1. Use a stack to store opening brackets
2. When you encounter a closing bracket, check if it matches the top of the stack
3. If stack is empty or doesn't match, return false
4. At the end, stack should be empty

