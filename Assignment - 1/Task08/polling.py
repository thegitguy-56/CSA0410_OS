period_us = 5000
for arrival in (1, 2500, 4999):
    delay = period_us - arrival
    print(f"Hazard at {arrival} us: wait {delay} us for next poll")
print("Interrupt example: 5000 - 20 =", 5000 - 20, "us left")
