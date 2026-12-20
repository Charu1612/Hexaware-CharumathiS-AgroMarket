class Stack:
    def __init__(self):
        self.items=[]

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if len(self.items)==0:
            return "Stack is empty"
        return self.items.pop()

    def peek(self):
        if len(self.items)==0:
            return "Stack is empty"
        return self.items[-1]

class Queue:

    def __init__(self):
        self.items=[]

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if len(self.items)==0:
            return "Queue is empty"
        return self.items.pop(0)

    def front(self):
        if len(self.items)==0:
            return "Queue is empty"
        return self.items[0]

print("STACK-REVERSE LAST ADJUSTMENT")
stack=Stack()
stack.push("Adjustment 100")
stack.push("Adjustment 200")
stack.push("Adjustment 300")

print("Last Adjustment:", stack.peek())
print("Reverse:", stack.pop())
print("Reverse:", stack.pop())

print("\nQUEUE - MANUAL REVIEW")

queue = Queue()

queue.enqueue("Transaction 101")
queue.enqueue("Transaction 102")
queue.enqueue("Transaction 103")

print("First Transaction:", queue.front())

print("Review:", queue.dequeue())
print("Review:", queue.dequeue())
print("Review:", queue.dequeue())

# BUILT-IN STACK

print("\nBUILT-IN STACK")

builtin_stack = []

builtin_stack.append("Adjustment 100")
builtin_stack.append("Adjustment 200")
builtin_stack.append("Adjustment 300")

print("Reverse:", builtin_stack.pop())
# BUILT-IN QUEUE
# Using a normal list for comparison

print("\nBUILT-IN QUEUE")

builtin_queue=[]

builtin_queue.append("Transaction 101")
builtin_queue.append("Transaction 102")
builtin_queue.append("Transaction 103")

print("Review:", builtin_queue.pop(0))
print("Review:", builtin_queue.pop(0))
print("Review:", builtin_queue.pop(0))

class Stack:
    def __init__(self):
        self.items = []
    def push(self, item):
        self.items.append(item)
    def pop(self):
        if len(self.items) == 0:
            return "Stack is empty"
        return self.items.pop()
    def peek(self):
        if len(self.items) == 0:
            return "Stack is empty"
        return self.items[-1]
# OWN QUEUE IMPLEMENTATION

class Queue:

    def __init__(self):
        self.items = []
    def enqueue(self, item):
        self.items.append(item)
    def dequeue(self):
        if len(self.items) == 0:
            return "Queue is empty"
        return self.items.pop(0)
    def front(self):
        if len(self.items) == 0:
            return "Queue is empty"

        return self.items[0]
# STACK EXAMPLE
print("STACK - REVERSE LAST ADJUSTMENT")
stack = Stack()
stack.push("Adjustment 100")
stack.push("Adjustment 200")
stack.push("Adjustment 300")

print("Last Adjustment:", stack.peek())
print("Reverse:", stack.pop())
print("Reverse:", stack.pop())
# QUEUE EXAMPLE

print("\nQUEUE - MANUAL REVIEW")

queue = Queue()

queue.enqueue("Transaction 101")
queue.enqueue("Transaction 102")
queue.enqueue("Transaction 103")

print("First Transaction:", queue.front())

print("Review:", queue.dequeue())
print("Review:", queue.dequeue())
print("Review:", queue.dequeue())
# BUILT-IN STACK

print("\nBUILT-IN STACK")

builtin_stack = []

builtin_stack.append("Adjustment 100")
builtin_stack.append("Adjustment 200")
builtin_stack.append("Adjustment 300")

print("Reverse:", builtin_stack.pop())
# BUILT-IN QUEUE
# Using a normal list for comparison

print("\nBUILT-IN QUEUE")

builtin_queue = []

builtin_queue.append("Transaction 101")
builtin_queue.append("Transaction 102")
builtin_queue.append("Transaction 103")

print("Review:", builtin_queue.pop(0))
print("Review:", builtin_queue.pop(0))
print("Review:", builtin_queue.pop(0))
