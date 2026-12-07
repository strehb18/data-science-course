# 1. 
input: wins, losses, ties
steps:  
    SET games = wins + losses + ties
    IF games == 0:
        return None 
    SET pct = (wins + .5 * ties) / games
    return pct to 3 decimal points
Output: the percentage

# 2. 
input: a list of "W"s and "L"s set in order of happening
Steps:
    SET wins = 0
    SET losses = 0 
    SET ties = 0 
    for each game is the list of games: 
        if game is W;
            SET wins = wins + 1 
        else if game is L: 
            SET losses = losses + 1
        else if game is T: 
            SET ties = ties + 1
        else
            skip it 
    RETURN Part 1 using wins, losses, ties
Output: win percentage like .618, or None if no games

# 3. 
Input: a list of teams as pairs(team, result) 
Steps: 

    Set team_wins = {}
    set team_losses = {}
    set team_ties = {}
    for each (team, result) in pairs: 
        if result is "W"
            set team_wins[team] = team_wins.get(team, 0) + 1
        else if result is "L"
            set team_losses[team] = team_losses.get(team, 0) + 1
        else if result is "T"
            set team_ties[team] = team_ties.get(team, 0) + 1
        else
            skip it
    set pct = {}
    for each (team, result) in pairs:
        set pct[team] = Part 1 using team_wins.get(team, 0), team_losses.get(team, 0), team_ties.get(team, 0)
    return pct 
Output: a dictionary like {"KC": .647, "BUF": .618}

