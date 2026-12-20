
import csv
from datetime import datetime

with open("transactions.csv", "r") as file:
    transactions=list(csv.DictReader(file))

# Sort transactions by posting date
transactions.sort(key=lambda x: x["postingDate"])
seen={}
duplicates=[]

for transaction in transactions:
    key=(
        transaction["account"],
        transaction["amount"],
        transaction["merchant"]
    )
    current_time=datetime.strptime(
        transaction["postingDate"],
        "%Y-%m-%d %H:%M:%S"
    )
    if key in seen:
        previous_time=seen[key]
        difference=(current_time - previous_time).total_seconds()
        if difference <= 60:
            duplicates.append(transaction)
    seen[key]=current_time

print("DUPLICATE TRANSACTIONS")

if duplicates:
    for transaction in duplicates:
        print(transaction)
else:
    print("No duplicate transactions found")
print("\nTotal Duplicates:", len(duplicates))
