import csv

def conference_avg(rows, conf):
    """Returns the conference average for points for."""
    total_points = 0
    teams = 0
    for row in rows:
        if row["conf"] == conf: # matching row conf to conf parameter
            total_points = total_points + row["pf"]
            teams = teams + 1
    if teams == 0:
        return None 
    return total_points / teams 

with open("data/nfl_2025.csv") as f:
    rows = [{"team": r["team"], "conf": r["conf"], "pf": int(r["pf"])}
            for r in csv.DictReader(f)] 

afc = conference_avg(rows, "AFC") 
nfc = conference_avg(rows, "NFC")

print(f"AFC is {afc:.2f}")
print(f"NFC is {nfc:.2f}")