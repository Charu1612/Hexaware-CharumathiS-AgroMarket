
from collections import deque

graph={
    "inventory":["pricing"],
    "pricing":["cart"],
    "cart":["payment"],
    "payment":["order"],
    "order":[]
}

def bfs(graph,start):
    visited=set()
    queue=deque([start])
    visited.add(start)

    while queue:
        node=queue.popleft()
        print(node,end=" ")

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)

def dfs(graph,node,visited):
    if node not in visited:
        print(node,end=" ")
        visited.add(node)

        for neighbour in graph[node]:
            dfs(graph,neighbour,visited)

def has_cycle(graph):
    visited=set()
    path=set()

    def check(node):
        if node in path:
            return True

        if node in visited:
            return False

        visited.add(node)
        path.add(node)

        for neighbour in graph[node]:
            if check(neighbour):
                return True

        path.remove(node)
        return False

    for node in graph:
        if check(node):
            return True

    return False

print("BFS deployment order:")
bfs(graph,"inventory")

print("\nDFS deployment order:")
dfs(graph,"inventory",set())

print("\nCircular dependency:",has_cycle(graph))

cycle_graph={
    "inventory":["pricing"],
    "pricing":["cart"],
    "cart":["inventory"]
}

print("After adding circular dependency:",has_cycle(cycle_graph))
