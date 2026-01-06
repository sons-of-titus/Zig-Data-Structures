# Exercise 008: Graph

## Overview

A **Graph** is a collection of vertices (nodes) connected by edges. This implementation uses an adjacency list, where each vertex maintains a list of its neighbors.

## Operations

- `init(allocator, num_vertices)` - Create graph with n vertices
- `deinit()` - Free all memory
- `addEdge(from, to)` - Add edge between vertices (O(1))
- `removeEdge(from, to)` - Remove edge (O(degree))
- `hasEdge(from, to)` - Check if edge exists (O(degree))
- `getNeighbors(vertex)` - Get list of neighbors (O(1))
- `vertexCount()` - Get number of vertices (O(1))
- `dfs(start, visited)` - Depth-First Search
- `bfs(start)` - Breadth-First Search

## Implementation Tasks

1. **Initialize**: Create adjacency list for each vertex
2. **Deinitialize**: Free all lists
3. **AddEdge**: Add to both vertices' lists (undirected)
4. **RemoveEdge**: Remove from both lists
5. **HasEdge**: Check if vertex in adjacency list
6. **GetNeighbors**: Return adjacency list
7. **DFS**: Recursive traversal
8. **BFS**: Queue-based traversal

## Key Concepts

- **Adjacency List**: Each vertex stores its neighbors
- **Undirected**: Edges go both ways
- **DFS**: Explore as deep as possible before backtracking
- **BFS**: Explore level by level using a queue

## Graph Representation

```
0: [1, 2]
1: [0, 3]
2: [0]
3: [1]
```

## Testing

Run tests with:
```bash
zig build test-008_graph
```

