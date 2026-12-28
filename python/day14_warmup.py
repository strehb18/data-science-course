# 1. I set up running_points to calculate the total points then i as the count of runs. 
# 2. I do not need to see every row

def first_week_over(points, limit):
    running_points = 0 
    i = 0
    while i < len(points) and running_points <= limit:
        running_points = running_points + points[i]
        i +=1
    if running_points > limit:
            return i 
    return None 

points = [20, 17, 31, 10]
print(first_week_over(points, 37))   # 3  (week 2 lands on exactly 37)
print(first_week_over(points, 68))   # 4  (the last week)
print(first_week_over(points, 78))   # None
print(first_week_over([], 10))       # None

# 1. set up tiers ={} to be an empty dictionary and tier=[] to be an empty list containing what tier it was
# 2. need to see all rows. 

def count_by_tier(rows):
    tiers = {}
    for row in rows: 
        if row["wins"] >= 12:
            tier = 'elite'
        elif row["wins"] >= 9:
            tier = 'winning'   
        else: 
            tier = 'losing'
        tiers[tier] = tiers.get(tier, 0) + 1    
    return tiers
        
rows = [{"team": "JAX", "wins": 13}, {"team": "KC", "wins": 6},
        {"team": "GB", "wins": 9}, {"team": "LAR", "wins": 12},
        {"team": "CAR", "wins": 8}, {"team": "NYJ", "wins": 3}]
print(count_by_tier(rows))   # {'elite': 2, 'losing': 3, 'winning': 1}
print(count_by_tier([]))     # {}