rows = [
    {"team": "SEA", "wins": 14, "pf": 483},
    {"team": "LAR", "wins": 12, "pf": 518},
    {"team": "SF",  "wins": 12, "pf": 437},
    {"team": "ARI", "wins": 3,  "pf": 355},
    {"team": "CHI", "wins": 11, "pf": 441},
    {"team": "GB",  "wins": 9,  "pf": 391},
    {"team": "MIN", "wins": 9,  "pf": 344},
    {"team": "DET", "wins": 9,  "pf": 481}
]

# Minimum wins: 12
# 3 teams: LAR, SEA, SF
# Average points: 479.3

# Minimum wins: 15
# No teams with 15 or more wins

#  Ask for the number and convert it.
#  Make a list called kept that holds the whole rows that qualify.
#  Add the guard: what if kept is empty?
#  Pull the names and the points out of kept.
#  Print. Reminder from Monday: ", ".join(names) glues a list of names together.

min_wins = int(input("Minimum wins: "))

kept = [row for row in rows if row["wins"] >= min_wins] 

# [{'team': 'SEA', 'wins': 14, 'pf': 483}, {'team': 'LAR', 'wins': 12, 'pf': 518}, {'team': 'SF', 'wins': 12, 'pf': 437}]

if len(kept) == 0: 
    print(f"No teams with {min_wins} or more wins")   
else:
    teams = ", ".join(sorted([k["team"] for k in kept]))
    points = sum([k["pf"] for k in kept]) / len(kept) 
    team_number = len(kept)
    print(f"{team_number} teams: {teams}")
    print(f"Average points: {points:.1f}") 



