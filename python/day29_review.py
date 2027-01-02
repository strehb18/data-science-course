import requests 
import csv

url = "https://statsapi.mlb.com/api/v1/teams"
params =  {"sportId": 1, "season": 2025} 

response = requests.get(url, params= params)
data = response.json()
teams = data["teams"]

# print(len(teams))

american = [team["name"] for team in teams if team["league"]["name"] == "American League"]

# print(len(american))

# rows = [{"team": "GB", "wins": 9}, {"team": "SF", "wins": 12}]

# with open("data/day29_teams.csv", "w", newline="") as f:
#     writer = csv.DictWriter(f, fieldnames=["team", "wins"])
#     writer.writeheader()
#     writer.writerows(rows)

rows = [{"team": "SEA", "wins": 14}, {"team": "GB", "wins": 9}]

teams_12_more = {row["team"]: row["wins"] for row in rows if row["wins"] >= 12}

print(teams_12_more) 

def name_length(players):
    player_list = []
    for player in players:
        pass
    return player_list 

def first_loss(listnums):
    for week, l in enumerate(listnums, start=1):
        pass
    return week_number

def yards_per_person(example):
    counts = {}
    for player, yards in example:
        pass
    return counts 


example = [("Reed", 40), ("Vega", 30), ("Vega", 30)]

def most_yards(example):
    best = None
    best_yards = 0 
    total = {}
    for player, yards in example:
        total[player] = total.get(player, 0) + yards 
    for player, yards in total.items():
        if yards > best_yards:
            best = player
            best_yards = yards
    return best 

print(most_yards(example))   