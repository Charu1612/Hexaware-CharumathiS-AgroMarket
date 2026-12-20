def palindrome(route):
    route=route.replace("-","").replace(" ","").replace(",","").lower()

    left=0
    right=len(route)-1

    while left<right:
        if route[left]!=route[right]:
            return False
        left+=1
        right-=1

    return True

route="CBE-CHN-BLR-CHN-CBE"

print("Delivery Route:",route)

if palindrome(route):
    print("The route is a Palindrome")
else:
    print("The route is not a Palindrome")

route2="CBE-CHN-MUM"

print("\nDelivery Route:",route2)

if palindrome(route2):
    print("The route is a Palindrome")
else:
    print("The route is not a Palindrome")