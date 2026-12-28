from stat_tools import passer_rating, ops, batting_avg 

def ask_int(question):
    while True:
        try:
            return int(input(question))
        except ValueError:
            print("Please type a whole number.")

while True: 
    choice = input("Choose 1 passer rating, 2 batting average, 3 OPS, or q quit: ").strip().lower() 
    if choice == "q":
        print("Bye")
        break 
    elif choice == "1":
        comp = ask_int("Completions: ")
        att = ask_int("Attempts: ")
        yds = ask_int("Yards: ")
        td = ask_int("Touchdowns: ")
        ints = ask_int("Interceptions: ")
        passer_rat = passer_rating(comp, att, yds, td, ints)
        if passer_rat is None: 
            print("Not enough attempts")
        else: 
            print(f"Passer Rating is {passer_rat:.1f}")
    elif choice == "2":
        hits = ask_int("Hits: ")
        at_bats = ask_int("At Bats: ")
        avg = batting_avg(hits, at_bats)
        if avg is None:
            print("Not enough at bats")
        else: 
            print(f"Average is {avg:.3f}")
    elif choice == "3":
        hits = ask_int("Hits: ")
        at_bats = ask_int("At Bats: ")
        walks = ask_int("Walks: ")
        hbp = ask_int("HBP: ")
        sac_flies = ask_int("Sac Flies: ")
        total_bases = ask_int("Total Bases: ")
        op = ops(hits, at_bats, walks, hbp, sac_flies, total_bases)
        if op is None: 
            print("Not enough at bats")
        else: 
            print(f"OPS is {op:.3f}")
    else:
        print("Invalid option: Please choose 1, 2, 3, or q")

