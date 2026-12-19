# 1. set up is an empty dictionary. conf = {}
# 2. no, must see all items

def count_by_conf(confs): 
    conf = {}
    for c in confs: 
        c = c.strip().upper()
        conf[c] = conf.get(c, 0) + 1 
    return conf 

print(count_by_conf(["AFC", "afc ", " NFC", "Nfc", "AFC"]))   # expect {'AFC': 3, 'NFC': 2}
print(count_by_conf([]))                                      # expect {}

# 1. set up will create total = 0 
# 2. no, must see all items

def total_attendance(values): 
    total = 0 
    for a in values:
        clean_a = int(a.replace(",", ""))
        total += clean_a
    return total 

nfc_north = ["465,014 ", "622,788", "534,738", "516,719"]
print(total_attendance(nfc_north))   # expect 2139259
print(total_attendance([]))          # expect 0