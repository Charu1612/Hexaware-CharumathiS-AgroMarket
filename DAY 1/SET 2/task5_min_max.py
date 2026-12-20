
import csv
import time

with open("transactions.csv", "r") as file:
    transactions=list(csv.DictReader(file))
amounts=[int(x["amount"]) for x in transactions]
# BRUTE FORCE APPROACH
def brute_force(arr):
    minimum=arr[0]
    maximum=arr[0]
    comparisons=0
    for value in arr[1:]:
        comparisons+=1
        if value<minimum:
            minimum=value
        comparisons+=1
        if value>maximum:
            maximum=value
    return minimum, maximum, comparisons
# DIVIDE AND CONQUER APPROACH

def divide_conquer(arr):

    if len(arr)==1:
        return arr[0], arr[0], 0

    mid=len(arr)//2

    left_min, left_max, left_count=divide_conquer(arr[:mid])
    right_min, right_max, right_count=divide_conquer(arr[mid:])
    comparisons=left_count + right_count + 2
    minimum=min(left_min, right_min)
    maximum=max(left_max, right_max)
    return minimum, maximum, comparisons

# BRUTE FORCE EXECUTION
start=time.perf_counter()
min1,max1,count1=brute_force(amounts)
brute_time=time.perf_counter() - start
# DIVIDE AND CONQUER EXECUTION
start=time.perf_counter()
min2,max2,count2=divide_conquer(amounts)
divide_time=time.perf_counter() - start
# RESULTS

print("BRUTE FORCE APPROACH")

print("Minimum Amount:", min1)
print("Maximum Amount:", max1)
print("Comparisons:", count1)
print("Execution Time:", brute_time)


print("\nDIVIDE AND CONQUER APPROACH")

print("Minimum Amount:", min2)
print("Maximum Amount:", max2)
print("Comparisons:", count2)
print("Execution Time:", divide_time)


print("\nCOMPARISON")

print("Both results are same:", min1 == min2 and max1 == max2)
