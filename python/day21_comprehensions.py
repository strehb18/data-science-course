rows = [
    {"team": "NE",  "wins": 14, "pf": 490, "pa": 320},
    {"team": "BUF", "wins": 12, "pf": 481, "pa": 365},
    {"team": "MIA", "wins": 7,  "pf": 347, "pa": 424},
    {"team": "NYJ", "wins": 3,  "pf": 300, "pa": 503}
]

halves = []
for y in [40, 25, 60]:
    halves.append(y / 2)

halves = [(y / 2) for y in [40, 25, 60]] 

def point_diff(row):
    return row["pf"] - row["pa"]

diff = [point_diff(row) for row in rows] 

new_list = [f"{row['team']}: {row['wins']} wins" for row in rows] 

def big_orders(amounts, minimum):
    return [float(a.strip().replace("$", "").replace(",", "")) for a in amounts if float(a.strip().replace("$", "").replace(",", "")) >= minimum ]
    
amounts = ["$129.99", " $1,249.00 ", "$32.00", "$100.00"]
print(big_orders(amounts, 100))     # expect [129.99, 1249.0, 100.0]

def avg_points(rows, n): 
    # 1. Collect pf for the teams that qualify
    pf_total = [row["pf"] for row in rows if row["wins"] >= n]
    
    # 2. Guard: nothing collected?
    if len(pf_total) == 0:
        return None
    
    # 3. Return the average
    return sum(pf_total) / len(pf_total) 

print(avg_points(rows, 12))     # expect 485.5
print(avg_points(rows, 15))     # expect None 

diffs = {row["team"]: point_diff(row) for row in rows} 

print(diffs)

{'NE': 170, 'BUF': 116, 'MIA': -77, 'NYJ': -203}

pos_diffs = {row["team"]: point_diff(row) for row in rows if point_diff(row) >= 0} 

print(pos_diffs)

def count_teams(codes):
    return len({t.strip().upper() for t in codes})

print(count_teams(["KC ", "kc", "BUF", " Buf", "GB"])) 


