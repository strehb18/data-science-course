import csv 
# step 1
path = "data/nfl_2025.csv"
with open(path, newline="") as f: 
    rows = list(csv.DictReader(f))

#print(len(rows))  # printed 32 
# step 2
offense = [{"team": row["team"], "pf": int(row["pf"])} for row in rows if int(row["pf"]) >= 474] # creates a list of dicts contain teams with at least 474 points

# step 3 
with open("data/day26_offense.csv", "w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=["team", "pf"])
    writer.writeheader()
    writer.writerows(offense) 

# step 4 
offense_path = "data/day26_offense.csv"
with open(offense_path, newline="") as f: 
    check = list(csv.DictReader(f))

print(len(check))
print(check[0])