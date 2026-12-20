
import time

class HashTable:
    def __init__(self,size):
        self.size=size
        self.table=[[] for i in range(size)]

    def insert(self,key,value):
        index=hash(key)%self.size
        self.table[index].append((key,value))

    def search(self,key):
        index=hash(key)%self.size
        for item in self.table[index]:
            if item[0]==key:
                return item[1]
        return None

custom=HashTable(10)

custom.insert("SKU101","Laptop")
custom.insert("SKU111","Mobile")

print("SKU101 index:",hash("SKU101")%10)
print("SKU111 index:",hash("SKU111")%10)
print("SKU101 product:",custom.search("SKU101"))

# Generate 100000 SKUs
products={}
for i in range(100000):
    products["SKU"+str(i)]="Product"+str(i)

# Custom hash table
custom=HashTable(200003)

for key,value in products.items():
    custom.insert(key,value)

# Built-in dictionary
builtin=products

targets=["SKU"+str(i) for i in range(0,100000,10)]

start=time.perf_counter()
for key in targets:
    custom.search(key)
custom_time=time.perf_counter()-start

start=time.perf_counter()
for key in targets:
    builtin.get(key)
builtin_time=time.perf_counter()-start

print("Custom Hash Table time:",custom_time)
print("Built-in Dictionary time:",builtin_time)
