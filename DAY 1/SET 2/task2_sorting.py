
import csv
import time
with open("transactions.csv", "r") as file:
    transactions = list(csv.DictReader(file))

# Take 1000 transactions for sorting
data = transactions[:1000]

# Insertion Sort
def insertion_sort(arr):
    arr=arr.copy()

    for i in range(1,len(arr)):
        key=arr[i]
        j=i-1

        while j>=0 and arr[j]["postingDate"] > key["postingDate"]:
            arr[j+1]=arr[j]
            j-=1

        arr[j+1]=key
    return arr

# Merge Sort
def merge_sort(arr):
    if len(arr)<=1:
        return arr

    mid=len(arr)//2
    left=merge_sort(arr[:mid])
    right=merge_sort(arr[mid:])
    result=[]
    i=0
    j=0

    while i < len(left) and j < len(right):
        if left[i]["postingDate"]<=right[j]["postingDate"]:
            result.append(left[i])
            i+=1
        else:
            result.append(right[j])
            j+=1

    result.extend(left[i:])
    result.extend(right[j:])

    return result

# Insertion Sort Execution
start=time.perf_counter()
insertion_result=insertion_sort(data)
insertion_time=time.perf_counter() - start
# Merge Sort Execution
start=time.perf_counter()
merge_result=merge_sort(data)
merge_time=time.perf_counter() - start

print("INSERTION SORT")
print("Time:", insertion_time, "seconds")

print("\nMERGE SORT")
print("Time:", merge_time, "seconds")

print("\nFIRST 5 TRANSACTIONS")

for transaction in merge_result[:5]:
    print(transaction)

print("\nBoth sorting results are same:",
      insertion_result == merge_result)
