parcels={}

def scan_parcel(tracking,hub):
    if tracking not in parcels:
        parcels[tracking]=[]

    if hub in parcels[tracking]:
        print(tracking,"scanned twice at",hub)
    else:
        parcels[tracking].append(hub)
        print(tracking,"scanned at",hub)

scan_parcel("TR101","CBE")
scan_parcel("TR102","CHN")
scan_parcel("TR101","CBE")
scan_parcel("TR103","BLR")
scan_parcel("TR102","CHN")
scan_parcel("TR101","MUM")

print("\nParcel Tracking Details:")
print(parcels)