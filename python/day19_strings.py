date = "2025/09/07"
date = date.split("/") # returns ['2025', '09', '07'] 
date = "-".join(date)

print(date)

#1. no setup doing it right away no looping
#2. only the one item. 

def clean_money(text): 
    return float(text.replace("$", "").replace(",", "").strip())


print(clean_money("$129.99"))        # expect 129.99
print(clean_money(" $1,249.00 "))    # expect 1249.0

# 1. setup is none
# 2. only one item at a time 

def iso_date(text): 
    if "/" in text:
        month, day, year = text.split("/")
        return f"{year}-{month}-{day}"
    return text

print(iso_date("10/03/2025"))        # expect 2025-10-03
print(iso_date("2025-10-04"))        # expect 2025-10-04

# 1. need to setup each score sepeartely to be able to compare. Also need each team separate to return the name. 
# 2. only one item

def winner(line): 
    first, second = line.split(", ")
    team_a, score_a = first.split()
    team_b, score_b = second.split() 
    score_a = int(score_a)
    score_b = int(score_b) 
    if score_a > score_b:
        return team_a
    elif score_a < score_b:
        return team_b
    else: 
        return "TIE"



print(winner("KC 31, BUF 28"))       # expect KC
print(winner("GB 9, DAL 13"))        # expect DAL
print(winner("GB 40, DAL 40"))       # expect TIE

#1. no set ups 
#2. no other items 

def to_outs(ip): 
    innings, remain_outs = ip.split(".")
    outs = int(innings) * 3 + int(remain_outs) 
    return outs 

def to_innings(outs):
    innings = outs // 3 
    remain_outs = outs % 3 
    return f"{innings}.{remain_outs}"

print(to_outs("6.2"))       # expect 20
print(to_outs("7.0"))       # expect 21
print(to_innings(20))       # expect 6.2
print(to_innings(21))       # expect 7.0


