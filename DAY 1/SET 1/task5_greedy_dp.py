def greedy(amount, coins):
    coins=sorted(coins, reverse=True)
    result=[]
    for coin in coins:
        count=amount//coin
        if count>0:
            result.extend([coin] * count)
            amount=amount%coin
    if amount!=0:
        return None
    return result
def dynamic_programming(amount, coins):
    dp=[float("inf")] * (amount + 1)
    dp[0]=0
    for i in range(1, amount + 1):
        for coin in coins:
            if coin<=i:
                dp[i]=min(dp[i], dp[i - coin] + 1)
    if dp[amount]==float("inf"):
        return None
    result=[]
    remaining=amount
    while remaining > 0:
        for coin in coins:
            if coin <= remaining and dp[remaining] == dp[remaining - coin] + 1:
                result.append(coin)
                remaining-=coin
                break
    return result

coins = [50, 20, 10, 5, 2, 1]
amount = 93

print("GREEDY APPROACH")

greedy_result=greedy(amount, coins)

print("Refund Amount:", amount)
print("Coins/Notes:", greedy_result)
print("Minimum Count:", len(greedy_result))

coins = [1, 3, 4]
amount = 6

print("\nGREEDY FAILURE EXAMPLE")

greedy_result=greedy(amount, coins)

print("Greedy Result:", greedy_result)
print("Greedy Count:", len(greedy_result))

dp_result=dynamic_programming(amount, coins)

print("\nDYNAMIC PROGRAMMING")

print("DP Result:", dp_result)
print("DP Minimum Count:", len(dp_result))
