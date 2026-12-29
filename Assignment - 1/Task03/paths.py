paths = {
    "Monolithic": ["app", "kernel and driver", "app"],
    "Microkernel": ["app", "kernel", "driver", "kernel", "app"]
}
for name, route in paths.items():
    print(name, "->".join(route))
    print("Transitions in this model:", len(route) - 1)
