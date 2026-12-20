
claims=[120,150,90,130,140,160,80,110,120,150,170,90,100,130]

threshold=100

max_length=0
current_length=0
start=0
best_start=0

for i in range(len(claims)):
    if claims[i]>threshold:
        current_length+=1

        if current_length>max_length:
            max_length=current_length
            best_start=start
    else:
        current_length=0
        start=i+1

print("Longest consecutive run:",max_length)

if max_length>0:
    print("Starting day:",best_start+1)
    print("Ending day:",best_start+max_length)
else:
    print("No days exceeded 100")

# Empty input test
empty_claims=[]
print("Empty input result:",len(empty_claims))
