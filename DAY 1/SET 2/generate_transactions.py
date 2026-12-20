
import csv
import random
from datetime import datetime, timedelta

with open("transactions.csv", "w", newline="") as file:
    writer=csv.writer(file)
    writer.writerow([
        "transactionId",
        "account",
        "amount",
        "merchant",
        "postingDate"
    ])
    start_time=datetime(2026, 12, 18, 9, 0, 0)
    for i in range(1, 100001):
        transaction_id=i
        account="ACC" + str(random.randint(1, 1000))
        amount=random.randint(100, 50000)
        merchant=random.choice(["Amazon", "Flipkart", "Walmart", "Reliance"])
        posting_date=start_time+timedelta(
            seconds=random.randint(0, 86400)
        )
        writer.writerow([
            transaction_id,
            account,
            amount,
            merchant,
            posting_date.strftime("%Y-%m-%d %H:%M:%S")
        ])

print("100000 transactions generated successfully!")
