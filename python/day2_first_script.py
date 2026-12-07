# day2_first_script.py
player = "Joe Burrow"
pass_yds = 4918
pass_tds = 43
interceptions = 9 
games = 17 

yds_per_game = pass_yds / games
td_int_ratio = pass_tds / interceptions

print(f"{player}: {yds_per_game:.1f} yards per game")
print(f"TD-to-INT ratio: {td_int_ratio:.2f}")
print("Elite Season:", pass_tds>=40 and interceptions <10) 