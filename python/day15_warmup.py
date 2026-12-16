# 1. setting up i=0 for number of weeks and losses=0 to tally losses. 
# 2. I can stop when found

def games_to_losses(results, n):
    i = 0 
    losses = 0 
    while i < len(results) and losses < n:
        if results[i] == 'L':
            losses = losses + 1
        i += 1
    if losses >= n:
        return i 
    return None


print(games_to_losses(["W", "L", "W", "L", "L"], 2))  # 4
print(games_to_losses(["L", "L"], 2))                 # 2
print(games_to_losses(["W", "L"], 2))                 # None