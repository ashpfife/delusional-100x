# delusional-100x

A [Claude Code](https://code.claude.com/docs/en/skills) skill that finds radical, high-leverage "delusional" improvements (100x faster, half the size, provably right, a different game entirely) for anything you are building: a codebase, a research project, a product, a piece of writing, a process, or a one-line idea.

Every user wants the same thing from it: a few bold ideas that are grounded in evidence, attacked before they are shown to you, and one step closer to proven. What differs between targets is where the effort has to go, so the skill decides that first.

## How it adapts

Before generating anything, the skill triages the target on three axes and states the result at the top of its answer.

| Axis | What it decides |
|---|---|
| **Type** | Which domain playbook to load: codebase, research, product/business, creative, process, or a derive-your-own playbook for everything else. Hybrids load two. |
| **Split** | How to divide effort between the *artifact* (what you made) and the *field* (what the world already knows around it). |
| **Depth** | `quick`, `standard` or `deep`, from the target's size, stakes and how much can be checked. Depth scales the research, the number of proposals and the length of the answer. You can force one by adding the word to the arguments. |

The split is the important one. Two examples:

- **A codebase that needs structural work**: the truth is in the repo and can be measured, so about 80% of the effort goes into the artifact (line counts, churn, bug history, profiling) and 20% into prior art.
- **A biology research plan**: the plan is a paragraph, and its value depends on what the field has already tried, so about 70% of the effort goes into mapping the field (state of the art, standard methods, dead ends and why they died, the toughest reviewer) *before* the idea itself is judged.

A one-sentence idea in a deep field gets more research than a large artifact in a shallow one.

## What a run does

1. **Fix the target.** From the arguments, the conversation, or the working directory. It asks at most two questions, and if nobody can answer it states its assumptions and continues.
2. **Triage.** Type, split, depth.
3. **Ground.** Builds a fact sheet before any ideas. Every fact is tagged `[measured]`, `[read]`, `[cited]`, `[derived]` or `[assumed]`, and the fact a proposal's impact estimate depends on may not be an assumption. For code, a bundled script produces the baseline numbers.
4. **Generate** across five lenses, each translated per domain: 100x the core metric, delete half, rigor at scale, paradigm shift, overlooked directions.
5. **Attack.** Tries to refute every proposal. Each gets a verdict: survives, wounded, or refuted. Refuted ideas are listed briefly so you can overrule.
6. **Rank** the top 3-5 by leverage and name a first pick.
7. **Prove one.** Runs the cheapest validating experiment for the top idea when it is reversible and contained (a benchmark on a scratch branch, a power analysis, a literature check, a calculation). Anything touching production, money, other people, living subjects or hazardous materials is designed but never run.
8. **Record.** Appends the run to `.delusional/ledger.md` so the next run skips rejected ideas and builds on validated ones.

It also says plainly what it could not judge and who or what would settle it.

## Installation

### As a plugin (recommended)

```text
/plugin install delusional-100x --marketplace ashpfife/delusional-100x
```

On older Claude Code versions, in two steps:

```text
/plugin marketplace add ashpfife/delusional-100x
/plugin install delusional-100x@delusional-100x
```

### As a personal skill

The skill is a directory (instructions, playbooks and a script), so copy the whole thing:

```bash
git clone https://github.com/ashpfife/delusional-100x.git /tmp/delusional-100x
```

```bash
mkdir -p ~/.claude/skills && cp -r /tmp/delusional-100x/skills/delusional-100x ~/.claude/skills/
```

For a project skill shared with a repository, copy it to `.claude/skills/` in that repository instead and commit it.

## Usage

```text
/delusional-100x
/delusional-100x the query planner in src/planner
/delusional-100x deep my thesis proposal in docs/proposal.md
/delusional-100x quick a subscription service for replacement bike parts
```

Or ask in plain language: "Use delusional-100x on my grant proposal." After a change lands, run it again; the next 100x is often only visible once the previous one is done.

## Repository layout

```
skills/delusional-100x/
  SKILL.md                 the workflow: target, triage, ground, generate, attack, rank, prove, record
  references/
    codebase.md            software playbook, including bugs-to-property-tests
    research.md            science and scholarship playbook (field first)
    product-business.md    product, startup and go-to-market playbook
    creative.md            writing and creative work playbook
    process.md             workflow and operations playbook
    other.md               how to derive a playbook for anything else
    ledger.md              ledger file format
  scripts/fact_sheet.sh    read-only baseline numbers for a codebase
evals/                     one case per domain, six graders each
scripts/validate.py        structural checks, run in CI
.claude-plugin/            plugin and marketplace manifests
```

## Development

Check the structure (frontmatter, links between files, manifests, eval cases):

```bash
python3 scripts/validate.py
```

Run the evals. Each case is run with and without the plugin, and the report shows the score difference:

```bash
claude plugin eval . --runs 1
```

One case only:

```bash
claude plugin eval . --case research-biology --runs 1
```

The eval cases cover a biology research plan, a one-line product idea at quick depth, a small code module, a SaaS with funnel numbers, a hiring process, and an essay draft. Each has six single-question graders: the triage names the right kind of target, the response shows the domain insight that case calls for, facts are source-tagged, proposals are specific to the target, proposals were stress-tested with a first pick named, and the response admits what it could not judge.

To add a domain, add `references/<domain>.md` with the same sections as the others, link it from the triage table in `SKILL.md`, and add an eval case.

## Origin

Inspired by [@poteto's post on X](https://x.com/poteto) about pursuing "delusional" 100x improvements.

## License

[MIT](./LICENSE) © 2026 Asher Pfeifer
