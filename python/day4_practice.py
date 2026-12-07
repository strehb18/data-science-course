hr = [12, 31, 8, 22, 40, 15]
hr_20 = []
count = 0 
for h in hr:
    if h >= 20:
        hr_20.append(h)
        count += 1
print(hr_20, count)

def average_yards(yards):
    if len(yards) == 0:       # 1. edge case first, before the loop
        return 0
    yds = 0                   # 2. set up the accumulator
    for yard in yards:        # 3. loop: only add, nothing else
        yds += yard
    return yds / len(yards)   # 4. after the loop: divide once

print(average_yards([45, 112, 87]))   # 81.333...
print(average_yards([]))              # 0
print(average_yards([-4, 2]))         # -1.0

def team_totals(games):
    counts = {}
    for team, _ in games:     # unpack each tuple
        counts[team] = counts.get(team, 0) + 1
    return counts
a


winners = ["KC", "BUF", "KC", "BAL", "KC", "BUF"]

counts = {}
for t in winners:
    if t in counts:
        counts[t] += 1          # seen before: add one
    else:
        counts[t] = 1           # first time: start at one
print(counts) 