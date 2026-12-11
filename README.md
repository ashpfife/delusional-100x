# delusional-100x

An [Agent Skill](https://agentskills.io) for Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot and any other AI coding tool. It finds radical, high-leverage "delusional" improvements (100x faster, half the size, provably right, a different game entirely) for anything you are building: a codebase, a research project, a product, a piece of writing, a process, or a one-line idea.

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

The skill follows the open [Agent Skills](https://agentskills.io) format (a directory with a `SKILL.md`), so it loads in any tool that reads that format. Its text names no vendor's features, and each optional ability it uses (shell, web search, file writes, separate agents) has a fallback.

### Any tool, one command

With Node installed, the [`skills`](https://github.com/vercel-labs/skills) installer detects your tools and puts the skill where each one looks:

```bash
npx skills add ashpfife/delusional-100x
```

Or with this repo's own installer, which needs only bash and git. With no options it installs for your user account into `~/.agents/skills` (the directory most tools share) and `~/.claude/skills`:

```bash
curl -fsSL https://raw.githubusercontent.com/ashpfife/delusional-100x/main/install.sh | bash
```

From a clone you can target a project or specific tools:

```bash
bash install.sh --project --tool cursor --tool copilot
```

`bash install.sh --list` prints every tool it knows and the directory it uses; `--all` installs to all of them; `--dest DIR` installs anywhere else.

### Where each tool looks

To install by hand, copy the `skills/delusional-100x` directory into one of these. Paths were checked against each tool's documentation in December 2026; tools change, so check yours if the skill does not appear.

| Tool | Project | User |
|---|---|---|
| Shared by Codex, Cursor, Gemini CLI, Copilot, Goose, Zed, Amp, opencode, Roo Code, Kiro, Junie | `.agents/skills/` | `~/.agents/skills/` |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Cursor | `.cursor/skills/` | `~/.cursor/skills/` |
| Gemini CLI | `.gemini/skills/` | `~/.gemini/skills/` |
| GitHub Copilot | `.github/skills/` | `~/.copilot/skills/` |
| Windsurf | `.windsurf/skills/` | `~/.agents/skills/` |
| Cline | `.cline/skills/` | `~/.cline/skills/` |
| Roo Code | `.roo/skills/` | `~/.roo/skills/` |
| opencode | `.opencode/skills/` | `~/.config/opencode/skills/` |
| Kiro | `.kiro/skills/` | `~/.kiro/skills/` |
| Junie | `.junie/skills/` | `~/.junie/skills/` |

### As a plugin or extension

Claude Code:

```text
/plugin install delusional-100x --marketplace ashpfife/delusional-100x
```

Gemini CLI:

```bash
gemini extensions install https://github.com/ashpfife/delusional-100x
```

GitHub CLI:

```bash
gh skill install ashpfife/delusional-100x delusional-100x
```

The repo also carries plugin manifests for Cursor (`.cursor-plugin/`) and Codex (`.codex-plugin/`).

### Tools with no skill loader (Aider, Continue, chat assistants)

[`dist/delusional-100x.md`](./dist/delusional-100x.md) is the whole skill in one file: the workflow, all six playbooks and the fact-sheet script. Give it to the tool however it takes instructions:

```bash
bash install.sh --single-file CONVENTIONS.md
```

```bash
aider --read CONVENTIONS.md
```

For a rules directory, save it there (for example `.continue/rules/delusional-100x.md`). For a chat assistant, attach or paste the file and name your target. If the file is too large for a tool's limit, `skills/delusional-100x/SKILL.md` on its own is about a third of the size and still works: it tells the agent how to proceed without the playbooks.

## Usage

How you invoke a skill depends on the tool. Most take a slash command or load the skill when your request matches its description:

```text
/delusional-100x
/delusional-100x the query planner in src/planner
/delusional-100x deep my thesis proposal in docs/proposal.md
/delusional-100x quick a subscription service for replacement bike parts
```

Plain language works everywhere: "Use the delusional-100x skill on my grant proposal." After a change lands, run it again; the next 100x is often only visible once the previous one is done.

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
dist/delusional-100x.md    the whole skill as one generated file, for tools with no skill loader
install.sh                 installer for every supported tool directory
evals/                     one case per domain, six graders each
scripts/validate.py        structural, portability and spec checks, run in CI
scripts/build_bundle.py    regenerates dist/delusional-100x.md
.claude-plugin/            Claude Code plugin and marketplace manifests
.cursor-plugin/  .codex-plugin/  gemini-extension.json    manifests for other tools
```

## Development

After editing the skill, regenerate the single-file edition:

```bash
python3 scripts/build_bundle.py
```

Check the structure (Agent Skills frontmatter, vendor-neutral wording, links between files, manifests, bundle freshness, eval cases):

```bash
python3 scripts/validate.py
```

Run the evals (these use Claude Code's eval runner; the skill itself does not depend on it). Each case is run with and without the plugin, and the report shows the score difference:

```bash
claude plugin eval . --runs 1
```

One case only:

```bash
claude plugin eval . --case research-biology --runs 1
```

The eval cases cover a biology research plan, a one-line product idea at quick depth, a small code module, a SaaS with funnel numbers, a hiring process, and an essay draft. Each has six single-question graders: the triage names the right kind of target, the response shows the domain insight that case calls for, facts are source-tagged, proposals are specific to the target, proposals were stress-tested with a first pick named, and the response admits what it could not judge.

Keep the skill text vendor-neutral: no tool names, no runtime placeholders. To add a domain, add `references/<domain>.md` with the same sections as the others, link it from the triage table in `SKILL.md`, and add an eval case.

## Origin

Inspired by [@poteto's post on X](https://x.com/poteto) about pursuing "delusional" 100x improvements.

## License

[MIT](./LICENSE) © 2026 Asher Pfeifer
