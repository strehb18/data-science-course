# def avg_without_lowest(scores): 
#     if len(scores) < 2: 
#         return None
#     else: 
#         keep = sorted(scores)[1:]
#         return sum(keep) / len(keep)

# print(avg_without_lowest([24, 10, 31, 17]))   # expect 24.0
# print(avg_without_lowest([20]))               # expect None

# def low_high(scores):
#     return min(scores), max(scores)

# scores = [24, 10, 31, 17]
# low, high = low_high(scores)
# print(low, high)

# # set up empty list. need full loop. 
# def count_teams(codes):
#     teams = set()
#     for team in codes: 
#         teams.add(team.strip().upper())
#     return len(teams)

# print(count_teams(["KC ", "kc", "BUF", " Buf", "GB"]))   # expect 3

# north = {
#     "CHI": {"wins": 11, "losses": 6},
#     "DET": {"wins": 9, "losses": 8}
# }

# print(f"CHI: {north['CHI']['wins']}-{north['CHI']['losses']}")

# # 1. setup teams as an empty list. 
# # 2. need to see all items. 

# def teams_with_at_least(wins, n): 
#     teams = []
#     for team, w in wins.items(): 
#         if w >= n:
#             teams.append(team)
#     return sorted(teams)


# wins = {"NE": 14, "BUF": 12, "MIA": 7, "NYJ": 3}
# print(teams_with_at_least(wins, 12))     # expect ['BUF', 'NE']
# print(teams_with_at_least(wins, 15))     # expect []

def teams_by_division(rows):
    teams_div = {}
    for row in rows: 
        d = row["div"]
        if d not in teams_div:
            teams_div[d] = []
        teams_div[d].append(row["team"])
    return teams_div

    
rows = [
    {"team": "CHI", "div": "NFC North"},
    {"team": "NE",  "div": "AFC East"},
    {"team": "GB",  "div": "NFC North"},
    {"team": "BUF", "div": "AFC East"}
]
print(teams_by_division(rows))
# expect {'NFC North': ['CHI', 'GB'], 'AFC East': ['NE', 'BUF']}