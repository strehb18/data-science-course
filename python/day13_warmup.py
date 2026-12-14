# 1. sets up i = 0 and wins = 0 
# 2. you do not have to see every row. 

def weeks_to_target(w, target):
    i = 0 
    wins = 0 
    while i < len(w) and wins < target: 
        wins = wins + w[i]
        i += 1        
    if wins >= target: 
        return i 
    return None
    


w = [1, 1, 0, 1, 1, 1, 0, 1]
print(weeks_to_target(w, 5))    # 6
print(weeks_to_target(w, 10))   # None (only 6 wins all year)
print(weeks_to_target(w, 0))    # 0 (already there before week 1)
print(weeks_to_target([], 3))   # None   
print(weeks_to_target(w, 6))    # should be 8

# 1. wins = 0 is set up 
# 2. I do not need to see all results

def wins_before_first_loss(results):
    wins = 0 
    for r in results:
        if r == "L":
            break
        wins += 1
    return wins 

print(wins_before_first_loss(["W", "W", "L", "W"]))   # 2
print(wins_before_first_loss(["W", "W"]))             # 2 (no loss)
print(wins_before_first_loss(["L", "W"]))             # 0
print(wins_before_first_loss([]))                     # 0    

