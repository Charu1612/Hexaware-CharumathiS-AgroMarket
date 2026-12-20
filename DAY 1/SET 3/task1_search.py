
import csv
import time

with open("patients.csv", "r") as file:
    patients = list(csv.DictReader(file))
# Linear Search
def linear_search(patients, target):
    for patient in patients:
        if int(patient["patientId"]) == target:
            return patient
    return None
# Binary Search
def binary_search(patients, target):
    low=0
    high=len(patients)-1
    while low<=high:
        mid=(low+high)//2
        patient_id=int(patients[mid]["patientId"])
        if patient_id==target:
            return patients[mid]
        elif patient_id < target:
            low=mid + 1
        else:
            high=mid - 1
    return None
# 1000 patient lookups
targets=list(range(1, 20001, 20))
# Linear Search Benchmark
start=time.perf_counter()
for target in targets:
    linear_search(patients, target)
linear_time=time.perf_counter() - start
# Binary Search Benchmark
start=time.perf_counter()
for target in targets:
    binary_search(patients, target)
binary_time=time.perf_counter() - start
print("LINEAR SEARCH")
print("Total Lookups:", len(targets))
print("Execution Time:", linear_time, "seconds")

print("\nBINARY SEARCH")
print("Total Lookups:", len(targets))
print("Execution Time:", binary_time, "seconds")

print("\nCOMPARISON")
if binary_time < linear_time:
    print("Binary Search is faster")
else:
    print("Linear Search is faster")
