"""Count words in the submitted task, excluding the YAML header."""
import json
import sys

def report(**event):
    print("AGENTHUB " + json.dumps(event), flush=True)


report(status="plan", plan=[
    {"id": "read", "name": "Načíst dokument"},
    {"id": "count", "name": "Spočítat slova"},
    {"id": "save", "name": "Uložit report"},
])
report(status="running", item="read")
payload = json.load(sys.stdin)
body = payload["brief"].split("---\n", 2)[2]
report(status="done", item="read")
report(status="running", item="count")
words = len(body.split())
report(status="done", item="count")
report(status="running", item="save")
with open("report.txt", "w", encoding="utf-8") as file:
    file.write(f"Počet slov: {words}")
report(status="done", item="save")
print(json.dumps({"verdict": "PASS" if words >= 4 else "FAIL", "words": words}))
