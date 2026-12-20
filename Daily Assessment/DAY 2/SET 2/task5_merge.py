
def merge_claims(list1,list2):
    i=0
    j=0
    result=[]

    while i<len(list1) and j<len(list2):
        if list1[i]<=list2[j]:
            result.append(list1[i])
            i+=1
        else:
            result.append(list2[j])
            j+=1

    while i<len(list1):
        result.append(list1[i])
        i+=1

    while j<len(list2):
        result.append(list2[j])
        j+=1

    return result

office1=[101,103,105,108,110]
office2=[102,104,106,107,109,111]

print("Regional Office 1:",office1)
print("Regional Office 2:",office2)

merged=merge_claims(office1,office2)

print("Merged claim list:",merged)

# Empty input test
print("Empty lists:",merge_claims([],[]))

# Duplicate values test
print("Duplicate test:",merge_claims([101,103],[103,105]))
