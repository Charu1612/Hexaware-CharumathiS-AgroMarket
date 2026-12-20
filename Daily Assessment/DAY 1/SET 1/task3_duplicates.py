import csv
with open("orders.csv", "r") as file:
    orders=list(csv.DictReader(file))
seen=set()
duplicates=[]
for order in orders:
    key=(
        order["customerId"],
        order["amount"],
        order["createdAt"][:16]
    )
    if key in seen:
        duplicates.append(order)
    else:
        seen.add(key)
print("DUPLICATE ORDERS")
if duplicates:
    for order in duplicates:
        print(order)
else:
    print("No duplicate orders found")
print("\nTotal Duplicate Orders:", len(duplicates))
