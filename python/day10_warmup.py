def drives_to_score(drives, target):
    i = 0          # START: position in the list
    total = 0      # START: running points
    while i < len(drives) and total < target:      # KEEP GOING: still drives left AND haven't reached target yet
        total += drives[i]        # WORK: add the item at this position (item, not position)
        i += 1                # STEP
    if total >= target:       # after the loop: WHY did it stop?
        return i
    return None

drives = [0, 3, 0, 7, 0, 7, 3]
print(drives_to_score(drives, 10))   # expect 4
print(drives_to_score(drives, 30))   # expect None (only 20 points total)
print(drives_to_score(drives, 0))    # expect 0 (already there before any drive)

def plays_left(clock, per_play):
    seconds = clock
    plays = 0
    while seconds > 0: 
        plays += 1
        seconds = seconds - per_play
    return plays

print(plays_left(40, 6))    # expect 7
print(plays_left(30, 10))   # expect 3
print(plays_left(0, 5))     # expect 0

rows = [
    {"team": "NE",  "div": "AFC East",  "pf": 490},
    {"team": "BUF", "div": "AFC East",  "pf": 481},
    {"team": "PIT", "div": "AFC North", "pf": 397},
    {"team": "BAL", "div": "AFC North", "pf": 424},
    {"team": "SEA", "div": "NFC West",  "pf": 483},
]

    # 1. guard: handle empty or bad input (often not needed) idts
    # 2. set up: the starting value (0, [], {}, or None) sets up a dictionary 
    # 3. loop: update it for each item; need to grab each division and then accumulate the points for each
    # 4. answer: return it: need to return the new dictionary built. 
def points_by_div(rows):
    total_pf = {}
    for row in rows:
        team_pf = row["div"]
        total_pf[team_pf] = total_pf.get(team_pf, 0) + row["pf"]
    return total_pf

print(points_by_div(rows))   # expect {'AFC East': 971, 'AFC North': 821, 'NFC West': 483}
print(points_by_div([]))     # expect {}
    