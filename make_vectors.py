"""Convert practice-data.csv into vectors.mem (one line per case: reset enable a b expected)."""
import csv
rows = list(csv.DictReader(open("practice-data.csv")))
with open("vectors.mem", "w") as f:
    for r in rows:
        f.write(f"{r['reset']}{r['enable']}{r['input_a']}{r['input_b']}{r['expected_output']}\n")
print(f"vectors.mem written: {len(rows)} cases")
