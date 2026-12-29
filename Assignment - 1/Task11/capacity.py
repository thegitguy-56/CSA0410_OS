# Illustrative stream rate. Replace with a measured camera bitrate.
mbps = 4
for cameras in (600, 2400):
    total = cameras * mbps
    print(f"{cameras} cameras: {total / 1000:.1f} Gbit/s")
    print(f"Raw video per day: {total * 86400 / 8 / 1000000:.2f} TB")
