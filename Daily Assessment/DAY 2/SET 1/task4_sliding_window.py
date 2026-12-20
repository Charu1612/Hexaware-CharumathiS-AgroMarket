
requests=[120,150,180,200,250,300,280,350,
          400,450,500,480,420,390,370,360,
          340,320,300,280,260,240,200,150]

window_size=3

current_sum=sum(requests[:window_size])
max_sum=current_sum
best_start=0

for i in range(window_size,len(requests)):
    current_sum=current_sum+requests[i]-requests[i-window_size]

    if current_sum>max_sum:
        max_sum=current_sum
        best_start=i-window_size+1

print("Busiest 3-hour window:")
print("Starting hour:",best_start)
print("Ending hour:",best_start+2)
print("Total requests:",max_sum)
