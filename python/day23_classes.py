# class Team:
#     def __init__(self, code, wins, losses):
#         self.code = code
#         self.wins = wins
#         self.losses = losses

#     def win_pct(self):
#         return self.wins / (self.wins + self.losses)

#     def add_win(self):
#         self.wins = self.wins + 1

# class Team:
#     def __init__(self, code, wins, losses):
#         self.code = code
#         self.wins = wins
#         self.losses = losses

#     # (1 of 2)
#     def games(self):
#         return self.wins + self.losses

#     # (2 of 2)
#     def is_winning(self):
#         return self.wins > self.losses 

class Team:
    def __init__(self, code, wins, losses):
        self.code = code
        self.wins = wins
        self.losses = losses

    def win_pct(self):
        return self.wins / (self.wins + self.losses)

    def add_win(self):
        self.wins = self.wins + 1
    
    def record(self): 
        return f"{self.wins}-{self.losses}"


# buf = Team("BUF", 12, 5)
# print(BUF.record())