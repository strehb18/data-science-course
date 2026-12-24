def per_game(total, games=17):
    return round(total / games, 1) 


def clean_money(text): 
    return float(text.replace("$", "").replace(",", "").strip())

def point_diff(row):
    return row["pf"] - row["pa"]

def to_number(text): 
    try: 
        return clean_money(text) 
    except ValueError:
        return None 

if __name__ == "__main__":
    print(per_game(474))
    print(point_diff({"team": "JAX", "pf": 474, "pa": 336})) 
    print(clean_money(" $1,249.00 "))

# Add one test print for each, under the if __name__ line. Run it and check the three prints.