import csv 

hitters = [{"name": "Reed", "hr": 31}, {"name": "Vega", "hr": 24}]

with open("data/day27_hitters.csv", "w", newline="") as f: 
    writer = csv.DictWriter(f, fieldnames = ["name", "hr"]) 
    writer.writeheader()
    writer.writerows(hitters)
      
with open("data/day27_hitters.csv", newline="") as f: 
    check = list(csv.DictReader(f)) # i had to look up the list() part. 

print(check[0])

# R4. 
rows = [{"team": "GB", "wins": 9, "losses": 7},
        {"team": "LV", "wins": 3, "losses": 14}]

losing_1 = []
for row in rows: 
    if row["wins"] < row["losses"]: 
        losing_1.append(row["team"])            

losing_2 = [row["team"] for row in rows if row["wins"] < row["losses"]] 

print(losing_1)
print(losing_2)