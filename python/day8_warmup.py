rows = [
    {"team": "KC",  "conf": "AFC", "pf": 380, "pa": 310, "clinched": "y"},
    {"team": "BUF", "conf": "AFC", "pf": 420, "pa": 330, "clinched": "z"},
    {"team": "NYJ", "conf": "AFC", "pf": 290, "pa": 400, "clinched": None},
    {"team": "PHI", "conf": "NFC", "pf": 405, "pa": 300, "clinched": "z"},
    {"team": "DAL", "conf": "NFC", "pf": 350, "pa": 390, "clinched": None},
]

# 1. step 2 sets up a dictionary returned 
# 2.all rows to be viewed

def playoff_teams_by_conf(rows):
    playoff_teams = {}
    for row in rows:
        if row["clinched"] is not None:
            conf = row["conf"]
            playoff_teams[conf] = playoff_teams.get(conf, 0) + 1
    return playoff_teams 

print(playoff_teams_by_conf(rows))   # {'AFC': 2, 'NFC': 1}
print(playoff_teams_by_conf([]))     # {}

# 1. this returns a single value for the average of the teams included
# 2. all rows to be viewed

def avg_points_for(rows):
    if len(rows) == 0:
        rows = None
    points = 0
    teams = len(rows)
    for row in rows: 
        points = (points + row["pf"])
    return round(points / teams, 1)

print(avg_points_for(rows))      # 369.0
print(avg_points_for(rows[:3]))  # 363.3
print(avg_points_for([]))        # None