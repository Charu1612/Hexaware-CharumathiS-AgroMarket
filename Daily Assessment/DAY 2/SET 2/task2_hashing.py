
def normalize(policy,date):
    policy=policy.strip().replace(" ","").lower()
    date=date.strip().replace(" ","")
    return (policy,date)

def detect_duplicates(claims):
    seen={}
    duplicates=[]

    for claim in claims:
        key=normalize(claim[0],claim[1])

        if key in seen:
            duplicates.append(claim)
        else:
            seen[key]=claim

    return duplicates

claims=[
    ("POL123","2026-12-10"),
    ("POL456","2026-12-11"),
    ("pol123","2026-12-10"),
    ("POL 456","2026-12-11"),
    ("POL789","2026-12-12"),
    ("POL789","2026-12-12")
]

print("Duplicate claims:")
duplicates=detect_duplicates(claims)

for claim in duplicates:
    print(claim)

print("\nEmpty input test:")
print(detect_duplicates([]))

# Collision demonstration
table=[[] for i in range(5)]

def insert(key,value):
    index=hash(key)%5
    table[index].append((key,value))

insert("POL123","Claim 1")
insert("POL456","Claim 2")

print("\nHash table:",table)
