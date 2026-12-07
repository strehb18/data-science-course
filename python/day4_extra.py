# 1. 
def count_wins(wins):
    w = 0
    for win in wins:
        if win == "W":
            w += 1
    return w

# 2. 
def max_runs(runs):
    if len(runs) == 0:
        return 0
    best = runs[0]
    for run in runs:
        if run > best:
            best = run
    return best

# 3. 
def double_digits(points):
    pts =[]
    for point in points:
        if point >= 10: 
            pts.append(point)
    return pts

# 4. 
def first_loss(results):
    for game_number, result in enumerate(results, start=1):
        if result == "L":
            return game_number
    return 0

# 5.
games = [("KC", "W"), ("BUF", "L"), ("KC", "L"), ("KC", "W"), ("BUF", "W"), ("DEN", "L")]

def wins_by_team(games):
    team_total = {}
    for team, result in games:
        if result == "W":
            team_total[team] = team_total.get(team, 0) + 1
    return team_total 

print(wins_by_team(games))

# 6. 
games = [("KC", 27), ("BUF", 31), ("KC", 17), ("BUF", 24), ("KC", 31)]

def avg_per_team(games):
    games_played = {}
    total_points = {}
    for team, points in games:
        total_points[team] = total_points.get(team, 0) + points
        games_played[team] = games_played.get(team, 0) + 1
    avg_team_score = {}
    for team in total_points:
        avg_team_score[team] = total_points.get(team) / games_played.get(team)
    return avg_team_score

print(avg_per_team(games))