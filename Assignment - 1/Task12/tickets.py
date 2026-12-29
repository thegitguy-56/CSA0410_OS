# One transaction ID represents one payment attempt and its retries.
ledger = {}
for ref in ["T101", "T101", "T102"]:
    if ref in ledger:
        print(ref, "existing ticket", ledger[ref])
    else:
        ledger[ref] = len(ledger) + 1
        print(ref, "issued ticket", ledger[ref])
print("Tickets issued:", len(ledger))
