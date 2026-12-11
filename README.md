# delusional-100x

A [Claude Code](https://code.claude.com/docs/en/skills) skill for generating radical, high-leverage "delusional" improvement proposals: ideas that aim for 100x gains in speed, size, correctness, or capability for a codebase, project, or idea.

## What it does

`delusional-100x` pushes Claude past ordinary incremental thinking toward improvements that sound impossible or too ambitious at first glance, such as:

- Make this 100x faster
- Delete half the codebase without breaking anything
- Turn every bug we've ever fixed into a property test
- Find all implicit invariants, formally prove them or find counterexamples

It works in four steps:

1. **Understand the current state.** It reads the relevant code, architecture, constraints, tests, and docs, and asks one or two precise clarifying questions if the target is vague.
2. **Generate a portfolio of 6–12 concrete proposals** across:
   - **Performance / 100x faster:** algorithmic changes, better data structures, runtime shifts, caching, batching, parallelization, eliminating work entirely.
   - **Reduction / delete half the code:** dead code, over-abstraction, unnecessary features, replacing custom logic with a library or language feature.
   - **Correctness at scale:** historical bugs turned into property-based tests, implicit invariants extracted and proven, model checking or formal methods, exhaustive edge-case tests.
   - **Architectural / paradigm shifts:** a different language, data model, concurrency model, storage, or API shape; compile-time guarantees instead of runtime checks.
   - **Completely overlooked directions:** reframing the problem, changing the user interaction, eliminating a layer, or exploiting tooling the team hasn't seriously considered.

   Each proposal includes a one-sentence description, a rough order-of-magnitude impact, why it might have been overlooked, main risks or prerequisites, and a concrete first experiment that can validate it in hours or days.
3. **Rank and recommend** the top 3–5 ideas by expected leverage (impact relative to effort and risk), calling out any that are high-upside but high-risk.
4. **Offer to go deeper** by prototyping, planning, or implementing the ideas you pick, preferring small, reversible experiments before large rewrites.

Every proposal is tied to the concrete project and is meant to be checkable against the real code or a short prototype. No generic advice.

## Origin

Inspired by [@poteto's post on X](https://x.com/poteto) about pursuing "delusional" 100x improvements.

## Installation

### Personal skill (available in all your projects)

```bash
mkdir -p ~/.claude/skills/delusional-100x
curl -fsSL https://raw.githubusercontent.com/ashpfife/delusional-100x/main/SKILL.md \
  -o ~/.claude/skills/delusional-100x/SKILL.md
```

Or with git:

```bash
git clone https://github.com/ashpfife/delusional-100x.git /tmp/delusional-100x
mkdir -p ~/.claude/skills/delusional-100x
cp /tmp/delusional-100x/SKILL.md ~/.claude/skills/delusional-100x/SKILL.md
```

### Project skill (shared with a repository)

From the root of your project:

```bash
mkdir -p .claude/skills/delusional-100x
curl -fsSL https://raw.githubusercontent.com/ashpfife/delusional-100x/main/SKILL.md \
  -o .claude/skills/delusional-100x/SKILL.md
```

Then commit `.claude/skills/delusional-100x/SKILL.md` so collaborators get it too.

## Usage

In Claude Code, invoke the skill directly:

```text
/delusional-100x
/delusional-100x the query planner in src/planner
/delusional-100x delete half the code in this repo without breaking anything
```

Or just ask in natural language, for example: "Use delusional-100x to find ways to make this service 100x faster." Claude may also load the skill automatically when a request matches its description.

After a big change lands, run it again. The next 100x is often only visible once the previous one is done.

## Repository

- Source: https://github.com/ashpfife/delusional-100x
- [`SKILL.md`](./SKILL.md): the skill itself

## License

[MIT](./LICENSE) © 2026 Asher Pfeifer
