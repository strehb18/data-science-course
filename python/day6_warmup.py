teams = [
    {"name": "Bills",   "info": {"conf": "AFC", "div": "East"}},
    {"name": "Eagles",  "info": {"conf": "NFC", "div": "East"}},
    {"name": "Broncos", "info": {"conf": "AFC", "div": "West"}},
]

def count_by_conference(teams):
    count = {}
    for team in teams:
        conf = team["info"]["conf"]
        count[conf] = count.get(conf, 0) + 1
    return count 

# warmup 2. 1.  best_offense(points). points is a dictionary of team code to points scored. Return the code of the team that scored the most, or None if the dictionary is empty.

points = {"NE": 490, "LAR": 518, "SEA": 483}

def best_offense(points):
    best_team = None
    best_points = 0 
    for team, total_points in points.items():
        if best_points < total_points:
            best_points = total_points
            best_team = team
    return best_team 


print(best_offense(points))   # LAR
print(best_offense({}))   # None 