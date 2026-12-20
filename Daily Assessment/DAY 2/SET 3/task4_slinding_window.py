parcels=[120,150,180,200,250,300,350,400,450,500,480,460,430,410,390,370,350,330,310,290,270,250,200,150]

window=4
current=sum(parcels[:window])
max_count=current
start=0

for i in range(window,len(parcels)):
    current=current+parcels[i]-parcels[i-window]

    if current>max_count:
        max_count=current
        start=i-window+1

average=max_count/window

print("Highest 4-Hour Window:")
print("Hours:",start+1,"to",start+4)
print("Total Parcels:",max_count)
print("Average Parcels:",average)