# Playbook: science, scholarship, research projects

Covers lab and field science, clinical and social research, data analysis, mathematics, humanities scholarship, theses and grant proposals.

Default split: 30% artifact / 70% field. The user's plan is usually short and its value is decided almost entirely by what the field already knows. Do the field work **before** forming a view of the idea. Shift toward the artifact only when the user has data, code or a manuscript you can check directly.

## Map the field first

Search; do not rely on recall for anything specific. Prefer recent reviews, then primary papers, preprints, registries and datasets. Build:

- **State of the art** - the best current answer to the question, and how good it is in numbers.
- **Standard methods** - what a competent group would do by default, its cost, duration and typical sample sizes.
- **Dead ends** - approaches that were tried and abandoned, and the reason each failed. This is the single most useful list.
- **Open problems** - what the field itself says it cannot do yet.
- **Enabling shifts** - tools, datasets, instruments or results from the last few years that change what is feasible or affordable.
- **Adjacent fields** - who solved a structurally similar problem with a different method.
- **The toughest reviewer** - what a sceptical expert would ask first.

Cite each item. Note the quality of the evidence (a single small study, a preprint, a replicated finding, a meta-analysis are different things).

## Then read the artifact

The claim or hypothesis; what would falsify it; the design, controls, measurements and sample size; the resources and time available; what stage the user is at; the user's own expertise (their level changes what you need to explain, not how rigorous you are).

## Lenses, translated

1. **100x the core metric** - throughput (pooled or multiplexed assays, simulation before bench, an existing public dataset in place of new collection); sample size; effect size by choosing a sharper system or measurement; time-to-answer by a faster proxy endpoint.
2. **Delete half** - experimental arms that cannot change the conclusion; measurements nobody will analyse; a whole aim; the assumption that new data is needed at all.
3. **Rigor at scale** - preregistration, power analysis, blinding, positive and negative controls, an orthogonal method confirming the key result, a replication built in, analysis code written and tested on simulated data before the real data exists.
4. **Paradigm shift** - a different model system, instrument, level of analysis or formalism; asking the inverse question; a computational or theoretical route to an experimental question, or the reverse.
5. **Overlooked** - a method routine in a neighbouring field; a dataset that already contains the answer; a negative result in the literature that redirects the project; a collaboration that removes the bottleneck.

## Attack questions

- Has this been done? Search specifically for it, including under other names and in other fields.
- If it is so valuable and feasible, why has no one done it? Find the real reason.
- Is the effect plausibly large enough to detect with the proposed sample? Do the arithmetic.
- What is the most boring alternative explanation for the hoped-for result (confound, batch effect, selection, measurement artefact)?
- Does it violate a known constraint (physical, biological, statistical, ethical, regulatory)?
- Would a positive and a negative result both be informative?

## Cheap experiments (run these yourself)

A targeted literature and registry search for prior attempts; a power or sample-size calculation; a back-of-envelope feasibility estimate (cost, time, signal versus noise); a simulation of the analysis on synthetic data; a reanalysis of a public dataset; a one-page pre-mortem.

Design but never run or operationalise: anything involving human participants, animals, patient data, pathogens, hazardous chemistry or regulated materials. Point to the approvals needed (ethics board, biosafety, data governance).

## Pitfalls

Calling an idea novel because you have not seen it; trusting a recalled citation without checking it exists and says what you think; judging a specialist claim with general knowledge and not saying so; over-weighting one striking paper; proposing a design the user's budget and equipment cannot support.

## Always include

A "what I could not judge" section naming the specific sub-questions that need a domain expert, and what kind of expert or which experiment would settle each.
