# Warmup 1 while loop 

# 1. Need to iterate through a string to find when the first "L" occurs, if it does at all, We return a number
# 2. Can stop when found

def first_loss_week(results):
    i = 0
    while i < len(results) and results[i] != "L":
        i += 1
    if i < len(results):
        return i + 1
    return None 

print(first_loss_week(["W", "W", "L", "W", "L"]))   # 3
print(first_loss_week(["W", "W"]))                   # None
print(first_loss_week([]))                            # None

# Warmup 2 while and for loop

# 1. This will return a single number. Sets up total_score = 0 (and i = 0 for the while)."
# 2. It can stop when found

def points_before_bad_game_for(scores, floor): 
    total_score = 0 
    for score in scores: 
        if score < floor:
            break
        total_score = total_score + score 
    return total_score
    

def points_before_bad_game_while(scores, floor):
    total_score = 0 
    i = 0 
    while i < len(scores) and scores[i] >= floor:
        total_score = total_score + scores[i]
        i += 1         
    return total_score
            
print(points_before_bad_game_for([24, 17, 31, 6, 28], 10))    # 72
print(points_before_bad_game_while([24, 17, 31, 6, 28], 10))  # 72
print(points_before_bad_game_while([24, 17], 10))             # 41 (no bad game)
print(points_before_bad_game_while([3, 40], 10))              # 0  (first game is bad)
print(points_before_bad_game_for([24, 17], 10))       # should be 41
print(points_before_bad_game_while([24, 10, 5], 10))  # should be 34            