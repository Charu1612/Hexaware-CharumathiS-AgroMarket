class Stack:
    def __init__(self):
        self.items = []
    def push(self, patient):
        self.items.append(patient)
    def pop(self):
        if len(self.items)==0:
            return "Stack is empty"
        return self.items.pop()
    def peek(self):
        if len(self.items)==0:
            return "Stack is empty"
        return self.items[-1]
# QUEUE IMPLEMENTATION
class Queue:
    def __init__(self):
        self.items=[]
    def enqueue(self, patient):
        self.items.append(patient)
    def dequeue(self):
        if len(self.items)==0:
            return "Queue is empty"
        return self.items.pop(0)
    def front(self):
        if len(self.items)==0:
            return "Queue is empty"
        return self.items[0]


print("QUEUE - WALK IN PATIENTS")
queue=Queue()
queue.enqueue("Patient 101")
queue.enqueue("Patient 102")
queue.enqueue("Patient 103")
print("Next Patient:", queue.front())
print("Consultation:", queue.dequeue())
print("Consultation:", queue.dequeue())
print("Consultation:", queue.dequeue())


# STACK - RECENTLY VIEWED PATIENTS
print("\nSTACK - RECENT PATIENT HISTORY")

stack=Stack()
stack.push("Patient 101")
stack.push("Patient 102")
stack.push("Patient 103")
print("Recently Viewed:", stack.peek())
print("Back:", stack.pop())
print("Back:", stack.pop())
print("Back:", stack.pop())
