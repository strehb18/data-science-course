teams = {
    "BUF": {"wins": 12, "losses": 5, "pf": 481, "pa": 365},
    "KC": {"wins": 6, "losses": 11, "pf": 362, "pa": 328},
    "NYJ": {"wins": 3, "losses": 14, "pf": 300, "pa": 503}
}

# function 
def team_stats(row):
    return row["wins"], row["losses"], row["pf"] - row["pa"] 
    
# Ask
team = input("Team code: ").strip().upper()

# Guard, Call the function, show 
if team not in teams:
    print(f"{team} is not in the list")
else:
    wins, losses, diff = team_stats(teams[team]) 
    print(f"{team}: {wins}-{losses}, point difference {diff}")

