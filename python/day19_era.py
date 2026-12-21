# 1. function that returns nothing

def to_outs(ip): 
    innings, remain_outs = ip.split(".")
    outs = int(innings) * 3 + int(remain_outs) 
    return outs 

# 2. Ask

pitcher = input("Pitcher: ")
innings = input("Innings: ")
er = int(input("Earned Runs: "))

# 3. call function to answer. 

outs = to_outs(innings) 

# 4. show the results 
if outs == 0:
    print(f"{pitcher}: no outs recorded, so there is no ERA")
else: 
    era = 27 * er / outs
    print(f"{pitcher}: {era:.2f} ERA in {innings} innings") 


