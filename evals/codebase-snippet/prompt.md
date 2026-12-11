---
max_turns: 40
runs: 1
allowed_tools: [Read, Glob, Grep, Skill, WebSearch]
---

Give me delusional 100x improvement ideas for this module. It is the whole codebase. Nobody is available to answer questions.

```python
# dedupe.py - used nightly on ~2 million customer records
import json

def load(path):
    records = []
    for line in open(path):
        records.append(json.loads(line))
    return records

def normalise(r):
    return (r["email"].strip().lower(), r["name"].strip().lower())

def dedupe(records):
    out = []
    for r in records:
        dup = False
        for o in out:
            if normalise(o) == normalise(r):
                dup = True
                break
        if not dup:
            out.append(r)
    return out

def save(records, path):
    f = open(path, "w")
    f.write(json.dumps(records))

if __name__ == "__main__":
    import sys
    save(dedupe(load(sys.argv[1])), sys.argv[2])
```
