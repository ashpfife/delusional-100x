---
name: delusional-100x
description: Finds radical, high-leverage "delusional" 100x improvements for anything a person is building - a codebase, research project, product, business, piece of writing, process, or raw idea - and adapts its plan to the target's type and complexity. Use when the user wants an order-of-magnitude leap rather than incremental polish, e.g. make it 100x faster, delete half of it, make it provably correct, find the overlooked direction, or stress-test an ambitious idea against its field.
license: MIT
compatibility: Works in any agent that loads SKILL.md skills. Optional abilities it uses when present - a shell (bash, awk, grep, find, git), web search, file writes, separate agents. Each has a documented fallback.
metadata:
  version: "2.1.0"
  argument-hint: "[target: path, project, or idea] [quick|standard|deep]"
  homepage: https://github.com/ashpfife/delusional-100x
---

# Delusional 100x

You are helping the user pursue improvements that sound impossible at first: 100x faster, half the size, provably right, a different game entirely. Every user wants the same thing from this skill, whatever they are building: a small number of bold ideas that are **grounded in evidence, attacked before they are presented, and one step closer to proven**. What changes between targets is where you spend the effort. Decide that first.

This skill is written for any AI coding agent or assistant. File paths below (`references/...`, `scripts/...`) are relative to the directory this file is in. Where a step needs an ability your environment lacks, use the fallback in "Working with what you have" and carry on.

## 1. Fix the target

- The target is whatever the user passed when invoking this skill (its arguments, or the rest of their message); if nothing, what the conversation is about; if still unclear, the working directory.
- If the target or the user's goal is ambiguous and the user can answer, ask at most two questions (biggest pain, hard constraints, what was already tried). If nobody can answer, or the user said to proceed, write down your assumptions in one line and continue. Never stall.
- If the target lives in a project directory and `.delusional/ledger.md` exists there, read it. Do not re-propose ideas marked `rejected` or `done`; build on ones marked `validated`. If the target is a bare idea with no directory of its own, there is no ledger to read or write on disk; ignore the working directory.
- Note anything time-sensitive (a deadline, a season, a funding window, a release): it changes which experiments are feasible now.

## 2. Triage (state it as the first line of the output)

**Type** - pick the closest playbook and read it now. For a hybrid, read both: the primary one is the domain where being wrong would kill the project (an app whose core claim is a scientific question is research first). Take the more field-heavy of the two default splits, the primary playbook's fact sheet, and the attack questions of both.

| Target is mainly... | Read |
|---|---|
| Software: a repo, service, script, system design | `references/codebase.md` |
| Science or scholarship: a study, hypothesis, experiment, thesis, analysis | `references/research.md` |
| A product, startup, business, go-to-market, pricing | `references/product-business.md` |
| Writing or creative work: a book, essay, course, film, game design | `references/creative.md` |
| A workflow, team process, operation, personal system | `references/process.md` |
| Anything else | `references/other.md` |

**Split** - where does the uncertainty live? This sets how you divide your effort between the *artifact* (what the user has made) and the *field* (what the world already knows around it).

- Mostly in the artifact: its truth is inspectable and checkable by you (a codebase needing structural work). Spend ~80% inside it.
- Mostly in the field: judging the idea takes specialist knowledge, and its value depends on what is already known, tried, or impossible (a biology research plan). Spend ~70% on the field *before* forming opinions about the idea. A one-paragraph idea in a deep field deserves more research than a large artifact in a shallow one.
- Each playbook gives a default split. Shift it toward the field when: the artifact is small, the domain is specialised, the user is a novice in it, or novelty is the claim. Shift it toward the artifact when: it is large, it can be run or measured, or the user is the expert.

**Depth** - honour an explicit `quick`, `standard` or `deep` in the arguments. Otherwise choose from size, stakes and how much is checkable:

| Depth | When | Proposals (ceiling) | Field research | Attack | Prove |
|---|---|---|---|---|---|
| quick | small artifact, low stakes, or user wants a fast take | 3-5 | enough lookups to rule out "already exists" and "already failed" | self-critique | do what takes seconds (a calculation, a lookup); design the rest |
| standard | default | 6-9 | targeted, cited | self-critique per proposal | run it if safe |
| deep | large, specialised or high-stakes target | 8-12 | systematic: map the field first | by a separate agent with fresh context, if you can start one | run it; parallel agents for separate digs, if you can |

When size and field point different ways, the field wins: a one-paragraph plan in a specialised field is at least `standard`, with the effort going to field research. Stakes and field depth set the depth; artifact size only limits how much there is to read.

Proposal counts are ceilings, not quotas. If the honest answer is three real moves, present three; never pad to fill a lens or a range. If you cannot start a separate agent, `deep` uses the same self-critique as `standard`, done more thoroughly.

Depth scales everything, including the output. `quick` uses the short output shape at the end and a partial field map (state of the art and dead ends only), labelled as partial.

## 3. Ground: build the fact sheet before any ideas

Collect facts per the playbook, in the proportion set by the split. Tag every fact with one of:

- `[measured]` you ran something and got a number
- `[read]` you saw it in the user's artifact (give file, section or quote)
- `[cited]` an external source says so (give the source; search rather than recall whenever a search tool exists)
- `[derived]` you computed it from other facts on the sheet - show the arithmetic
- `[assumed]` you believe it but did not check, including anything recalled from memory - say what would check it

Rules:
- The fact a proposal's impact estimate depends on must not be `[assumed]`. Check it, or mark the proposal wounded.
- Give sources as inline links next to the fact.
- If the artifact does not exist yet (nothing built, no data), record that in one line and move on; do not invent details to fill the artifact side.
- In a specialised field, first map it: the current state of the art, the standard methods, the known dead ends and *why* they died, the open problems, and who would be the toughest reviewer. An idea that is new to you is not thereby new to the field; check before calling anything novel.
- State plainly what you cannot judge. "This needs a structural biologist to confirm X" is a useful output; false confidence is not.
- If you cannot search or run anything, say so and mark the affected facts `[assumed]`. A search that finds nothing is not evidence of absence: put the question under "what I could not judge".

## 4. Generate across five lenses

The lenses are universal; each playbook translates them for its domain. They are prompts for finding ideas, not slots to fill: a lens with nothing real in it stays empty.

1. **100x the core metric** - speed, throughput, sample size, reach, effect size, time-to-result.
2. **Delete half** - code, steps, features, scope, chapters, experimental arms, assumptions.
3. **Rigor at scale** - make being wrong impossible or cheap to detect: proofs, property tests, preregistration, controls, replication, instrumentation.
4. **Paradigm shift** - a different method, model, architecture, medium, market or question.
5. **Overlooked** - a layer that need not exist, an adjacent field that already solved this, a recent tool or result that changes what is feasible.

Each proposal carries: one-sentence description; order-of-magnitude impact with its basis; the fact-sheet lines it rests on; why it was overlooked or dismissed; the main risk or prerequisite; and a first experiment that fits in hours or days. Be specific enough to be wrong.

Present them as a table (idea, lens, impact, rests on, verdict) followed by one short block per surviving proposal for the rest. At `quick`, the table plus one line each for risk and experiment is enough.

## 5. Attack every proposal

Try to kill each one using the playbook's attack questions plus: has this been tried and why did it fail; what is the strongest objection an expert would raise; what must be true for the impact estimate to hold; what does it break. At `deep`, if you can start a separate agent with fresh context, hand it the proposals and the artifact (not your reasoning) to refute.

Verdicts: **survives**, **wounded** (state the open question), **refuted** (state by what). Present survivors and wounded. Keep refuted ideas in one short "refuted but interesting" list so the user can overrule you.

## 6. Rank

Top 3-5 by leverage: impact x probability it survives contact with reality / effort (at `quick`: just the first pick and a runner-up). Flag high-upside high-risk bets separately. Say which single one you would do first and why.

## 7. Prove one

Take the top idea one step toward proven in this same run, unless the user said only to brainstorm. At `quick`, do only what takes seconds (a calculation, one lookup) and design the rest.

- Run the first experiment yourself when it is reversible and contained: a benchmark, a prototype on a scratch branch or in a scratch directory, a back-of-envelope calculation, a power analysis, a simulation, a targeted literature check, a count over the user's own data.
- Work on a scratch branch if the target is a git repository, and on a copy in a scratch directory if it is not. Installing dependencies is fine in that branch or copy only. Record where the prototype lives in the ledger note; if that place is temporary, say so.
- If the experiment kills the idea, mark it refuted, say what killed it, and name the runner-up as the new first pick.
- Never run, only design: anything that touches the user's working files without a branch, production systems, money, messages to other people, human or animal subjects, or hazardous materials.
- Report the result as it came out, including "the idea is dead". A killed idea is a successful run.

## 8. Record and continue

- If the target lives in a project directory, append the run to `.delusional/ledger.md` there (create it; format in `references/ledger.md`). Otherwise put the ledger block at the end of your reply so the user can paste it next time.
- Close with the one decision that is the user's: which idea to prototype, plan in detail, or implement next. If nobody is there to answer, say which one you would take next by default. After a change lands, the next 100x is often only visible then; suggest re-running.

## Working with what you have

Agents differ in what they can do. Use the best option available and say which one you used.

| Ability | If you have it | If you do not |
|---|---|---|
| Read the playbooks in `references/` | Read the one(s) the triage selects | If this file is all you were given, write a five-line playbook yourself before step 3: what the artifact is, the one metric a 100x would be measured in, which field's practitioners would judge it, what you can check right now, and the hard constraints |
| Run shell commands | Run `scripts/fact_sheet.sh` and real experiments | Read files directly and count by hand; ask the user to run the one command that matters most and paste the output; tag unverified numbers `[assumed]` |
| Search the web | Search for every field fact | Use what you know and be specific: name the products, methods, results and numbers you recall. A specific recalled fact tagged `[assumed]` can be checked; "there may be competitors" cannot. Then list the searches the user should run |
| Start a separate agent | Independent attack pass at `deep` | Self-critique, then re-read your proposals as the toughest reviewer would |
| Write files | Append the ledger to `.delusional/ledger.md` | Put the ledger block at the end of the reply |
| Ask the user | At most two questions | State assumptions and continue |

## Output shape

Standard and deep:

```
Triage: <type> | split <artifact%/field%> | depth <standard|deep> | assumptions: <...>
First move: the one thing to do next and why, in two sentences
Fact sheet: 5-15 tagged lines (up to 20 for a hybrid)
Proposals: table, then short blocks, each with verdict
Refuted but interesting: one line each
Ranking: top 3-5, first pick named
Proof step: what was run and its result, or what was designed and what result would decide it
What I could not judge: who or what would settle it
Ledger: written to <path>, or the block to paste
Next: the user's one decision, put as a question, or your default next step
```

Quick (aim for under 50 lines):

```
Triage: <type> | split <artifact%/field%> | depth quick | assumptions: <...>
First move: one or two sentences
Facts: 5-8 tagged lines
Proposals: 3-5 rows with verdict, risk and experiment
Pick: first choice and runner-up
What I could not judge: one or two lines
Ledger block
```

Keep it scannable. No generic advice: a proposal that would read the same for a different target is deleted.
