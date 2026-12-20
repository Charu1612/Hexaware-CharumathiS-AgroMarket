
import csv
import random

with open("patients.csv", "w", newline="") as file:
    writer=csv.writer(file)

    writer.writerow([
        "patientId",
        "patientName",
        "urgency",
        "arrivalTime",
        "slot"
    ])

    for i in range(1, 20001):
        patient_id = i
        patient_name = "Patient" + str(i)
        urgency = random.randint(1, 5)
        arrival_time = random.randint(8, 18)
        slot = random.choice(["09:00", "10:00", "11:00", "12:00"])

        writer.writerow([
            patient_id,
            patient_name,
            urgency,
            arrival_time,
            slot
        ])

print("20000 patient records generated successfully!")
