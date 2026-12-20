from collections import deque
class Stack:
    def __init__(self):
        self.items=[]
    def push(self, item):
        self.items.append(item)
    def pop(self):
        if not self.items:
            return "Stack is empty"
        return self.items.pop()
    def peek(self):
        if not self.items:
            return "Stack is empty"
        return self.items[-1]
class Queue:
    def __init__(self):
        self.items=[]
    def enqueue(self,item):
        self.items.append(item)
    def dequeue(self):
        if not self.items:
            return "Queue is empty"
        return self.items.pop(0)
    def front(self):
        if not self.items:
            return "Queue is empty"
        return self.items[0]
print("OWN STACK-UNDO ORDER EDIT")
stack=Stack()
stack.push("Amount changed to 1000")
stack.push("Address changed")
stack.push("Quantity changed to 2")

print("Last Edit:", stack.peek())
print("Undo:", stack.pop())
print("Undo:", stack.pop())

print("\nBUILT-IN STACK")

builtin_stack=[]

builtin_stack.append("Amount changed to 1000")
builtin_stack.append("Address changed")
builtin_stack.append("Quantity changed to 2")

print("Last Edit:", builtin_stack[-1])
print("Undo:", builtin_stack.pop())
print("Undo:", builtin_stack.pop())


print("\nOWN QUEUE - DISPATCH ORDERS")

queue=Queue()
queue.enqueue(101)
queue.enqueue(102)
queue.enqueue(103)

print("Front Order:", queue.front())
print("Dispatch:", queue.dequeue())
print("Dispatch:", queue.dequeue())
print("Dispatch:", queue.dequeue())

print("\nBUILT-IN QUEUE")

builtin_queue=deque()
builtin_queue.append(101)
builtin_queue.append(102)
builtin_queue.append(103)

print("Front Order:", builtin_queue[0])
print("Dispatch:", builtin_queue.popleft())
print("Dispatch:", builtin_queue.popleft())
print("Dispatch:", builtin_queue.popleft())
