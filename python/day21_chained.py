teams = {
    "BUF": {"wins": 12, "losses": 5, "pf": 481, "pa": 365},
    "KC": {"wins": 6, "losses": 11, "pf": 362, "pa": 328},
    "NYJ": {"wins": 3, "losses": 14, "pf": 300, "pa": 503}
}
# function 

def per_game(row): 
    games = row["wins"] + row["losses"]
    return (row["pf"] / games), (row["pa"] / games) 

# ask 

team = input("Team code: ").strip().upper() 

# call 
if team not in teams:   
    print(f"{team} is not in the list")
else: 
    ppgf, ppga = per_game(teams[team])
    print(f"{team}: scored {ppgf:.1f}, allowed {ppga:.1f}")

# show 


