# D1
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
    
# riveria = Pitcher("Riveria", 18, 6)
# print(riveria.era())
# riveria.add_outing(9, 0)
# print(riveria.era())

# D2 
# class Hitter:
#     def __init__(self, name, hits, at_bats):
#         self.name = name
#         self.hits = hits
#         self.at_bats = at_bats

#     def average(self):
#         return self.hits / self.at_bats

# judge = Hitter("Judge", 180, 559)
# print(round(judge.average(), 3))

# D3 

pitchers = [Pitcher("Riveria", 27, 6), Pitcher("Stone", 20, 10), Pitcher("Vega", 30, 9)]

sub_3_era = [p.name for p in pitchers if p.era() < 3.0]

print(sub_3_era)