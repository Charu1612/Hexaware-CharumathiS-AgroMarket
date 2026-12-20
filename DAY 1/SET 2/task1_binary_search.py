transactions = list(range(1, 100001))
# Binary Search
def binary_search(arr, target):
    low=0
    high=len(arr)-1
    comparisons=0
    while low<=high:
        mid=(low+high)//2
        comparisons+=1
        if arr[mid]==target:
            return comparisons
        elif arr[mid]<target:
            low=mid+1
        else:
            high=mid-1
    return comparisons
# Linear Search
def linear_search(arr, target):
    comparisons=0

    for value in arr:
        comparisons+=1
        if value==target:
            return comparisons
    return comparisons
# Binary Search comparisons
binary_counts=[]

for target in transactions:
    binary_counts.append(binary_search(transactions, target))

# Linear Search comparison values
n=len(transactions)
linear_best=1
linear_average=(n + 1) / 2
linear_worst=n

print("BINARY SEARCH")
print("Best Case:", min(binary_counts), "comparisons")
print("Average Case:", sum(binary_counts) / n, "comparisons")
print("Worst Case:", max(binary_counts), "comparisons")

print("\nLINEAR SEARCH")
print("Best Case:", linear_best, "comparison")
print("Average Case:", linear_average, "comparisons")
print("Worst Case:", linear_worst, "comparisons")

# Test searching a transaction
target=75000

print("\nSEARCH RESULT")
print("Transaction ID:", target)
print("Binary Search Comparisons:",
      binary_search(transactions, target))
print("Linear Search Comparisons:",
      linear_search(transactions, target))
