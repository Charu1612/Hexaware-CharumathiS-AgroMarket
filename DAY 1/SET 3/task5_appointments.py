
# Appointment data
appointments=[
    ("A", "09:00", "10:00"),
    ("B", "09:30", "11:00"),
    ("C", "10:00", "11:00"),
    ("D", "11:00", "12:00"),
    ("E", "10:30", "12:00")
]
# Convert time into minutes
def convert_time(time):
    hour, minute = map(int, time.split(":"))
    return hour * 60 + minute
# Sort appointments by ending time
appointments.sort(key=lambda x: convert_time(x[2]))
# DYNAMIC PROGRAMMINg
def dynamic_programming(arr):
    n=len(arr)
    dp=[0] * (n + 1)
    for i in range(1, n + 1):
        start=convert_time(arr[i - 1][1])
        previous=0
        for j in range(i-1):
            end=convert_time(arr[j][2])
            if end<=start:
                previous =j+1
        include=1+dp[previous]
        exclude=dp[i - 1]
        dp[i]=max(include, exclude)
    return dp[n]
# GREEDY APPROACH
def greedy(arr):
    count=0
    last_end=0
    for appointment in arr:
        start=convert_time(appointment[1])
        end=convert_time(appointment[2])
        if start >= last_end:
            count += 1
            last_end = end
    return count
# Results
dp_result=dynamic_programming(appointments)
greedy_result=greedy(appointments)
print("DYNAMIC PROGRAMMING")
print("Maximum Appointments:", dp_result)
print("\nGREEDY APPROACH")
print("Maximum Appointments:", greedy_result)
print("\nCOMPARISON")
if dp_result == greedy_result:
    print("Both methods give the same result")
else:
    print("Dynamic Programming gives a better result")
