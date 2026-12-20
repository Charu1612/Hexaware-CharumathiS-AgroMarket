class Node:
    def __init__(self,data):
        self.data=data
        self.left=None
        self.right=None

def insert(root,data):
    if root is None:
        return Node(data)
    if data<root.data:
        root.left=insert(root.left,data)
    else:
        root.right=insert(root.right,data)
    return root

def search(root,key):
    if root is None or root.data==key:
        return root
    if key<root.data:
        return search(root.left,key)
    return search(root.right,key)

def height(root):
    if root is None:
        return 0
    return 1+max(height(root.left),height(root.right))

hubs=["CBE","CHN","BLR","DEL","MUM","HYD","KOL","PUN"]

root=None

for hub in hubs:
    root=insert(root,hub)

print("Hub Codes:")
for hub in hubs:
    print(hub,end=" ")

print("\nTree Height:",height(root))

key="MUM"
if search(root,key):
    print(key,"Hub Found")
else:
    print(key,"Hub Not Found")

sorted_hubs=["BLR","CHN","CBE","DEL","HYD","KOL","MUM","PUN"]

sorted_root=None
for hub in sorted_hubs:
    sorted_root=insert(sorted_root,hub)

print("Height of Sorted Input Tree:",height(sorted_root))