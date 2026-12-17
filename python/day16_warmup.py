# 1. setup: count per key that allows us to see the team that appears most often. the second shape is best so far 
# 1. the setup will be a dictionary counts = {} and most_picks = None and best_count = 0 as the team name will need to be returned
# 2. I will have to iterate through the full list. 

def most_picked(picks):
    counts = {}
    most_picks = None
    best_count = 0
    for pick in picks:
        counts[pick] = counts.get(pick, 0) + 1 
    for team, count in counts.items():
        if count > best_count:
            most_picks = team
            best_count = count
    return most_picks
          

print(most_picked(["KC", "BUF", "DEN", "BUF", "SEA"]))   # BUF
print(most_picked(["KC", "DEN", "DEN", "KC"]))           # KC (tie, KC came first)
print(most_picked([]))                                   # None

# {'KC': 1, 'BUF': 2, 'DEN': 1, 'SEA': 1}
# {'KC': 2, 'DEN': 2}