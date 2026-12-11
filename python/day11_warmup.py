# 1. guard: handle empty or bad input (often not needed)
    # 2. set up: the starting value (0, [], {}, or None)
    # 3. loop: update it for each item
    # 4. answer: return it

# while 
# 1. Start
# 2. Keep Going Condition
# 3. Work 
# 4. Step 

# 1. Step 2 will return a single value
# 2. Can stop when condition met

def first_big_game(scores, cutoff):
    i = 0  # start
    while i < len(scores) and cutoff > scores[i]: # keep going
        i += 1
    if i < len(scores):
        return i + 1
    return None    

        
print(first_big_game([17, 24, 31, 13, 38], 30))   # 3
print(first_big_game([17, 24, 31, 13, 38], 40))   # None
print(first_big_game([], 30))                     # None

# 1. step 2 will return a dictionary of total wins per conference for teams that missed the playoffs
# 2. I will have to go through all the rows

def wins_by_conf(rows):
    conf_wins = {}
    for row in rows: 
        if row["clinched"] is None:
            conf = row["conf"]
            conf_wins[conf] = conf_wins.get(conf, 0) + row["wins"]
    return conf_wins

rows = [
    {"team": "MIN", "conf": "NFC", "wins": 9,  "clinched": None},
    {"team": "BAL", "conf": "AFC", "wins": 8,  "clinched": None},
    {"team": "SEA", "conf": "NFC", "wins": 14, "clinched": "division"},
    {"team": "IND", "conf": "AFC", "wins": 8,  "clinched": None},
    {"team": "DET", "conf": "NFC", "wins": 9,  "clinched": None},
]
print(wins_by_conf(rows))   # {'NFC': 18, 'AFC': 16}