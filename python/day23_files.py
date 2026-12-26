import csv 
import json 
from day22_tools import to_number

# with open("data/cities.txt", "w") as f:
#     f.write("Chicago\n")
#     f.write("Denver\n")

# with open("data/cities.txt") as f:
#     for line in f:
#         print(line.strip())

# with open("data/day23_teams.txt", "w") as f:
#     for t in teams: 
#         f.write(t + "\n")

# with open("data/day23_teams.txt") as f:
#     codes = [team.strip() for team in f]
# print(codes)

def load_rows(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f)) 

#rows = load_rows("data/nfl_2025.csv")

# print(len(rows))
# print(rows[0])

# 3
def load_teams(path):
    rows = load_rows(path)
    return [{"team": row["team"], "conf": row["conf"], "wins": int(row["wins"]), "pf": int(row["pf"]), "pa": int(row["pa"])} for row in rows]

teams = load_teams("data/nfl_2025.csv")

wins = sum([row["wins"] for row in teams])
pf = sum([row["pf"] for row in teams])

# Print the total wins and the total pf. Expect 271 and 12519.

print(wins)
print(pf) 

print([row["team"] for row in teams if row["wins"] >= 11 and row["conf"] == 'NFC'])

# 4 

orders = load_rows("data/fan_orders.csv")

# print(len(orders))
# print(orders[0])

amounts = [to_number(row["amount"]) for row in orders]

clean_amounts = [row for row in amounts if row is not None]

#print(amounts)
#print(clean_amounts)

# print(f"{len(orders)} orders read, {len(clean_amounts)} used, {len(orders) - len(clean_amounts)} skipped")
# print(f"Total: ${sum(clean_amounts):,.2f}")

top = [{"team": t["team"], "wins": t["wins"], "diff": t["pf"] - t["pa"]} 
            for t in teams if t["wins"] >= 12]

# print(teams_twelve)

with open("data/day23_top_teams.csv", "w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=["team", "wins", "diff"])
    writer.writeheader()
    writer.writerows(top)

with open("data/pool.json") as f:
    pool = json.load(f)

players_paid = [p["name"] for p in pool["players"] if p["paid"] is True]
players_picks = {p["name"]: len(p["picks"]) for p in pool["players"]}

print(players_paid)
print(players_picks)

unpaid = [p["name"] for p in pool["players"] if not p["paid"]]
total_picks = sum([len(p["picks"]) for p in pool["players"]])

# print(unpaid, total_picks)

summary = {"unpaid": unpaid, "total_picks": total_picks}

with open("data/day23_summary.json", "w") as f: 
    json.dump(summary, f, indent=2) 

    
