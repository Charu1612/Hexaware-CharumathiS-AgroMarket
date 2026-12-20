
class Node:
    def __init__(self,value):
        self.value=value
        self.left=None
        self.right=None

class BST:
    def __init__(self):
        self.root=None

    def insert(self,value):
        if self.root is None:
            self.root=Node(value)
        else:
            self._insert(self.root,value)

    def _insert(self,current,value):
        if value<current.value:
            if current.left is None:
                current.left=Node(value)
            else:
                self._insert(current.left,value)
        elif value>current.value:
            if current.right is None:
                current.right=Node(value)
            else:
                self._insert(current.right,value)

    def search(self,value):
        current=self.root
        while current:
            if current.value==value:
                return True
            elif value<current.value:
                current=current.left
            else:
                current=current.right
        return False

    def inorder(self,node):
        if node:
            self.inorder(node.left)
            print(node.value,end=" ")
            self.inorder(node.right)

    def preorder(self,node):
        if node:
            print(node.value,end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    def postorder(self,node):
        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.value,end=" ")

tree=BST()

claim_ids=[105,102,108,101,104,107,110,103,106,109]

for claim in claim_ids:
    tree.insert(claim)

print("Inorder:")
tree.inorder(tree.root)

print("\nPreorder:")
tree.preorder(tree.root)

print("\nPostorder:")
tree.postorder(tree.root)

print("\nSearch 105:",tree.search(105))
print("Search 120:",tree.search(120))

empty_tree=BST()
print("Search in empty tree:",empty_tree.search(100))
