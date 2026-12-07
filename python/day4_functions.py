runs_scored  = [5, 2, 7, 3, 0, 6, 4, 8, 1, 5]
runs_allowed = [3, 4, 2, 1, 2, 7, 5, 1, 4, 2]
opponents = ["BOS", "NYY", "BOS", "TB", "NYY", "TOR", "TB", "BAL", "NYY", "TOR"]

def game_result(scored, allowed):
    """Return "W", "L", or "T" for one game."""
    if scored > allowed:
        return "W"
    elif scored < allowed: 
        return "L"
    else:
        return "T"

def run_differential(scored_list, allowed_list):
    """Total runs scored minus total runs allowed."""
    diff = 0 
    for i in range(len(scored_list)): 
        diff += scored_list[i] - allowed_list[i]
    return diff 

def count_values(items):
    """Count how many times each value appears. Returns a dictionary."""
    counts = {}
    for item in items:
        counts[item] = counts.get(item, 0) + 1
    return counts

# 1. Build a list of results with a loop 
results = []
for i in range(len(runs_scored)):
    results.append(game_result(runs_scored[i], runs_allowed[i]))
print("Results:", results)

# 2. Use the functions
record = count_values(results) 
wins = record.get("W", 0)
losses = record.get("L", 0)
print(f"Record: {wins} - {losses}")
print(f"Win pct: {wins / len(results):.3f}")
print("Run differential:", run_differential(runs_scored, runs_allowed))

# 3. Games against each opponent, and unique opponents 
print("Games by opponent:", count_values(opponents))
print("Different opponents:", len(set(opponents)))

# 4. Best scoring game, with enumerate (game numbers start at 1) 
best_game = 0 
best_runs = 0 
for game_num, r in enumerate(runs_scored, start=1):
    if r > best_runs:
        best_game = game_num
        best_runs = r 
print(f"Most runs: {best_runs} in game {best_game}")

# mini challenge 1. 
def last_n(results, n):
    result = results[-n:]
    return result

# mini challenge 2
def longest_win_streak(results):
    best_streak = 0
    current_streak = 0 
    for result in results:
        if result == "W":
            current_streak += 1
            if current_streak > best_streak:
                best_streak = current_streak
        else:
            current_streak = 0
    return best_streak

print(longest_win_streak(results))
            
