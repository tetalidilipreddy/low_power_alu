import re

vcd_file = "sim/alu_power_compare.vcd"

signals = {}
scope = []
previous = {}
toggles = {"BASELINE": 0, "OPTIMIZED": 0}
signal_count = {"BASELINE": 0, "OPTIMIZED": 0}

with open(vcd_file, "r") as f:
    for line in f:
        line = line.strip()

        if line.startswith("$scope"):
            parts = line.split()
            scope.append(parts[2])

        elif line.startswith("$upscope"):
            if scope:
                scope.pop()

        elif line.startswith("$var"):
            parts = line.split()
            width = int(parts[2])
            code = parts[3]
            path = ".".join(scope + [parts[4]])
            upper_path = path.upper()

            group = None
            if "BASELINE" in upper_path:
                group = "BASELINE"
            elif "OPTIMIZED" in upper_path:
                group = "OPTIMIZED"

            if group and code not in signals:
                signals[code] = (width, group, path)
                signal_count[group] += 1

        elif line.startswith("$enddefinitions"):
            break

    for line in f:
        line = line.strip()

        if not line or line.startswith("#"):
            continue

        match = re.match(r"b([01]+)\s+(\S+)", line)

        if match:
            value = int(match.group(1), 2)
            code = match.group(2)
        else:
            match = re.match(r"([01])(\S+)", line)
            if not match:
                continue
            value = int(match.group(1))
            code = match.group(2)

        if code not in signals:
            continue

        width, group, path = signals[code]

        if code in previous:
            toggles[group] += (
                previous[code] ^ value
            ).bit_count()

        previous[code] = value

print("\nSWITCHING ACTIVITY REPORT")
print("-------------------------")

for group in ("BASELINE", "OPTIMIZED"):
    print(f"\n{group}")
    print("Signals:", signal_count[group])
    print("Bit transitions:", toggles[group])

if toggles["BASELINE"] > 0:
    reduction = (
        (toggles["BASELINE"] - toggles["OPTIMIZED"])
        / toggles["BASELINE"]
    ) * 100

    print(f"\nTransition reduction: {reduction:.2f}%")
else:
    print("\nCannot calculate reduction: no baseline transitions.")

