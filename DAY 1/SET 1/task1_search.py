import csv
import time
with open("orders.csv", "r") as file:
    orders=list(csv.DictReader(file))
def linear_search(orders, target):
    for order in orders:
        if int(order["orderId"]) == target:
            return order
    return None
def binary_search(orders, target):
    low=0
    high=len(orders) - 1
    while low<=high:
        mid=(low + high) // 2
        order_id=int(orders[mid]["orderId"])
        if order_id==target:
            return orders[mid]
        elif order_id<target:
            low=mid+1
        else:
            high=mid-1
    return None
target=45000
start=time.perf_counter()
result1=linear_search(orders, target)
linear_time=time.perf_counter() - start
start=time.perf_counter()
result2=binary_search(orders, target)
binary_time=time.perf_counter() - start

print("LINEAR SEARCH")
print("Order Found:", result1)
print("Time:", linear_time)

print("\nBINARY SEARCH")
print("Order Found:", result2)
print("Time:", binary_time)

print("\nCOMPARISON")
print("Linear Search Time:", linear_time)
print("Binary Search Time:", binary_time)
