import csv
from day22_tools import to_number
import json 

# city = "Tampa"
# temp = 81
# print("temp in " + city)       # line 1
# print(f"{city} temp: {temp}")

# top = [row for row in hitters if row["hr"] >= 40]

# with open("data/top.csv", "w", newline="") as f:
#     writer = csv.DictWriter(f, fieldnames=["name", "hr"])
#     writer.writeheader()
#     writer.writerows(top)

def load_rows(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f))

# print(len(load_rows("data/nfl_2025.csv")))
# print(len(load_rows("data/tailgate.csv")))

def load_teams(path):
    rows = load_rows(path) 
    return [{"team": row["team"], "conf": row["conf"], "losses": int(row["losses"]), "pa": int(row["pa"])} for row in rows]

teams = load_teams("data/nfl_2025.csv")

# A3
total_losses = [row["losses"] for row in teams] 
total_pa = [row["pa"] for row in teams]
afc_five_losses = [row["team"] for row in teams if row["conf"] == 'AFC' and row["losses"] <= 5]

# print(sum(total_losses))
# print(sum(total_pa)) 
# print(afc_five_losses)

# A4
pa_under_320 = [{"team": row["team"], "pa": row["pa"]} for row in teams if row["pa"] < 320]

# with open("data/day24_defense.csv", "w", newline="") as f:
#     writer = csv.DictWriter(f, fieldnames=["team", "pa"])
#     writer.writeheader()
#     writer.writerows(pa_under_320) 
    
# defense = load_rows("data/day24_defense.csv")

# print(defense[0])

# A5 

# tailgate = load_rows("data/tailgate.csv") 

# # print(tailgate)

# costs = [to_number(row["cost"]) for row in tailgate]
# clean_costs = [row for row in costs if row is not None]

# # print(clean_costs)

# print(f"{len(costs)} items read, {len(clean_costs)} used, {len(costs) - len(clean_costs)} skipped")
# print(f"Total: ${sum(clean_costs):,.2f}")

# # A6

# with open("data/day24_defense.txt", "w") as f: 
#     for team in pa_under_320: 
#         f.write(team["team"] + "\n")

# with open("data/day24_defense.txt") as f: 
#     codes = [team.strip() for team in f]

# print(codes) 
# print(len(codes))

# B2 
with open("data/fantasy.json") as f:
    league = json.load(f) 

manager_list = league["managers"]

# print(managers)
winning_managers = [m["name"] for m in manager_list if m["record"]["wins"] > m["record"]["losses"]]

# print(winning_managers)

# B3
wins_dict = {m["name"]: m["record"]["wins"] for m in manager_list}
wins_list_dict = [{"name": m["name"], "wins": m["record"]["wins"]} for m in manager_list] 

# print(wins_dict)
# print(wins_list_dict)

# B4 

ann = manager_list[0] 
ann_roster = ann["roster"]
ann_points_list = [a["points"] for a in ann_roster]

#print(ann_roster)
# print(sum(ann_points_list))

roster_points = {m["name"]: sum([r["points"] for r in m["roster"]]) for m in manager_list}

# print(roster_points)

# B5
result = {"league": league["league"], "points": roster_points}

# print(result)

with open("data/day24_points.json", "w") as f: 
    json.dump(result, f, indent=2)

with open("data/day24_points.json") as f:
    check = json.load(f)

# cara_points = check["points"]["Cara"]
# print(cara_points)

# B6 
qbs = []
for m in manager_list:
    for r in m["roster"]:
        if r["pos"] == 'QB':
            qbs.append(r["player"])

print(qbs)
