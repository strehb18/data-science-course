# step 1 create batting_avg, ops, and passer_rating

def batting_avg(hits, at_bats): 
    if at_bats == 0: 
        return None
    return hits / at_bats 

def ops(hits, at_bats, walks, hbp, sac_flies, total_bases):
    if at_bats == 0: 
        return None 
    on_base = (hits + walks + hbp) / (at_bats + walks + hbp + sac_flies)
    slugging = total_bases / at_bats 
    return on_base + slugging 

# step 2 create limit and passer_rating

def limit(value): 
    return max(0, min(value, 2.375)) 

def passer_rating(comp, att, yds, td, ints): 
    if att == 0: 
        return None
    a = limit((comp / att - 0.3) * 5)
    b = limit((yds / att - 3) * 0.25)
    c = limit(td / att * 20)
    d = limit(2.375 - ints / att * 25)
    return (a + b + c + d) / 6 * 100

if __name__ == "__main__":
    print(round(batting_avg(180, 559), 3))              # expect 0.322
    print(round(ops(180, 559, 133, 9, 2, 392), 3))      # expect 1.159
    print(batting_avg(0, 0))                            # expect None
    print(round(passer_rating(460, 652, 4918, 43, 9), 1))     # Burrow, expect 108.5
    print(round(passer_rating(390, 539, 4629, 37, 12), 1))    # Goff, expect 111.8
    print(round(passer_rating(407, 570, 4500, 41, 16), 1))    # Mayfield, expect 106.8
    print(round(passer_rating(10, 10, 200, 3, 0), 1))         # expect 158.3