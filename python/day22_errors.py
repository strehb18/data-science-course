import statistics as st 
from day22_tools import per_game, clean_money

pf = [474, 404, 466, 284]

print([per_game(t) for t in pf])
print(st.median(pf))

#E3 

def to_number(text): 
    try: 
        return clean_money(text) 
    except ValueError:
        return None 

print(to_number(" $1,000 "))     # expect 1000.0
print(to_number("n/a"))          # expect None
print(to_number(""))             # expect None

wins = {"KC": 6, "BUF": 12}

def get_wins(lookup, code):
    try:
        return lookup[code]
    except:
        return "not found"

print(get_wins(wins, "KC"))