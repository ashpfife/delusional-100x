# Playbook: codebase or software system

Default split: 80% artifact / 20% field. Shift toward the field for a design doc with no code yet, or when the problem is a well-studied one (databases, parsers, schedulers, consensus) where prior art decides the answer.

## Fact sheet

If you can run shell commands, run `bash scripts/fact_sheet.sh <repo-path>` (the script is in this skill's directory; it needs only bash, awk, grep and find) for the baseline numbers (its test and marker counts are filename and text heuristics; verify any you rely on), then add what matters for the target:

- Size and shape: lines by language, largest files, module count, dependency count.
- Churn: files changed most often; files that change together.
- Bug history: `git log -i --grep='fix\|bug\|regress\|revert'`; which files and which kinds of bug recur.
- Tests: count, runtime, what is not covered, whether they pass right now. If running them needs dependencies installed, do it in a scratch copy or branch; if they cannot be run, say so.
- Hot path: profile or time the real workload. A guess about where time goes is `[assumed]` until measured. If no workload is defined, state the one you chose (inputs, request mix, sizes) next to every number, and try more than one: results often flip between workloads.
- No git history? Use the changelog, the issue tracker, TODO comments and the code itself in place of churn and bug history; derive invariants by reading the code and probing edge cases.
- Dependencies: direct and installed (transitive) counts.
- Dead weight: unreferenced files, exports nobody imports, feature flags never flipped, dependencies imported once.
- Field (the 20%): how the best existing system solves this problem; whether a library, language feature or managed service already does the job.

Scale to size: for a repo under ~2k lines of its own source, read all of it. For large repos, measure first and read only what the numbers point at; at `deep`, split the sweep across parallel agents if you can start them.

## Lenses, translated

1. **100x faster** - change the algorithm or data structure on the measured hot path; do the work once (cache, precompute, incremental); do none of it (change the requirement); batch; move the work to build time.
2. **Delete half** - dead code, single-use abstractions, features with no users, hand-rolled code a dependency or the standard library replaces, config nobody changes, layers that only forward calls.
3. **Rigor at scale** - see "Bugs to property tests" below; write down implicit invariants and check them with property tests, types, assertions or a model checker; fuzz the parsers; differential-test against a reference implementation.
4. **Paradigm shift** - a different storage or data model, concurrency model, language for one component, API shape; compile-time guarantees replacing runtime checks; generating the code from a spec.
5. **Overlooked** - delete a whole service or layer; an existing tool that makes a subsystem unnecessary; the build and test loop itself as the bottleneck.

## Bugs to property tests

1. List fix commits (command above). For each, read the diff. With no history, start at step 2 from invariants you find by reading the code, and skip the pre-fix check in step 4.
2. State the invariant the bug violated as one sentence that is independent of the specific input ("serialise then parse returns the original", "balance never goes negative", "output is sorted and a permutation of input").
3. Group fixes that share an invariant; recurring invariants are the valuable ones.
4. Write one property test per invariant with the language's property-testing library (Hypothesis, fast-check, proptest, QuickCheck, jqwik, rapid). Confirm it fails on the pre-fix commit for at least one fix.
5. Report: invariants found, tests written, any new counterexample discovered.

## Attack questions

- Is the hot path measured, or assumed?
- Does anything external depend on the behaviour being removed (public API, serialised data, other repos)?
- Would the tests catch it if this change broke something? If not, the first step is the test.
- Is the complexity essential to the domain, or accidental?
- What does the migration cost, and can it be done incrementally?

## Cheap experiments

All on a scratch branch or copy: benchmark before and after; delete the suspect code and run the tests (if there are none, write the one test that would notice first); a 50-line prototype of the new data structure against the real workload; one property test run for 10k cases; count of call sites.

## Pitfalls

Proposing a rewrite in another language without a measured reason; optimising code that is not on the hot path; calling code dead on the strength of one grep (check dynamic dispatch, reflection, config, other repos).
