import csv 

class Team:
    def __init__(self, code, wins=0, losses=0):
        self.code = code
        self.wins = wins
        self.losses = losses

    def games(self):
        return self.wins + self.losses

    def win_pct(self):
        if self.games() == 0:
            return None
        return self.wins / self.games()

    def add_result(self, points_for, points_against):
        if points_for > points_against:
            self.wins += 1
        else:
            self.losses += 1

    def __str__(self):
        return f"{self.code} {self.wins}-{self.losses}"

class Kicker: 
    def __init__(self, name, made=0, attempted=0):
        self.name = name
        self.made = made
        self.attempted = attempted 

    def add_kick(self, good): 
        self.attempted += 1
        if good: 
            self.made += 1            
    
    def pct(self): 
        if self.attempted == 0: 
            return None 
        else: 
            return self.made / self.attempted 
    
    def __str__(self): 
        return f"{self.name} {self.made}/{self.attempted}"

# lane = Kicker("Lane")
# lane.add_kick(True)
# lane.add_kick(True)
# lane.add_kick(False)
# print(lane)                    # expect Lane 2/3
# print(round(lane.pct(), 3))    # expect 0.667
# print(Kicker("Cole").pct())    # expect None

class Pitcher: 
    def __init__(self, name, innings, runs):
        self.name = name
        self.innings = innings
        self.runs = runs 
    
    def era(self):
        return self.runs * 9 / self.innings

    def add_outing(self, innings, runs): 
        self.innings = self.innings + innings
        self.runs = self.runs + runs

class Staff: 
    def __init__(self):
        self.pitchers = []
    
    def add(self, pitcher):
        self.pitchers.append(pitcher)

    def names(self):
        return [p.name for p in self.pitchers] 

    def team_era(self):
        total_innings = sum(p.innings for p in self.pitchers)
        if total_innings == 0:
            return None
        total_runs = sum(p.runs for p in self.pitchers)
        return total_runs * 9 / total_innings 

    def ace(self):
        if len(self.pitchers) == 0:
            return None
        best_pitcher = self.pitchers[0]
        for p in self.pitchers:
            if p.era() < best_pitcher.era():
                best_pitcher = p 
        return best_pitcher 

staff = Staff()
staff.add(Pitcher("Stone", 20, 10))
staff.add(Pitcher("Rivera", 27, 6))
staff.add(Pitcher("Vega", 30, 9))
print(round(staff.team_era(), 2))    # expect 2.92
print(Staff().team_era())            # expect None
print(staff.ace().name)    # expect Rivera
print(Staff().ace())       # expect None

# S4 

def load_teams(path):
    teams = []
    with open(path, newline="") as f:
        for row in csv.DictReader(f): 
            teams.append(Team(row["team"], int(row["wins"]), int(row["losses"])))
    return teams 

teams = load_teams("data/nfl_2025.csv")
print(len(teams))        # expect 32

total_wins = sum(t.wins for t in teams)

print(total_wins)

for t in teams:
    if t.win_pct() > 0.7:
        print(t.code)

