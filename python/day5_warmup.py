# 1. Guard: What if the variable is empty? 
# 2. set up: what variable(s) do I need before the loop
# 3. loop: what happens to each item? 
# 4. answer: what do I return, and is it inside or after the loop? 

# 1. Counting(dictionary)
players = ["QB", "WR", "WR", "RB", "QB", "WR"]

def count_positions(players): 
    count_by_player = {}
    for player in players:
        count_by_player[player] = count_by_player.get(player, 0) + 1
    return count_by_player
print(count_positions(players))

# 2. Searching (return inside the loop) 
def first_big_play(yards, cutoff): 
    for play_number, y in enumerate(yards): 
        if y >= cutoff:
            return play_number  
    return -1      
print(first_big_play([4, 12, 3, 25, 31], 20))
print(first_big_play([4, 20, 31], 20))         
print(first_big_play([4, 12, 3], 20))   

# 3.  Totaling with pairs

def points_for(games, team):
    total = 0
    for t, pts in games:
        if team == t: 
            total += pts 
    return total 

print(points_for([("KC", 24), ("BUF", 31), ("KC", 17)], "KC"))    # 41
print(points_for([("KC", 24), ("BUF", 31), ("KC", 17)], "BUF"))   # 31

def count_by_league(teams):
    league_count = {}
    for team in teams:
        league = team["league"]["name"]
        league_count[league] = league_count.get(league, 0) + 1
    return league_count

def find_team(teams, abbr):
    for team_abbr in teams:
        if abbr == team_abbr["abbreviation"]:
            return team_abbr["name"]
    return None

win_pcts = {"KC": 0.647, "BUF": 0.618, "NYJ": 0.235}

def best_team(win_pcts):
    highest_wins = -1 
    team_most_wins = None
    for team, win in win_pcts.items():
        if win > highest_wins:
            highest_wins = win
            team_most_wins = team
    return team_most_wins
