# Ledger format

One file per project: `.delusional/ledger.md`. Append; never rewrite earlier runs except to update a `status`. It is meant to be committed so collaborators and later runs see it.

```markdown
## 2026-01-31 - <target> - <type> / <depth>

Triage: split 80/20; assumptions: <...>
Key facts: <3-5 fact-sheet lines worth keeping, with tags>

| id | proposal | lens | verdict | status | note |
|---|---|---|---|---|---|
| 2026-01-31-1 | Replace linear scan in match() with an interval tree | 100x | survives | validated | prototype 41x on bench_match, branch delusional/interval-tree |
| 2026-01-31-2 | Delete the legacy v1 serializer | delete | wounded | proposed | open: does the mobile client still send v1? |
| 2026-01-31-3 | Rewrite the scheduler in Rust | paradigm | refuted | rejected | scheduler is 0.3% of runtime |
```

The same format serves non-code targets, for example:

```markdown
## 2026-02-03 - swarm-warning app idea - product-business+research / quick

| id | proposal | lens | verdict | status | note |
|---|---|---|---|---|---|
| 2026-02-03-1 | Weekly inspection reminder keyed to local bloom dates, no sensor | delete | survives | proposed | rests on [cited] queen-cell timing; test with 10 beekeepers next season |
```

For a hybrid, join the two types with `+`, primary first.

When there is no project directory, paste just the heading line and the table at the end of the reply; the file rules below do not apply.

Fields:

- `verdict`: `survives`, `wounded`, `refuted` - the outcome of the attack step.
- `status`: `proposed`, `validated` (the proof step supported it), `in-progress`, `done`, `rejected` (by the evidence or by the user).
- `note`: the evidence in one line, or the open question.

On a later run:

- Skip `rejected` and `done` ideas unless a fact they rested on has changed; if so, say what changed.
- Prefer building on `validated` ideas.
- Re-attack `wounded` ideas if the open question can now be answered.
- When the user reports an outcome, update the status of that row.
