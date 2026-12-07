# Day 3: control flow with real 2024 numbers
# Part 1: label Joe Burrow's 2024 season (tiers are our own cutoffs)
player = "Joe Burrow"
pass_yds = 4918
pass_tds = 43 
interceptions = 9 
games = 17

yds_per_game = pass_yds / games
print(f"{player}: {yds_per_game:.1f} yards per game")

if interceptions ==0:
    print(f"{player} threw no interceptions")
else:
    td_int_ratio = pass_tds / interceptions
    if td_int_ratio >= 4:
        tier = "elite"
    elif td_int_ratio >= 2.5:
        tier = "good"
    elif td_int_ratio >= 1.5:
        tier = "average"
    else:
        tier = "struggling"
    print(f"TD-to_INT ratio: {td_int_ratio:.2f} ({tier})")

# Part 2: every third out ends an inning
print("--- Outs ---")
for out in range(1, 28): 
    if out % 3 == 0:
        print(f"Out {out}: end of inning {out // 3}")

# Part 3: ask for a team's wins and label the record (assume no ties)
print("--- Your Teams ---")
wins_text = input("Enter a team's wins (0-17): ")
while not wins_text.isdigit() or int(wins_text) > 17:
    wins_text = input("Please enter a whole number from 0 to 17: ")

wins = int(wins_text)
losses = 17 - wins
win_pct = wins / 17

if wins >= 13:
    label = "Super Bowl contender"
elif wins >= 10:
    label = "playoff team"
elif wins >= 7:
    label = "in the hunt"
else:
    label = "rebuilding"

print(f"{wins}-{losses} ({win_pct:.3f}): {label}")
