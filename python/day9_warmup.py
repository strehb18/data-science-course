rows = [
    {"team": "KC",  "conf": "AFC", "pf": 380},
    {"team": "BUF", "conf": "AFC", "pf": 420},
    {"team": "NYJ", "conf": "AFC", "pf": 290},
    {"team": "PHI", "conf": "NFC", "pf": 405},
    {"team": "DAL", "conf": "NFC", "pf": 350},
]
weekly = [1, 1, 0, 1, 0, 1, 1]   # 1 = won that week, 0 = lost

def weeks_to_reach(results, target):
    wins = 0 
    weeks = 0 
    while weeks < len(results) and wins < target: 
        wins = wins + results[weeks]
        weeks += 1
    if wins >= target:
        return weeks
    else: 
        return None 
        
print(weeks_to_reach(weekly, 4))    # 6
print(weeks_to_reach(weekly, 10))   # None
print(weeks_to_reach(weekly, 0))    # 0

# 1. Sets up a return of a highest and lowest, both starting at first rows 'pf'
# 2. must see all results to find greatest difference

def points_range(rows):
    if len(rows) == 0:
        return None
    highest = rows[0]["pf"]
    lowest = rows[0]["pf"] 
    for row in rows:
        if highest < row["pf"]:
             highest = row["pf"]
        if lowest > row["pf"]:
             lowest = row["pf"] 
    return highest - lowest

print(points_range(rows))       # 130
print(points_range(rows[:2]))   # 40
print(points_range([]))         # None