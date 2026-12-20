
import csv
import time

with open("orders.csv", "r") as file:
    orders = list(csv.DictReader(file))

data = orders[:10000]

def bubble_sort(arr):
    arr = arr.copy()
    n = len(arr)

    for i in range(n - 1):
        for j in range(n - i - 1):
            if int(arr[j]["amount"]) < int(arr[j + 1]["amount"]):
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

    return arr

def merge_sort(arr):
    if len(arr) <= 1:
        return arr

    mid = len(arr) // 2

    left = merge_sort(arr[:mid])
    right = merge_sort(arr[mid:])

    result = []
    i = j = 0

    while i < len(left) and j < len(right):
        if int(left[i]["amount"]) >= int(right[j]["amount"]):
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result

# First three passes of Bubble Sort
sample = [
    {"amount": 500},
    {"amount": 1500},
    {"amount": 300},
    {"amount": 2500},
    {"amount": 800}
]

print("BUBBLE SORT - FIRST THREE PASSES")

trace = sample.copy()

for i in range(3):
    for j in range(len(trace) - i - 1):
        if trace[j]["amount"] < trace[j + 1]["amount"]:
            trace[j], trace[j + 1] = trace[j + 1], trace[j]

    print("Pass", i + 1, [x["amount"] for x in trace])

# Bubble Sort benchmark
start = time.perf_counter()
bubble_result = bubble_sort(data)
bubble_time = time.perf_counter() - start

# Merge Sort benchmark
start = time.perf_counter()
merge_result = merge_sort(data)
merge_time = time.perf_counter() - start

# Built-in Sort benchmark
start = time.perf_counter()
builtin_result = sorted(data, key=lambda x: int(x["amount"]), reverse=True)
builtin_time = time.perf_counter() - start

print("\nSORTING RESULTS")
print("Bubble Sort:", bubble_time, "seconds")
print("Merge Sort:", merge_time, "seconds")
print("Built-in Sort:", builtin_time, "seconds")

print("\nTOP 5 ORDERS BY AMOUNT")
for order in builtin_result[:5]:
    print(order)

print("\nAll sorting results verified:",
      bubble_result == merge_result == builtin_result)
