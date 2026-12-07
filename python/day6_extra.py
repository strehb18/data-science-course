standings = [
    {"team": "NE",  "conf": "AFC", "w": 14, "l": 3,  "pf": 490, "pa": 320},
    {"team": "BUF", "conf": "AFC", "w": 12, "l": 5,  "pf": 481, "pa": 365},
    {"team": "NYJ", "conf": "AFC", "w": 3,  "l": 14, "pf": 300, "pa": 503},
    {"team": "KC",  "conf": "AFC", "w": 6,  "l": 11, "pf": 362, "pa": 328},
    {"team": "SEA", "conf": "NFC", "w": 14, "l": 3,  "pf": 483, "pa": 292},
    {"team": "LAR", "conf": "NFC", "w": 12, "l": 5,  "pf": 518, "pa": 346},
    {"team": "ARI", "conf": "NFC", "w": 3,  "l": 14, "pf": 355, "pa": 488},
]

# 1. Should return a number, the total
# 2. I have to see every row. 

def total_wins(standings):
    win_total = 0 # the total wins cannot be negative so I can use 0 and be safe. Keeping it as a number. 
    for win in standings:
        wins = win["w"]
        win_total = win_total + wins
    return win_total

print(total_wins(standings))   # 64
print(total_wins([]))          # 0
        
# 1. this returns a team name, so all "team" that have "w" > "l"
# 2. I have to see every row to find all teams

def winning_teams(standings):
    teams = [] # this needs none as 0 is for numbers and this will be a list names. 
    for t in standings: 
        if t["w"] > t["l"]:
            teams.append(t["team"])
    return teams

print(winning_teams(standings))   # ['NE', 'BUF', 'SEA', 'LAR']
print(winning_teams([]))          # []

# 1. This returns a single team name. 
# 2. I do not have to see every row. It can end when the first is found. 

def first_negative_diff(standings):
    for t in standings:
        if t["pf"] < t["pa"]:
            return t["team"]
    return None   

print(first_negative_diff(standings))       # NYJ
print(first_negative_diff(standings[:2]))   # None  (only NE and BUF)

# 1. This returns a dictionary. Paired items.
# 2. I need to go through all items. 

def points_by_conf(standings):
    results ={}
    for row in standings:
        conf = row["conf"]
        results[conf] = results.get(conf, 0) + row["pf"]
    return results

print(points_by_conf(standings))   # {'AFC': 1633, 'NFC': 1356}
print(points_by_conf([]))          # {}

# 1. This returns a single name value 
# 2. I do have to go through every row. Otherwise i won't know what is last. 

def worst_defense(standings): 
    worst_points = 0
    worst_team = None
    for row in standings: 
        if worst_points < row["pa"]:
            worst_points = row["pa"]
            worst_team = row["team"]
    return worst_team

print(worst_defense(standings))   # NYJ
print(worst_defense([]))          # None

# 1. returns a dictionary containing the best point differential. 
# 2. Have to go through each row

def diff_leader_by_conf(standings):
    best_team = {}
    best_diff = {}
    for row in standings:
        conf = row["conf"]
        diff = row["pf"] - row["pa"]
        if conf not in best_diff or diff > best_diff[conf]: 
            best_team[conf] = row["team"]
            best_diff[conf] = diff
    return best_team

print(diff_leader_by_conf(standings))                         # {'AFC': 'NE', 'NFC': 'SEA'}
print(diff_leader_by_conf([standings[2], standings[6]])) 



