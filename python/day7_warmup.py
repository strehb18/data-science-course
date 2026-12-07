rows = [
    {"team": "NE",  "div": "AFC East",  "pa": 320, "w": 14, "l": 3,  "clinched": "division"},
    {"team": "MIA", "div": "AFC East",  "pa": 424, "w": 7,  "l": 10, "clinched": None},
    {"team": "MIN", "div": "NFC North", "pa": 333, "w": 9,  "l": 8,  "clinched": None},
    {"team": "DET", "div": "NFC North", "pa": 413, "w": 9,  "l": 8,  "clinched": None},
    {"team": "GB",  "div": "NFC North", "pa": 360, "w": 9,  "l": 7,  "clinched": "wild card"},
]

# 1. return a dictionary
# 2. go through all items

def points_allowed_by_div(rows):
    points = {}
    for p in rows:
        div = p["div"]
        points[div] = points.get(div, 0) + p["pa"]
    return points      


print(points_allowed_by_div(rows))   # {'AFC East': 744, 'NFC North': 1106}
print(points_allowed_by_div([]))     # {}

# 1. returns a list, of team codes, only the ones that missed the playoffs
# 2. go through all items as you need the full list

def missed_but_winning(rows):
    teams = [] 
    for row in rows:
        if row["clinched"] is None and row["w"] > row["l"]: 
            teams.append(row["team"])
    return teams

print(missed_but_winning(rows))   # ['MIN', 'DET']
print(missed_but_winning([]))     # []
