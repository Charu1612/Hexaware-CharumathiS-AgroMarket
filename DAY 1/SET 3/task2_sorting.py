
import csv
import time

with open("patients.csv", "r") as file:
    appointments = list(csv.DictReader(file))
data = appointments[:1000]
# Selection Sort
def selection_sort(arr):
    arr=arr.copy()
    swaps=0
    for i in range(len(arr)):
        min_index=i
        for j in range(i + 1, len(arr)):
            if (
                int(arr[j]["urgency"]) > int(arr[min_index]["urgency"])
                or (
                    arr[j]["urgency"] == arr[min_index]["urgency"]
                    and int(arr[j]["arrivalTime"]) < int(arr[min_index]["arrivalTime"])
                )
            ):
                min_index = j
        if min_index != i:
            arr[i], arr[min_index] = arr[min_index], arr[i]
            swaps+=1
    return arr, swaps
# Quick Sort
def quick_sort(arr):
    arr=arr.copy()
    swaps=[0]
    def sort(low, high):
        if low<high:
            pivot=arr[high]
            i=low-1
            for j in range(low, high):
                if (
                    int(arr[j]["urgency"]) > int(pivot["urgency"])
                    or (
                        arr[j]["urgency"] == pivot["urgency"]
                        and int(arr[j]["arrivalTime"]) <= int(pivot["arrivalTime"])
                    )
                ):
                    i+=1
                    if i!=j:
                        arr[i],arr[j]=arr[j], arr[i]
                        swaps[0]+=1
            if i+1!=high:
                arr[i + 1], arr[high] = arr[high], arr[i + 1]
                swaps[0]+=1
            position=i+1
            sort(low, position - 1)
            sort(position + 1, high)
    sort(0, len(arr) - 1)
    return arr, swaps[0]
# Selection Sort
start = time.perf_counter()
selection_result, selection_swaps = selection_sort(data)
selection_time = time.perf_counter() - start
# Quick Sort
start = time.perf_counter()
quick_result, quick_swaps = quick_sort(data)
quick_time = time.perf_counter() - start
print("SELECTION SORT")
print("Swaps:", selection_swaps)
print("Time:", selection_time, "seconds")
print("\nQUICK SORT")
print("Swaps:", quick_swaps)
print("Time:", quick_time, "seconds")
print("\nTOP 5 APPOINTMENTS")
for appointment in quick_result[:5]:
    print(appointment)
# Sorting trace using a small example
print("\nSELECTION SORT - FIRST THREE PASSES")
sample = [
    {"urgency": "2", "arrivalTime": "10"},
    {"urgency": "5", "arrivalTime": "9"},
    {"urgency": "3", "arrivalTime": "8"},
    {"urgency": "5", "arrivalTime": "8"},
    {"urgency": "1", "arrivalTime": "11"}
]

for i in range(3):
    min_index = i

    for j in range(i + 1, len(sample)):
        if (
            int(sample[j]["urgency"]) > int(sample[min_index]["urgency"])
            or (
                sample[j]["urgency"] == sample[min_index]["urgency"]
                and int(sample[j]["arrivalTime"]) < int(sample[min_index]["arrivalTime"])
            )
        ):
            min_index = j

    sample[i], sample[min_index] = sample[min_index], sample[i]

    print("Pass", i + 1, [
        (x["urgency"], x["arrivalTime"]) for x in sample
    ])
