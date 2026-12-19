# 1. step two will need to set up a way to collect the name of the division. div = None, points = 0 as a way to collect hte points to compare to
# 2. I will have to see every result

def best_division(totals):
    div = None
    points = 0 
    for d, t in totals.items(): 
        if t > points:
            points = t
            div = d
    return div



totals = {"AFC East": 1618, "AFC North": 1514, "NFC West": 1793, "NFC South": 1350}

print(best_division(totals))   # expect NFC West
print(best_division({}))       # expect None

# 1. setup will be a team name and points allowed total for the lowest team, best so far
# 2. I will have to go through all items

def fewest_allowed(rows): 
    if len(rows) == 0:
        return None
    low_team = rows[0]["team"]
    low_pa = rows[0]["pa"]
    for row in rows: 
        if low_pa > row["pa"]:
            low_pa = row["pa"] 
            low_team = row["team"]
    return low_team



rows = [{"team": "HOU", "pa": 295}, {"team": "DEN", "pa": 311},
        {"team": "SEA", "pa": 292}, {"team": "LAC", "pa": 340}]
print(fewest_allowed(rows))   # expect SEA
print(fewest_allowed([{"team": "HOU", "pa": 280}, {"team": "DEN", "pa": 311}]))   # expect HOU
print(fewest_allowed([]))     # expect None

def total_wins(rows):
    total = 0
    for row in rows:
        total += row
    return total

print(total_wins([14, 12, 7]))

rows = [("AFC", 490), ("NFC", 483), ("AFC", 481), ("NFC", 518)]
best = {}
for conf, pf in rows:
    if conf not in best or pf > best[conf]:
        best[conf] = pf
print(best)

# 1. set up is an empty dictionary to fill with each result. 
# 2. must go through all tuples

def wins_by_player(picks): 
    total = {}
    for player, pick in picks:
        if pick == 'W':
            total[player] = total.get(player, 0) + 1
    return total

picks = [("Ann", "L"), ("Ben", "W"), ("Cara", "W"), ("Ann", "W"), ("Ben", "W"), ("Cara", "W"),
         ("Ann", "W"), ("Ben", "L"), ("Cara", "W"), ("Ann", "W"), ("Ben", "L"), ("Cara", None)]
print(wins_by_player(picks))   # expect Ann 3, Ben 2, Cara 3 (order may differ)
print(wins_by_player([]))      # expect {}

# 1. Set up: w = 0 as the running count of wins and i = 0 as the sub for running count of weeks. 
# 2. this can stop when found

def game_to_reach(results, needed):
    w = 0
    i = 0 
    while i < len(results) and w < needed:
        if results[i] == "W":
            w += 1 
        i += 1 
    if w >= needed:
        return i
    return None 

results = ["W", "L", "W", "W", "L", "W"]
print(game_to_reach(results, 3))   # expect 4
print(game_to_reach(results, 4))   # expect 6
print(game_to_reach(results, 5))   # expect None


count = 0
for w in [10, 7, 12, 9]:
    if w >= 10:
        count += 1
    print(count)