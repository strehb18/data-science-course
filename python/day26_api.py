import requests
import csv

url = "https://statsapi.mlb.com/api/v1/teams"
params = {"sportId": 1}

response = requests.get(url, params=params, timeout=10)
# print(response.status_code)     # 200

data = response.json()
teams = data["teams"]
# print(len(data["teams"]))       # 30

# The rule: a dictionary takes a key, and a list takes a number or a loop
# B2 
nl_central = sorted([team["abbreviation"] for team in teams if team["division"]["name"] == "National League Central"])

# print(nl_central)
# B3 

abbr_by_id = {team["id"]: team["abbreviation"] for team in teams}

# print(abbr_by_id[147])

# B4 

# counts = {}
# for team in teams: 
#     if team["league"]["name"] == "National League":
#         league = "NL"
#     elif team["league"]["name"] == "American League":
#         league = "AL"
#     else: 
#         league = "error"
#     counts[league] = counts.get(league, 0) + 1 

# B4 cleaner version 

counts = {}
for team in teams: 
    league = team["league"]["name"]
    counts[league] = counts.get(league, 0) + 1 

# print(counts)

# B5 

abbr_before_1890 = sorted([team["abbreviation"] for team in teams if int(team["firstYearOfPlay"]) < 1890])

# print(abbr_before_1890)

# FROM API TO CSV 

# D1 
BASE = "https://statsapi.mlb.com/api/v1"

def get_json(url, params=None):
    """Return the data from an API address, or stop with an error."""
    response = requests.get(url, params=params, timeout=10)
    response.raise_for_status()
    return response.json()

def load_standings(season):
    """Returns a list with one dict per team"""
    data = get_json(BASE + "/standings", {"leagueId": "103,104", "season": season})
    rows = []
    for record in data["records"]: 
        for t in record["teamRecords"]:
            rows.append({"team": t["team"]["name"], 
                        "wins": int(t["wins"]), 
                        "losses": int(t["losses"]), 
                        "rs": int(t["runsScored"]), 
                        "ra": int(t["runsAllowed"])})
    return rows 

rows_2025 = load_standings(2025) 

# print(len(rows))
# print(rows)
# print(sum([row["wins"] for row in rows]))
# print(sum([row["losses"] for row in rows]))

# D2 

def best_run_diff(rows):
    if len(rows) == 0: 
        return None
    best = rows[0]
    for row in rows: 
        if row["rs"] - row["ra"] > best["rs"] - best["ra"]:
            best = row
    return best

best = best_run_diff(rows_2025)

# print(best["team"])
# print(best["rs"]- best["ra"])

# D3

with open("data/mlb_2025.csv", "w", newline="") as f: 
    writer = csv.DictWriter(f, fieldnames=["team", "wins", "losses", "rs", "ra"])
    writer.writeheader()
    writer.writerows(rows_2025)


with open("data/mlb_2025.csv", newline="") as f:
    check = list(csv.DictReader(f))

# print(len(check))
# print(type(check[0]["wins"]))

# D4 

rows_2026 = load_standings(2026) 

best_2026 = best_run_diff(rows_2026)

# print(best_2026["team"], best_2026["rs"]- best_2026["ra"])
# print(sum([row["wins"] for row in rows_2026]), sum([row["losses"] for row in rows_2026]))
# print(162 * 30 / 2) 

no_162 = [team["team"] for team in rows_2026 if team["wins"] + team["losses"] != 162]

# print(no_162)

# D5

try: 
    data = get_json(BASE + "/teamz")
    print(data)
except requests.exceptions.RequestException as error:
    print("Could not get the data", error)