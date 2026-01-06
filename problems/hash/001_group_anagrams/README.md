# Problem 001: Group Anagrams

## Difficulty: Medium

## Problem Statement

Given an array of strings `strs`, group the anagrams together. You can return the answer in any order.

An Anagram is a word or phrase formed by rearranging the letters of a different word or phrase, typically using all the original letters exactly once.

## Examples

**Example 1:**
```
Input: strs = ["eat","tea","tan","ate","nat","bat"]
Output: [["bat"],["nat","tan"],["ate","eat","tea"]]
```

**Example 2:**
```
Input: strs = [""]
Output: [[""]]
```

**Example 3:**
```
Input: strs = ["a"]
Output: [["a"]]
```

## Data Structure to Use

**Hash Map** - Use a hash map where key is sorted string and value is list of anagrams.

## Approach

1. For each string, sort its characters to create a key
2. Group strings with the same sorted key together
3. Return all groups

## Time Complexity

- O(n * k log k) where n is number of strings, k is average length
- O(n * k) space

