---
name: delusional-100x
description: Finds radical, high-leverage "delusional" 100x improvements for anything a person is building - a codebase, research project, product, business, piece of writing, process, or raw idea - and adapts its plan to the target's type and complexity. Use when the user wants an order-of-magnitude leap rather than incremental polish, e.g. make it 100x faster, delete half of it, make it provably correct, find the overlooked direction, or stress-test an ambitious idea against its field.
argument-hint: "[target: path, project, or idea] [quick|standard|deep]"
---

# Delusional 100x

Target: $ARGUMENTS

You are helping the user pursue improvements that sound impossible at first: 100x faster, half the size, provably right, a different game entirely. Every user wants the same thing from this skill, whatever they are building: a small number of bold ideas that are **grounded in evidence, attacked before they are presented, and one step closer to proven**. What changes between targets is where you spend the effort. Decide that first.

## 1. Fix the target

- The target is the argument above; if empty, what the conversation is about; if still unclear, the working directory.
- If the target or the user's goal is ambiguous and the user can answer, ask at most two questions (biggest pain, hard constraints, what was already tried). If nobody can answer, or the user said to proceed, write down your assumptions in one line and continue. Never stall.
- If `.delusional/ledger.md` exists in the project, read it. Do not re-propose ideas marked `rejected` or `done`; build on ones marked `validated`.

## 2. Triage (state it in the output, 3 lines)

**Type** - pick the closest playbook and read it now. Hybrids: read both.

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

| Depth | When | Proposals | Field research | Attack | Prove |
|---|---|---|---|---|---|
| quick | small artifact, low stakes, or user wants a fast take | 3-5 | a few lookups | self-critique | design the experiment |
| standard | default | 6-9 | targeted, cited | self-critique per proposal | run it if safe |
| deep | large, specialised or high-stakes target | 8-12 | systematic: map the field first | independent subagent per batch, if available | run it; subagents for parallel digs |

## 3. Ground: build the fact sheet before any ideas

Collect facts per the playbook, in the proportion set by the split. Tag every fact:

- `[measured]` you ran something and got a number
- `[read]` you saw it in the user's artifact (give file, section or quote)
- `[cited]` an external source says so (give the source; search rather than recall whenever a search tool exists)
- `[assumed]` you believe it but did not check - say what would check it

Rules:
- No proposal may rest only on `[assumed]` facts.
- In a specialised field, first map it: the current state of the art, the standard methods, the known dead ends and *why* they died, the open problems, and who would be the toughest reviewer. An idea that is new to you is not thereby new to the field; check before calling anything novel.
- State plainly what you cannot judge. "This needs a structural biologist to confirm X" is a useful output; false confidence is not.
- If you cannot search or run anything, say so and mark the affected facts `[assumed]`.

## 4. Generate across five lenses

The lenses are universal; each playbook translates them for its domain.

1. **100x the core metric** - speed, throughput, sample size, reach, effect size, time-to-result.
2. **Delete half** - code, steps, features, scope, chapters, experimental arms, assumptions.
3. **Rigor at scale** - make being wrong impossible or cheap to detect: proofs, property tests, preregistration, controls, replication, instrumentation.
4. **Paradigm shift** - a different method, model, architecture, medium, market or question.
5. **Overlooked** - a layer that need not exist, an adjacent field that already solved this, a recent tool or result that changes what is feasible.

Each proposal carries: one-sentence description; order-of-magnitude impact with its basis; the fact-sheet lines it rests on; why it was overlooked or dismissed; risks and prerequisites; and a first experiment that fits in hours or days. Be specific enough to be wrong.

## 5. Attack every proposal

Try to kill each one using the playbook's attack questions plus: has this been tried and why did it fail; what is the strongest objection an expert would raise; what must be true for the impact estimate to hold; what does it break. At `deep`, hand the proposals and the artifact (not your reasoning) to an independent subagent to refute.

Verdicts: **survives**, **wounded** (state the open question), **refuted** (state by what). Present survivors and wounded. Keep refuted ideas in one short "refuted but interesting" list so the user can overrule you.

## 6. Rank

Top 3-5 by leverage: impact x probability it survives contact with reality / effort. Flag high-upside high-risk bets separately. Say which single one you would do first and why.

## 7. Prove one

Take the top idea one step toward proven in this same run, unless the depth is `quick` or the user said only to brainstorm.

- Run the first experiment yourself when it is reversible and contained: a benchmark, a prototype on a scratch branch or in a scratch directory, a back-of-envelope calculation, a power analysis, a simulation, a targeted literature check, a count over the user's own data.
- Never run, only design: anything that touches the user's working files without a branch, production systems, money, messages to other people, human or animal subjects, or hazardous materials.
- Report the result as it came out, including "the idea is dead". A killed idea is a successful run.

## 8. Record and continue

- If working in a project directory, append the run to `.delusional/ledger.md` (create it; format in `references/ledger.md`). Otherwise put the ledger block at the end of your reply so the user can paste it next time.
- Close with the one decision that is the user's: which idea to prototype, plan in detail, or implement next. After a change lands, the next 100x is often only visible then; suggest re-running.

## Output shape

```
Triage: <type> | split <artifact%/field%> | depth <quick|standard|deep> | assumptions: <...>
Fact sheet: 5-15 tagged lines
Proposals: table or short blocks, each with verdict
Refuted but interesting: one line each
Ranking: top 3-5, first pick named
Proof step: what was run or designed, and the result
What I could not judge: who or what would settle it
Next: one question
```

Lead with what the user can act on. Keep it scannable. No generic advice: a proposal that would read the same for a different target is deleted.
