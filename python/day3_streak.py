results = "WWLWWWLWLWWLWWWWL"
wins = 0                  

for game in results:
    if game == "W":
        wins = wins + 1

games = len(results) 
print(f"Record: {wins}-{games - wins}, win pct {wins / games:.3f}")

results = "WWLWWWLWLWWLWWWWL"
current_streak = 0
best_streak = 0

for game in results:
    if game == "W":
        current_streak = current_streak + 1
        if current_streak > best_streak:
            best_streak = current_streak
    else:
        current_streak = 0

print(f"Longest win streak: {best_streak}")

