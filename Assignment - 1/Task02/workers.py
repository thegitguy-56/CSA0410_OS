# Camera jobs have unequal processing costs, in work units.
loads = [8, 8, 2, 2]
fixed = [sum(loads[:2]), sum(loads[2:])]
pooled = [0, 0]
for cost in loads:
    core = pooled.index(min(pooled))
    pooled[core] += cost
print("Fixed groups:", fixed, "finish at", max(fixed))
print("Shared queue:", pooled, "finish at", max(pooled))
