deadline_ms = 5
# Example design budgets in milliseconds, not train measurements.
for name, delay in [("Dedicated controller", 0.4), ("Busy desktop", 3.0)]:
    total = delay + 1.1 + 1.8
    margin = deadline_ms - total
    print(f"{name}: total {total:.1f} ms, margin {margin:.1f} ms")
    print("Within budget" if margin >= 0 else "Deadline missed")
