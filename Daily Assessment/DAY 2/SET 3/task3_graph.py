from collections import deque

graph={
    "CBE":["CHN","BLR"],
    "CHN":["CBE","HYD","KOL"],
    "BLR":["CBE","MUM","PUN"],
    "DEL":["MUM","KOL"],
    "MUM":["BLR","DEL","PUN"],
    "HYD":["CHN","KOL"],
    "KOL":["CHN","DEL","HYD"],
    "PUN":["BLR","MUM"],
    "AMD":["DEL"],
    "JAI":["DEL"]
}

def bfs(start,end):
    q=deque([[start]])
    visited=set()

    while q:
        path=q.popleft()
        node=path[-1]

        if node==end:
            return path

        if node not in visited:
            visited.add(node)

            for hub in graph[node]:
                if hub not in visited:
                    q.append(path+[hub])

    return None

def dfs(start):
    visited=set()

    def visit(node):
        if node not in visited:
            visited.add(node)
            print(node,end=" ")

            for hub in graph[node]:
                visit(hub)

    visit(start)

print("Shortest Route from CBE to DEL:")
print(bfs("CBE","DEL"))

print("\nHubs Reachable from Central Depot:")
dfs("CBE")