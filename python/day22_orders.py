from day22_tools import to_number

orders = ["$129.99", "n/a", " $1,249.00 ", "", "$32.00", "$18.50", "TBD"]     # made-up orders

# returns 3 values; total, orders used, skipped 

def summarize(amounts):
    order_list = [to_number(a) for a in amounts]
    good_list = [o for o in order_list if o is not None]
    return sum(good_list), len(good_list), len(amounts) - len(good_list) 


# call it and unpack 
total, order_num, skipped = summarize(orders)
    
# print 
if order_num == 0:
    print(f"No usable orders ({skipped} skipped)")
else: 
    avg = total / order_num
    print(f"{order_num} orders used, {skipped} skipped")
    print(f"Total: ${total:,.2f}")
    print(f"Average: ${avg:,.2f}")



# expect 
# 4 orders used, 3 skipped
# Total: $1,429.49
# Average: $357.37