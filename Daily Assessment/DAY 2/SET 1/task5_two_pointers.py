
order_values=[100,200,300,400,500,600,700,800,900]
gift_card=1000

left=0
right=len(order_values)-1
pairs=[]

while left<right:
    total=order_values[left]+order_values[right]

    if total==gift_card:
        pairs.append((order_values[left],order_values[right]))
        left+=1
        right-=1

    elif total<gift_card:
        left+=1

    else:
        right-=1

print("Gift card value:",gift_card)
print("Matching pairs:",pairs)
