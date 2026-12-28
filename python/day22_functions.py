rows = [
    {"team": "JAX", "wins": 13, "pf": 474, "pa": 336},
    {"team": "HOU", "wins": 12, "pf": 404, "pa": 295},
    {"team": "IND", "wins": 8,  "pf": 466, "pa": 412},
    {"team": "TEN", "wins": 3,  "pf": 284, "pa": 478}
]
# p3 

def per_game(total, games=17):
    return round(total / games, 1) 

print(per_game(474))              # expect 27.9
print(per_game(40, games=2))      # expect 20.0   
    # return total divided by games round to 1 

#p4 
def point_diff(row):
    return row["pf"] - row["pa"]

def best_diff(rows):
    best = rows[0] 
    for row in rows:         
        if point_diff(row) > point_diff(best): 
            best = row 
    return best["team"] 

    # team code of each team with best point diff. Write helper point_diff(row) first and call it inside best_diff

# p5

def clean_money(text): 
    return float(text.replace("$", "").replace(",", "").strip())

def total_money(amounts):
    return sum([clean_money(a) for a in amounts]) 

print(total_money(["$129.99", " $1,249.00 ", "$32.00"]))     # expect 1410.99

# return the total of a list. Use clean_money as a helper. 

afc = [{"team": "JAX", "wins": 13}, {"team": "HOU", "wins": 12}, {"team": "IND", "wins": 8}]
nfc = [{"team": "CAR", "wins": 8}, {"team": "NO", "wins": 6}]

def count_winning(teams):
    return len([row for row in teams if row["wins"] >= 9])

print(count_winning(nfc))

a = [{"team": "JAX", "wins": 13}, {"team": "HOU", "wins": 12}, {"team": "TEN", "wins": 3}]
b = [{"team": "TEN", "wins": 3}, {"team": "JAX", "wins": 13}, {"team": "HOU", "wins": 12}]

def most_wins(rows):
    best = rows[0]
    for row in rows:
        if row["wins"] > best["wins"]:
            best = row
    return best["team"]

print(most_wins(a))
print(most_wins(b))


teams = ["kc", "buf"]
print([t.upper() for t in teams])
print(len(teams))

def average(nums):
    if len(nums) == 0:
        return None 
    return sum(nums) / len(nums)