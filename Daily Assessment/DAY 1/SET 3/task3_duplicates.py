
import csv

with open("patients.csv", "r") as file:
    patients=list(csv.DictReader(file))
seen=set()
duplicates=[]
# Check existing records
for patient in patients:
    key=(patient["patientId"], patient["slot"])
    if key in seen:
        duplicates.append(patient)
    else:
        seen.add(key)
# Add sample records to test duplicate detection
test_records=[
    {"patientId": "20001", "slot": "09:00"},
    {"patientId": "20002", "slot": "10:00"},
    {"patientId": "20001", "slot": "09:00"}
]
for patient in test_records:
    key=(patient["patientId"], patient["slot"])
    if key in seen:
        duplicates.append(patient)
    else:
        seen.add(key)
print("DOUBLE BOOKED APPOINTMENTS")
for patient in duplicates:
    print(patient)
print("\nTotal Duplicate Appointments:", len(duplicates))
