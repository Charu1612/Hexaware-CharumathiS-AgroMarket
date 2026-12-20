
from collections import deque

graph={
    "registration":["assessment"],
    "assessment":["surveyor","settlement"],
    "surveyor":["settlement"],
    "settlement":[]
}

def bfs(graph,start,end):
    if start not in graph or end not in graph:
        return []

    queue=deque([(start,[start])])
    visited={start}

    while queue:
        node,path=queue.popleft()

        if node==end:
            return path

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour,path+[neighbour]))

    return []

def has_cycle(graph):
    visited=set()
    path=set()

    def dfs(node):
        if node in path:
            return True

        if node in visited:
            return False

        visited.add(node)
        path.add(node)

        for neighbour in graph[node]:
            if dfs(neighbour):
                return True

        path.remove(node)
        return False

    for node in graph:
        if dfs(node):
            return True

    return False

print("Shortest path:")
print(bfs(graph,"registration","settlement"))

print("Circular dependency:",has_cycle(graph))

# Test graph with a loop
cycle_graph={
    "registration":["assessment"],
    "assessment":["surveyor"],
    "surveyor":["registration"],
    "settlement":[]
}

print("After adding loop:",has_cycle(cycle_graph))

# Empty graph test
print("Empty graph:",has_cycle({}))
