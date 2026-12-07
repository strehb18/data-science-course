import requests

url = "https://statsapi.mlb.com/api/v1/teams"
response = requests.get(url, params={"sportId": 1})
print(response.status_code)          # hoping for 200

data = response.json()               # JSON text -> Python dict
teams = data["teams"]                # a list of dicts
print(len(teams))                    # one per MLB team

for team in teams[:5]:
    print(team["id"], team["abbreviation"], team["name"])

    